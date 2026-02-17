package com.yash.vegmart.controller;

import com.yash.vegmart.service.CategoryService;
import com.yash.vegmart.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {


    @Autowired
    private CategoryService categoryService;

    @Autowired
    private ProductService productService;
    @GetMapping({"/", "/index"})
    public String home(Model model) {
        model.addAttribute("catList", categoryService.getCategory());
        model.addAttribute("vegList", productService.getAllProducts());
        return "index";
    }

    @GetMapping("/about")
    public String aboutPage() {
        return "about";
    }
}
