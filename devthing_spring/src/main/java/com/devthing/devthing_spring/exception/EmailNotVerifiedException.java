package com.devthing.devthing_spring.exception;

public class EmailNotVerifiedException extends RuntimeException {

    public EmailNotVerifiedException() {
        super("EMAIL_NOT_VERIFIED");
    }
}