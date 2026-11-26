package vn.demo.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import vn.demo.entity.Category;

public interface CategoryService {
    long count();
    Page<Category> findAll(Pageable pageable);
    Page<Category> findByNameContaining(String keyword, Pageable page);
}