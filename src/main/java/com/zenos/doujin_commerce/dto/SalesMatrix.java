package com.zenos.doujin_commerce.dto;

import java.util.List;

public record SalesMatrix(
        List<String> channelNames,  
        List<Row> rows              
) {

    public record Row(
            String sku,              
            List<Long> quantities,   
            long total               
    ) {
    }
}