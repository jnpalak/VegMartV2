package com.yash.vegmart.serviceimpl;

import com.yash.vegmart.dao.ProductDAO;
import com.yash.vegmart.model.Category;
import com.yash.vegmart.model.Vegetable;
import com.yash.vegmart.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class ProductServiceImpl implements ProductService {

    @Autowired
    private ProductDAO productDAO;

    @Override
    public Category getcategoryById(int id) {
        return productDAO.getcategoryById(id);
    }

    @Override
    public boolean saveProduct(Vegetable veg) {
        return productDAO.saveProduct(veg);
    }

    @Override
    public List<Vegetable> getAllProducts() {
        return productDAO.getAllProducts();
    }

    @Override
    public List<Vegetable> getProductsByCategory(int categoryId) {
        return productDAO.getProductsByCategory(categoryId);
    }

    @Override
    public Vegetable getProductById(int id) {
        return productDAO.getProductById(id);
    }

    @Override
    public void updateProduct(Vegetable v) {
        productDAO.updateProduct(v);
    }

    @Override
    public boolean updateProductAdmin(Vegetable oldProduct) {
        return productDAO.updateProductAdmin(oldProduct);
    }

    @Override
    public boolean updateDiscount(int pid, int discount) {
        return productDAO.updateDiscount(pid, discount);
    }

    @Override
    public boolean deleteProduct(int pid) {
        return productDAO.deleteProduct(pid);
    }

    @Override
    public List<Vegetable> searchVegetables(String keyword)
    {
        return productDAO.searchVegetables(keyword);
    }
}

