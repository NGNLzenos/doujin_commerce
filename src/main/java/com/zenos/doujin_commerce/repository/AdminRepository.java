package com.zenos.doujin_commerce.repository;

import com.zenos.doujin_commerce.entity.Admin;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query; 
import org.springframework.data.repository.query.Param;  

import java.util.List;
import java.util.Optional;

public interface AdminRepository extends JpaRepository<Admin, Long> {
    Optional<Admin> findByUsername(String username);
    
    @Query(value = """
            SELECT DISTINCT p.permission_code
            FROM admin_roles ar
            JOIN roles r ON r.role_id = ar.role_id
            JOIN role_permissions rp ON rp.role_id = r.role_id
            JOIN permissions p ON p.permission_id = rp.permission_id
            WHERE ar.admin_id = :adminId
              AND r.status = 'ACTIVE'
              AND p.status = 'ACTIVE'
            """, nativeQuery = true)
    List<String> findPermissionCodes(@Param("adminId") Long adminId);
}

