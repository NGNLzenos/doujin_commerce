package com.zenos.doujin_commerce.service;

import com.zenos.doujin_commerce.entity.Admin;
import com.zenos.doujin_commerce.repository.AdminRepository;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

@Service
public class AdminUserDetailsService implements UserDetailsService {

    private final AdminRepository adminRepository;

    public AdminUserDetailsService(AdminRepository adminRepository) {
        this.adminRepository = adminRepository;
    }

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        Admin admin = adminRepository.findByUsername(username)
                .orElseThrow(() -> new UsernameNotFoundException("Admin not found"));

                String[] permissions = adminRepository.findPermissionCodes(admin.getAdminId())
                .toArray(String[]::new);

        return User.withUsername(admin.getUsername())
                .password(admin.getPasswordHash())
                .authorities(permissions)
                .disabled(!"ACTIVE".equals(admin.getStatus()))
                .build();
    }
}