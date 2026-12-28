package com.zenos.doujin_commerce.exception;

import java.util.List;

public record ApiError(
        int status,
        String error,
        String message,
        List<FieldItem> fields
) {
    public record FieldItem(String field, String message) {
    }
}