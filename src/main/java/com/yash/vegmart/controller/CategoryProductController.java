package com.yash.vegmart.controller;

import com.yash.vegmart.model.Category;
import com.yash.vegmart.model.Vegetable;
import com.yash.vegmart.service.CategoryService;
import com.yash.vegmart.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
public class CategoryProductController {

    @Autowired
    private ProductService productService;

    @Autowired
    private CategoryService categoryService;

    @GetMapping("/categoryProducts")
    public String showCategoryProducts(
            @RequestParam("catId") int catId,
            Model model
    ) {


        Category currentCategory = productService.getcategoryById(catId);

        List<Vegetable> vegList = productService.getProductsByCategory(catId);
        List<Category> allCategories = categoryService.getCategory();

        model.addAttribute("category", currentCategory);
        model.addAttribute("products", vegList);
        model.addAttribute("allCategories", allCategories);

        return "categoryProducts";
    }
}

