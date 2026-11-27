package vn.demo.service;

import java.util.Optional;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import vn.demo.entity.Category;

public interface CategoryService {
    long count();
    Page<Category> findAll(Pageable pageable);
    Page<Category> findByNameContaining(String keyword, Pageable page);
    Optional<Category> findById(Long id);
    Category save(Category category);
    void deleteById(Long id);
}