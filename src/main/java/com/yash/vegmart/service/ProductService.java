package com.yash.vegmart.service;

import com.yash.vegmart.model.Category;
import com.yash.vegmart.model.Vegetable;

import java.util.List;

public interface ProductService
{
    Category getcategoryById(int id);
    boolean saveProduct(Vegetable veg);
    List<Vegetable> getAllProducts();
    List<Vegetable> getProductsByCategory(int categoryId);

    Vegetable getProductById(int vid);


    void updateProduct(Vegetable v);

    boolean updateProductAdmin(Vegetable oldProduct);

    boolean updateDiscount(int pid, int discount);

    boolean deleteProduct(int pid);

    List<Vegetable> searchVegetables(String keyword);
}


