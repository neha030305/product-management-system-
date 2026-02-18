package com.example.crudJDBC.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.example.crudJDBC.entity.Product;
import com.example.crudJDBC.exception.ProductNotFoundException;
import com.example.crudJDBC.repository.ProductRepository;

@Service
public class ProductService {

	private final ProductRepository repository;

	public ProductService(ProductRepository repository) {
		this.repository = repository;
	}
	
	
	//INSERT
    public void saveProduct(Product product) {
    	repository.save(product);
    }
    
    
    
    //VIEW-ALL
    public List<Product> getAllProducts(){
    	return repository.findAll();
    }
    
	
    
    
    //GET BY ID
    public Product getById(int id) {
        return repository.findById(id)
                .orElseThrow(() -> new ProductNotFoundException("Product not found with id: " + id));
    }
    
    
    
    
    //DELETE BY ID
    public void deleteProductById(int id) {
    	if(!repository.existsById(id)) {
    		throw new ProductNotFoundException("Cannot Delete. Product Not Found with id: "+id );
    	}
         repository.deleteById(id);
    }
    
    
    
    //UPDATE BY ID
    public Product UpdateProductById(int id,Product product) {
    	Product existing = repository.findById(id)
    	        .orElseThrow(() -> new ProductNotFoundException("Product not found with id: "+id));
    	existing.setName(product.getName());
    	existing.setPrice(product.getPrice());
    	existing.setQuantity(product.getQuantity());
    	
    	return repository.save(existing);
    }
    
    
    
    
    //FIND BY NAME
    public List<Product> getByName(String name){
    	
    	List<Product>products=repository.findByName(name);
    	if(products.isEmpty()) {
    		throw new ProductNotFoundException("Product not found with name: "+name);
    	}
    	return products;
    }
    
    
}
