package com.example.crudJDBC.exception;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

import com.example.crudJDBC.entity.Product;

@ControllerAdvice
public class GlobalExceptionHandler {

	@ExceptionHandler(ProductNotFoundException.class)
	public String handleProductNotFound(ProductNotFoundException ex, Model model) {
		
		  model.addAttribute("errorMessage", ex.getMessage());
	      model.addAttribute("product", new Product());

	      return "main";
	}
}