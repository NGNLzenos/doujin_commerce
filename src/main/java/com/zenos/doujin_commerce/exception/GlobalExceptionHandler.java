package com.zenos.doujin_commerce.exception;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.ResponseEntity;
import org.springframework.http.converter.HttpMessageNotReadableException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;

// 只處理 API (@RestController)，網頁不受影響
@RestControllerAdvice(annotations = RestController.class)
public class GlobalExceptionHandler {

    // 400：欄位沒通過 @Valid 檢查
    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ApiError> handleValidation(MethodArgumentNotValidException ex) {
        List<ApiError.FieldItem> fields = ex.getBindingResult().getFieldErrors().stream()
                .map(e -> new ApiError.FieldItem(e.getField(), e.getDefaultMessage()))
                .toList();
        return build(HttpStatus.BAD_REQUEST, "欄位驗證失敗", fields);
    }

    // 400：JSON 格式錯誤，或型別不對
    @ExceptionHandler(HttpMessageNotReadableException.class)
    public ResponseEntity<ApiError> handleUnreadable(HttpMessageNotReadableException ex) {
        return build(HttpStatus.BAD_REQUEST, "無法讀取請求內容，請檢查 JSON 格式與型別", List.of());
    }

    // 400：網址上的編號不是數字
    @ExceptionHandler(MethodArgumentTypeMismatchException.class)
    public ResponseEntity<ApiError> handleTypeMismatch(MethodArgumentTypeMismatchException ex) {
        return build(HttpStatus.BAD_REQUEST, "參數格式錯誤：" + ex.getName(), List.of());
    }

    // 404、409：Service 主動丟出的狀況
    @ExceptionHandler(ResponseStatusException.class)
    public ResponseEntity<ApiError> handleStatus(ResponseStatusException ex) {
        return build(ex.getStatusCode(), ex.getReason(), List.of());
    }

    // 409：違反資料庫限制
    @ExceptionHandler(DataIntegrityViolationException.class)
    public ResponseEntity<ApiError> handleIntegrity(DataIntegrityViolationException ex) {
        return build(HttpStatus.CONFLICT, "資料衝突：編號重複，或關聯的資料不存在", List.of());
    }

    private ResponseEntity<ApiError> build(HttpStatusCode code, String message,
                                           List<ApiError.FieldItem> fields) {
        HttpStatus status = HttpStatus.valueOf(code.value());
        return ResponseEntity.status(status)
                .body(new ApiError(status.value(), status.getReasonPhrase(), message, fields));
    }
}
