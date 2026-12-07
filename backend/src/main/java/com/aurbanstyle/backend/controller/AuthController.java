package com.aurbanstyle.backend.controller;

import com.aurbanstyle.backend.model.Rol;
import com.aurbanstyle.backend.model.Usuario;
import com.aurbanstyle.backend.repository.UsuarioRepository;
import com.aurbanstyle.backend.security.JwtService;
import java.util.Map;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/v1/auth")
public class AuthController {

    private final AuthenticationManager authenticationManager;
    private final UsuarioRepository usuarioRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;

    public AuthController(AuthenticationManager authenticationManager,
                          UsuarioRepository usuarioRepository,
                          PasswordEncoder passwordEncoder,
                          JwtService jwtService) {
        this.authenticationManager = authenticationManager;
        this.usuarioRepository = usuarioRepository;
        this.passwordEncoder = passwordEncoder;
        this.jwtService = jwtService;
    }

    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Map<String, String> request) {
        String email = request.get("email");
        String password = request.get("password");

        authenticationManager.authenticate(new UsernamePasswordAuthenticationToken(email, password));
        Usuario usuario = usuarioRepository.findByEmail(email).orElseThrow();
        String token = jwtService.generateToken(usuario, usuario.getRol().name());

        return ResponseEntity.ok(Map.of(
                "token", token,
                "id", usuario.getId(),
                "nombre", usuario.getNombre(),
                "email", usuario.getEmail(),
                "rol", usuario.getRol().name()
        ));
    }

    @PostMapping("/registro")
    public ResponseEntity<?> registro(@RequestBody Map<String, String> request) {
        String email = request.get("email");
        if (usuarioRepository.existsByEmail(email)) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(Map.of("error", "El correo ya está registrado"));
        }

        Usuario nuevo = new Usuario(
                request.get("nombre"),
                email,
                passwordEncoder.encode(request.get("password")),
                Rol.CLIENTE
        );
        usuarioRepository.save(nuevo);
        String token = jwtService.generateToken(nuevo, nuevo.getRol().name());

        return ResponseEntity.status(HttpStatus.CREATED).body(Map.of(
                "token", token,
                "id", nuevo.getId(),
                "nombre", nuevo.getNombre(),
                "email", nuevo.getEmail(),
                "rol", nuevo.getRol().name()
        ));
    }
}