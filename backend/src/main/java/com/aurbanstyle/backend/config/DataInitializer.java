package com.aurbanstyle.backend.config;

import com.aurbanstyle.backend.model.Categoria;
import com.aurbanstyle.backend.model.Producto;
import com.aurbanstyle.backend.model.Rol;
import com.aurbanstyle.backend.model.Usuario;
import com.aurbanstyle.backend.repository.CategoriaRepository;
import com.aurbanstyle.backend.repository.ProductoRepository;
import com.aurbanstyle.backend.repository.UsuarioRepository;
import java.util.List;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

@Component
public class DataInitializer implements CommandLineRunner {

    private final UsuarioRepository usuarioRepository;
    private final CategoriaRepository categoriaRepository;
    private final ProductoRepository productoRepository;
    private final PasswordEncoder passwordEncoder;

    public DataInitializer(UsuarioRepository usuarioRepository,
                           CategoriaRepository categoriaRepository,
                           ProductoRepository productoRepository,
                           PasswordEncoder passwordEncoder) {
        this.usuarioRepository = usuarioRepository;
        this.categoriaRepository = categoriaRepository;
        this.productoRepository = productoRepository;
        this.passwordEncoder = passwordEncoder;
    }

    @Override
    public void run(String... args) {
        if (usuarioRepository.count() == 0) {
            usuarioRepository.saveAll(List.of(
                new Usuario("Administrador UrbanStyle", "admin@urbanstyle.cl", passwordEncoder.encode("admin123"), Rol.ADMIN),
                new Usuario("Vendedor UrbanStyle", "vendedor@urbanstyle.cl", passwordEncoder.encode("vendedor123"), Rol.VENDEDOR),
                new Usuario("Cliente Demo", "cliente@urbanstyle.cl", passwordEncoder.encode("cliente123"), Rol.CLIENTE)
            ));
        }

        if (categoriaRepository.count() == 0 && productoRepository.count() == 0) {
            Categoria polerones = categoriaRepository.save(new Categoria("Polerones", "Polerones oversize y hoodies urbanos"));
            Categoria poleras = categoriaRepository.save(new Categoria("Poleras", "Poleras gráficas de algodón pesado"));
            Categoria gorras = categoriaRepository.save(new Categoria("Gorras", "Snapbacks y dad hats streetwear"));

            productoRepository.saveAll(List.of(
                new Producto("Hoodie Oversize Shadow", "Polerón algodón franela 400g negro lavado", 34990, 15, polerones, "/imagen/images.pgn.jpg", "Hoodie Oversize Shadow"),
                new Producto("Polerón Crewneck Urban", "Polerón cuello redondo gris melange", 29990, 20, polerones, "/imagen/imagen3.pgn.jpg", "Polerón Crewneck Urban"),
                new Producto("Polera Boxy Graffiti", "Polera corte boxy estampado trasero", 18990, 25, poleras, "/imagen/polera-valley-dreams.avif", "Polera Boxy Graffiti"),
                new Producto("Polera Heavyweight Básica", "Polera 100% algodón orgánico blanco hueso", 15990, 30, poleras, "/imagen/imagen4.pgn.webp", "Polera Heavyweight Básica"),
                new Producto("Gorra Snapback Street", "Gorra visera plana bordado 3D", 14990, 18, gorras, "/imagen/imagengorra5.pgn.jpg", "Gorra Snapback Street"),
                new Producto("Dad Hat Vintage Wash", "Gorra curva efecto gastado", 12990, 22, gorras, "/imagen/gorra-corteiz.avif", "Dad Hat Vintage Wash")
            ));
        }
    }
}