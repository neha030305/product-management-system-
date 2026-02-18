package com.example.crudJDBC.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.crudJDBC.entity.Product;
import com.example.crudJDBC.service.ProductService;

@Controller
public class ProductController {

	private final ProductService service;

	public ProductController(ProductService service) {
		this.service = service;
	}
	
	
	//MAIN PAGE
	@GetMapping("/")
	public String showForm(Model model) {
		model.addAttribute("product", new Product());
		return "main";
	}

	
	
	//ADD PRODUCT
	@PostMapping("/AddProduct")
	public String saveProduct(@ModelAttribute Product product, RedirectAttributes redirectAttributes) {
		service.saveProduct(product);
		redirectAttributes.addFlashAttribute("successMessage",
		            "Product Saved successfully!");

		 return "redirect:/";
	}

	
	
	
	//VIEW-ALL
	@GetMapping("products")
	public String viewProducts(Model model) {
	    model.addAttribute("products", service.getAllProducts());
	    return "viewProducts";
	}
	
	
	
	
	//GET BY ID
	@GetMapping("/GetById")
	public String getById(@RequestParam int id, Model model) {
		model.addAttribute("product", service.getById(id));
		return "DisplayById";
	}
	

	
	
	//DELETE BY ID
	@GetMapping("/deleteById")
	public String deleteById(@RequestParam int id, RedirectAttributes redirectAttributes) {
		service.deleteProductById(id);
		redirectAttributes.addFlashAttribute("successMessage","Product deleted successfully");
		return "redirect:/"; //REDIRECT TO HOME WITH SUCCESS MSG
	}
	
	
	
	
	//EDIT BY ID
	@GetMapping("/editById")
	public String showUpdateForm(@RequestParam int id, Model model) {
		Product product=service.getById(id);
		model.addAttribute("product", product);
		return "update-product";
	}
	
	
	
	
	//UPDATE FORM
	@PostMapping("/update")
	public String updateProduct(@ModelAttribute Product product, RedirectAttributes redirectAttributes) {
		service.UpdateProductById(product.getId(), product);
		redirectAttributes.addFlashAttribute("successMessage","Product Updated successfully!");
		return "redirect:/";  //REDIRECT TO HOME WITH SUCCESS MSG
	}
	
	
	
	
	//FIND BY NAME
	@GetMapping("/FindByName")
	public String FindByName(@RequestParam String name, Model model) {
		List<Product> products = service.getByName(name);
		model.addAttribute("products", products);
		return "DisplayByName";
	}

	
}
