package com.zenos.doujin_commerce.dto;

import java.math.BigDecimal;
import java.util.List;

public record DashboardSummary(
        List<ChannelSummary> channels,   // 表格：每個通路一列
        BigDecimal totalRevenue,         // 數字卡片：總營收
        BigDecimal totalFee,             // 數字卡片：總手續費
        BigDecimal totalCost,            // 數字卡片：總成本
        BigDecimal totalProfit           // 數字卡片：總毛利
) {
}