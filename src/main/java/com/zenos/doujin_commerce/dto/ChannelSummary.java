package com.zenos.doujin_commerce.dto;

import java.math.BigDecimal;

public record ChannelSummary(
        String channelName,   // 通路名稱
        long orderCount,      // 訂單數
        BigDecimal revenue,   // 營收（台幣）
        BigDecimal fee,       // 平台手續費
        BigDecimal cost,      // 製造成本
        BigDecimal profit     // 估算毛利
) {
}