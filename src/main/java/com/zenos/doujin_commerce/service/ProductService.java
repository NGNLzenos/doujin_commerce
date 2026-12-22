package com.zenos.doujin_commerce.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.zenos.doujin_commerce.entity.Product;
import com.zenos.doujin_commerce.repository.ProductRepository;

@Service
public class ProductService {

    private final ProductRepository productRepository;

    public ProductService(ProductRepository productRepository) {
        this.productRepository = productRepository;
    }

    public List<Product> findAll() {
        return productRepository.findAll();
    }
}