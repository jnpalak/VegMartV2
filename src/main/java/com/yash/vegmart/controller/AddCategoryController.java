package com.yash.vegmart.controller;

import com.yash.vegmart.model.Category;
import com.yash.vegmart.service.CategoryService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import javax.servlet.ServletContext;
import java.io.File;
import java.io.IOException;

@Controller
@RequestMapping("/admin")
public class AddCategoryController {

    @Autowired
    private CategoryService categoryService;

    @Autowired
    private ServletContext servletContext;

    @PostMapping("/add-category")
    public String addCategory(
            @RequestParam("catTitle") String name,
            @RequestParam("catDescription") String description,
            @RequestParam("cImage") MultipartFile file,
            RedirectAttributes redirectAttributes
    ) {

        try {

            String fileName = file.getOriginalFilename();

            String uploadPath = servletContext.getRealPath("/img");
            File saveFile = new File(uploadPath, fileName);

            saveFile.getParentFile().mkdirs();
            file.transferTo(saveFile);

            Category category = new Category();
            category.setCategoryName(name);
            category.setCategoryDescription(description);
            category.setcImage(fileName);

            boolean success = categoryService.addCategory(category);

            if (success) {
                redirectAttributes.addFlashAttribute(
                        "catMsg", "Category Added Successfully!"
                );
            } else {
                redirectAttributes.addFlashAttribute(
                        "catMsg", "Failed To Add Category!"
                );
            }

        } catch (IOException e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute(
                    "catMsg", "Image Upload Failed!"
            );
        }

        return "redirect:/admin/dashboard";
    }
}

