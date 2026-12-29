package com.zenos.doujin_commerce;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.security.test.context.support.WithUserDetails;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.redirectedUrl;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

@SpringBootTest
@AutoConfigureMockMvc
@ActiveProfiles({"local", "test"})
class PermissionTest {

    @Autowired
    private MockMvc mockMvc;

    @Test
    @WithUserDetails("event_staff")
    void eventStaffCannotAccessShipments() throws Exception {
        mockMvc.perform(get("/api/shipments"))
                .andExpect(status().isForbidden());

        mockMvc.perform(post("/api/shipments/1/receive"))
                .andExpect(status().isForbidden());
    }

    @Test
    @WithUserDetails("event_staff")
    void eventStaffCanViewInventories() throws Exception {
        mockMvc.perform(get("/api/inventories"))
                .andExpect(status().isOk());
    }

    @Test
    @WithUserDetails("event_staff")
    void eventStaffIsRedirectedFromDashboard() throws Exception {
        mockMvc.perform(get("/dashboard"))
                .andExpect(redirectedUrl("/products"));
    }
}