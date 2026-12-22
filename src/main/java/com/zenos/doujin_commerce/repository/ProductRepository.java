package com.zenos.doujin_commerce.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.zenos.doujin_commerce.entity.Product;

public interface ProductRepository extends JpaRepository<Product, Long> {
}