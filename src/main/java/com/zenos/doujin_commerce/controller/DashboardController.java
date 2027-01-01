package com.zenos.doujin_commerce.controller;

import com.zenos.doujin_commerce.service.DashboardService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.Set;

@Controller
public class DashboardController {

    private final DashboardService dashboardService;

    public DashboardController(DashboardService dashboardService) {
        this.dashboardService = dashboardService;
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        // perms 是 NavPermissions 先放進 model 的權限清單
        Set<?> perms = (Set<?>) model.getAttribute("perms");

        if (!perms.contains("REPORT_VIEW")) {     
            return "redirect:/products";           
        }      
        if (perms.contains("ORDER_VIEW")) {
            model.addAttribute("summary", dashboardService.getSummary());
            model.addAttribute("salesMatrix", dashboardService.getSalesMatrix());
        }
        if (perms.contains("INVENTORY_VIEW")) {
            model.addAttribute("lowStock", dashboardService.getLowStock());
        }
        return "dashboard";
    }
}