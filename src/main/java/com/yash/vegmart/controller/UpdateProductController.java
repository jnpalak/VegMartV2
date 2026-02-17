
package com.yash.vegmart.controller;
import com.yash.vegmart.model.Vegetable;
import com.yash.vegmart.service.CategoryService;
import com.yash.vegmart.service.ProductService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletRequest;
import java.io.File;

@Controller
public class UpdateProductController {

    @Autowired
    private ProductService productService;

    @Autowired
    private CategoryService categoryService;

    @PostMapping("/updateProduct")
    public String updateProduct(
            @RequestParam("pid") int pid,
            @RequestParam("title") String title,
            @RequestParam("description") String description,
            @RequestParam("categoryId") int categoryId,
            @RequestParam("price") double price,
            @RequestParam("stock") int stock,
            @RequestParam(value = "image", required = false) MultipartFile image,
            HttpServletRequest request
    ) {

        try {
            Vegetable oldProduct = productService.getProductById(pid);
            if (oldProduct == null) {
                return "redirect:/admin/products";
            }

            String fileName = oldProduct.getpImage();

            if (image != null && !image.isEmpty()) {

                fileName = image.getOriginalFilename();

                String uploadPath = request
                        .getServletContext()
                        .getRealPath("img/Products");

                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }

                File dest = new File(uploadPath + File.separator + fileName);
                image.transferTo(dest);
            }

            oldProduct.setName(title);
            oldProduct.setDescription(description);
            oldProduct.setPrice(price);
            oldProduct.setQuantityInStock(stock);
            oldProduct.setpImage(fileName);


            oldProduct.setCategory(productService.getcategoryById(categoryId));

            boolean updated = productService.updateProductAdmin(oldProduct);

            return updated
                    ? "redirect:/admin/products"
                    : "redirect:/error.jsp";

        } catch (Exception e) {
            e.printStackTrace();
            return "redirect:/error.jsp";
        }
    }

    @GetMapping("/edit-product")
    public String showEditPage(@RequestParam("pid") int pid, Model model) {

        Vegetable product = productService.getProductById(pid);
        model.addAttribute("product", product);
        model.addAttribute("catList", categoryService.getCategory());

        return "editProduct";
    }

}
