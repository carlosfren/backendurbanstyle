package com.aurbanstyle.backend.repository;

import com.aurbanstyle.backend.model.Boleta;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface BoletaRepository extends JpaRepository<Boleta, Long> {
    List<Boleta> findByUsuarioEmail(String email);
}