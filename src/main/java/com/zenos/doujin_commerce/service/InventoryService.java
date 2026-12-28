package com.zenos.doujin_commerce.service;

import com.zenos.doujin_commerce.entity.Inventory;      
import com.zenos.doujin_commerce.repository.InventoryRepository;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;

@Service
public class InventoryService {

    private final InventoryRepository repository;

    public InventoryService(InventoryRepository repository) {
        this.repository = repository;
    }

    public List<Inventory> findAll() {
        return repository.findAll();
    }

    public Inventory findById(Long id) {
        return repository.findById(id)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Inventory not found: " + id));
    }

    public Inventory create(Inventory inventory) {
         checkReserved(inventory);  
        inventory.setInventoryId(null);
        return repository.save(inventory);
    }

    public Inventory update(Long id, Inventory inventory) {
        findById(id);
           checkReserved(inventory);        
        inventory.setInventoryId(id);
        return repository.save(inventory);
    }

    private void checkReserved(Inventory inventory) {
    if (inventory.getReservedQuantity() > inventory.getQuantity()) {
        throw new ResponseStatusException(
                HttpStatus.CONFLICT, "庫存不足：保留量不可超過現有數量");
    }
}
    public void delete(Long id) {
        
        repository.delete(findById(id));
    }
}
