package com.aurbanstyle.backend.controller;

import com.aurbanstyle.backend.model.*;
import com.aurbanstyle.backend.repository.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/boletas")
public class BoletaController {

    private final BoletaRepository boletaRepository;
    private final UsuarioRepository usuarioRepository;
    private final ProductoRepository productoRepository;

    public BoletaController(BoletaRepository boletaRepository,
                            UsuarioRepository usuarioRepository,
                            ProductoRepository productoRepository) {
        this.boletaRepository = boletaRepository;
        this.usuarioRepository = usuarioRepository;
        this.productoRepository = productoRepository;
    }

    @GetMapping
    public List<Boleta> listarTodas() {
        return boletaRepository.findAll();
    }

    @GetMapping("/{id}")
    public ResponseEntity<Boleta> obtenerPorId(@PathVariable Long id) {
        return boletaRepository.findById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/mis-compras")
    public List<Boleta> misCompras(Authentication auth) {
        return boletaRepository.findByUsuarioEmail(auth.getName());
    }

    @PostMapping
    @Transactional
    @SuppressWarnings("unchecked")
    public ResponseEntity<?> crearBoleta(@RequestBody Map<String, Object> payload, Authentication auth) {
        Usuario usuario = usuarioRepository.findByEmail(auth.getName()).orElseThrow();
        String direccion = (String) payload.getOrDefault("direccionEnvio", "Retiro en tienda");
        List<Map<String, Object>> items = (List<Map<String, Object>>) payload.get("items");

        if (items == null || items.isEmpty()) {
            return ResponseEntity.badRequest().body(Map.of("error", "La boleta debe incluir productos"));
        }

        Boleta boleta = new Boleta();
        boleta.setFecha(LocalDateTime.now());
        boleta.setDireccionEnvio(direccion);
        boleta.setUsuario(usuario);

        float total = 0;
        List<DetalleBoleta> detalles = new ArrayList<>();

        for (Map<String, Object> item : items) {
            Long productoId = Long.valueOf(item.get("productoId").toString());
            int cantidad = Integer.parseInt(item.get("cantidad").toString());

            Producto prod = productoRepository.findById(productoId)
                    .orElseThrow(() -> new RuntimeException("Producto no encontrado: " + productoId));

            if (prod.getStock() < cantidad) {
                return ResponseEntity.badRequest()
                        .body(Map.of("error", "Stock insuficiente para: " + prod.getNombre()));
            }

            prod.setStock(prod.getStock() - cantidad);
            productoRepository.save(prod);

            DetalleBoleta det = new DetalleBoleta();
            det.setBoleta(boleta);
            det.setProducto(prod);
            det.setCantidad(cantidad);
            det.setPrecioUnitario(prod.getPrecio());
            det.setSubtotal(prod.getPrecio() * cantidad);

            total += det.getSubtotal();
            detalles.add(det);
        }

        boleta.setTotal(total);
        boleta.setDetalles(detalles);

        return ResponseEntity.status(HttpStatus.CREATED).body(boletaRepository.save(boleta));
    }
}