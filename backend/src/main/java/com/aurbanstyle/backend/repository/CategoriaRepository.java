package com.aurbanstyle.backend.repository;

import com.aurbanstyle.backend.model.Categoria;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CategoriaRepository extends JpaRepository<Categoria, Long> {
}