package com.yash.vegmart.controller;

import com.yash.vegmart.model.Category;
import com.yash.vegmart.model.Vegetable;
import com.yash.vegmart.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpSession;
import java.io.File;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

@Controller
@RequestMapping("/admin")
public class AddProductController {

    @Autowired
    private ProductService productService;

    @PostMapping("/add-product")
    public String addProduct(
            @RequestParam("proTitle") String name,
            @RequestParam("proDescription") String description,
            @RequestParam("categoryOption") int categoryId,
            @RequestParam("proPrice") double price,
            @RequestParam("proStock") int stock,
            @RequestParam("proDis") int discount,
            @RequestParam("pPic") MultipartFile image,
            HttpSession session
    ) {
        try {

            Vegetable veg = new Vegetable();
            veg.setName(name);
            veg.setDescription(description);
            veg.setPrice(price);
            veg.setQuantityInStock(stock);
            veg.setDiscount(discount);
            veg.setpImage(image.getOriginalFilename());

            Category category = productService.getcategoryById(categoryId);
            veg.setCategory(category);

            boolean saved = productService.saveProduct(veg);

            if (saved && !image.isEmpty()) {
                String uploadDir = session
                        .getServletContext()
                        .getRealPath("/img/Products");

                File dir = new File(uploadDir);
                if (!dir.exists()) {
                    dir.mkdirs();
                }

                Path path = Paths.get(uploadDir, image.getOriginalFilename());
                Files.write(path, image.getBytes());
            }

            session.setAttribute("proMsg",
                    saved ? "Product Added Successfully!" : "Failed To Add Product!");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("proMsg", "Something went wrong!");
        }

        return "redirect:/admin/dashboard";
    }
}
