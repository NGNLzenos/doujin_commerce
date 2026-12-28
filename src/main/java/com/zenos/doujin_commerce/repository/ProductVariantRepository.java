package com.zenos.doujin_commerce.repository;

import com.zenos.doujin_commerce.entity.ProductVariant;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductVariantRepository extends JpaRepository<ProductVariant, Long> {
}