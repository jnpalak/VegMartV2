package com.yash.vegmart.controller;

import com.yash.vegmart.model.Vegetable;
import com.yash.vegmart.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

    @Controller
    public class SearchProductController {

        @Autowired
        private ProductService productService;

        @GetMapping("/searchProducts")
        public String searchProducts(
                @RequestParam("keyword") String keyword,
                Model model
        ) {

            List<Vegetable> list = productService.searchVegetables(keyword);

            model.addAttribute("searchResult", list);
            model.addAttribute("keyword", keyword);

            return "search_results";
        }
    }

