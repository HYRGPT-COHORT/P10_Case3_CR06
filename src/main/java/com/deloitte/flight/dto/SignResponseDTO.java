package com.deloitte.flight.dto;

public class SignResponseDTO {

    private boolean success;
    private String message;

    public SignResponseDTO() {}

    public boolean isSuccess() {
        return success;
    }

    public void setSuccess(boolean success) {
        this.success = success;
    }

    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }
}
