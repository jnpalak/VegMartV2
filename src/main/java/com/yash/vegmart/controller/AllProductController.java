package com.yash.vegmart.controller;

import com.yash.vegmart.model.Vegetable;
import com.yash.vegmart.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.List;

@Controller
public class AllProductController {

    @Autowired
    private ProductService productService;

    @GetMapping("/allproducts")
    public String showAllProducts(Model model) {

        List<Vegetable> vegList = productService.getAllProducts();

        for (Vegetable v : vegList) {
            v.setShortDesc(
                    com.yash.vegmart.utilities.Helper.get35Words(v.getDescription())
            );
        }

        model.addAttribute("allVeggies", vegList);
        return "allProducts";
    }

}

