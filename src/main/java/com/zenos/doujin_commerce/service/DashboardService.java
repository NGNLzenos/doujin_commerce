package com.zenos.doujin_commerce.service;

import com.zenos.doujin_commerce.dto.ChannelSummary;
import com.zenos.doujin_commerce.dto.DashboardSummary;
import com.zenos.doujin_commerce.dto.SalesMatrix;
import com.zenos.doujin_commerce.entity.ProductVariant; 
import com.zenos.doujin_commerce.entity.SalesChannel;
import com.zenos.doujin_commerce.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.List;

@Service
public class DashboardService {

    private static final BigDecimal JPY_PER_TWD = BigDecimal.valueOf(5);
    private static final BigDecimal HUNDRED = BigDecimal.valueOf(100);
    private static final int LOW_STOCK_THRESHOLD = 20;

    private final SalesChannelRepository channelRepository;
    private final SalesOrderRepository orderRepository;
    private final SalesOrderItemRepository itemRepository;
    private final InventoryRepository inventoryRepository;
    private final ProductVariantRepository variantRepository; 

    public DashboardService(SalesChannelRepository channelRepository,
                            SalesOrderRepository orderRepository,
                            SalesOrderItemRepository itemRepository,
                            InventoryRepository inventoryRepository,
                            ProductVariantRepository variantRepository) {
        this.channelRepository = channelRepository;
        this.orderRepository = orderRepository;
        this.itemRepository = itemRepository;
        this.inventoryRepository = inventoryRepository;
        this.variantRepository = variantRepository;
    }

    @Transactional(readOnly = true)
    public DashboardSummary getSummary() {
        // ① 先把兩個查詢結果拿回來
        var revenues = orderRepository.findChannelRevenue();
        var costs = itemRepository.findChannelCost();

        List<ChannelSummary> rows = new ArrayList<>();
        BigDecimal totalRevenue = BigDecimal.ZERO;
        BigDecimal totalFee = BigDecimal.ZERO;
        BigDecimal totalCost = BigDecimal.ZERO;
        BigDecimal totalProfit = BigDecimal.ZERO;

        // ② 一個通路算一列
        for (SalesChannel channel : channelRepository.findAll()) {
            long orderCount = 0;
            BigDecimal revenue = BigDecimal.ZERO;
            BigDecimal cost = BigDecimal.ZERO;

            for (var r : revenues) {
                if (r.getChannelId().equals(channel.getChannelId())) {
                    BigDecimal amount = r.getRevenue();
                    if ("JPY".equals(r.getCurrency())) {
                        amount = amount.divide(JPY_PER_TWD, 2, RoundingMode.HALF_UP);
                    }
                    revenue = revenue.add(amount);
                    orderCount += r.getOrderCount();
                }
            }

            for (var c : costs) {
                if (c.getChannelId().equals(channel.getChannelId())) {
                    cost = c.getCost();
                }
            }

            BigDecimal rate = channel.getPlatformFeeRate() == null
                    ? BigDecimal.ZERO
                    : channel.getPlatformFeeRate();
            BigDecimal fee = revenue.multiply(rate).divide(HUNDRED, 2, RoundingMode.HALF_UP);
            BigDecimal profit = revenue.subtract(fee).subtract(cost);

            rows.add(new ChannelSummary(channel.getChannelName(), orderCount,
                    revenue, fee, cost, profit));

            // ③ 累加到總計
            totalRevenue = totalRevenue.add(revenue);
            totalFee = totalFee.add(fee);
            totalCost = totalCost.add(cost);
            totalProfit = totalProfit.add(profit);
        }

        return new DashboardSummary(rows, totalRevenue, totalFee, totalCost, totalProfit);
    }

    @Transactional(readOnly = true)
    public List<InventoryRepository.LowStock> getLowStock() {
        return inventoryRepository.findLowStock(LOW_STOCK_THRESHOLD);
    }
    // ★ 各商品在各通路的銷量表
    @Transactional(readOnly = true)
    public SalesMatrix getSalesMatrix() {
        List<SalesChannel> channels = channelRepository.findAll();
        var sales = itemRepository.findVariantChannelSales();

        List<SalesMatrix.Row> rows = new ArrayList<>();

        // 外層：一個商品規格一列
        for (ProductVariant variant : variantRepository.findAll()) {
            List<Long> quantities = new ArrayList<>();
            long total = 0;

            // 中層：一個通路一格
            for (SalesChannel channel : channels) {
                long quantity = 0; // 預設 0，查不到就是沒賣出

                // 內層：在查詢結果裡找這一格的數字
                for (var s : sales) {
                    if (s.getVariantId().equals(variant.getVariantId())
                            && s.getChannelId().equals(channel.getChannelId())) {
                        quantity = s.getQuantity();
                    }
                }

                quantities.add(quantity);
                total += quantity;
            }

            rows.add(new SalesMatrix.Row(variant.getSku(), quantities, total));
        }

        List<String> channelNames = channels.stream()
                .map(SalesChannel::getChannelName)
                .toList();

        return new SalesMatrix(channelNames, rows);
    }
}
