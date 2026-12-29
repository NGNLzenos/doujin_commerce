package com.zenos.doujin_commerce;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.test.context.ActiveProfiles;

import static org.junit.jupiter.api.Assertions.assertEquals;

@SpringBootTest
@ActiveProfiles({"local", "test"})
class DoujinCommerceApplicationTests {

	@Autowired
	private JdbcTemplate jdbcTemplate;

	@Test
	void usesTestDatabase() {
		String name = jdbcTemplate.queryForObject("SELECT DATABASE()", String.class);
		assertEquals("doujin_commerce_test", name);
	}
}