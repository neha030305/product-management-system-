package com.example.crudJDBC.exception;

public class ProductNotFoundException extends RuntimeException{

	public ProductNotFoundException(String msg) {
		super(msg);
	}
	
}
