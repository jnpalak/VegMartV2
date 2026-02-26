package com.yash.vegmart.serviceimpl;

import com.yash.vegmart.dao.CategoryDAO;
import com.yash.vegmart.model.Category;
import com.yash.vegmart.service.CategoryService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class CategoryServiceImpl implements CategoryService {

    @Autowired
    private CategoryDAO categoryDAO;

    @Override
    public boolean addCategory(Category category)
    {
        return categoryDAO.saveCategory(category);
    }

    @Override
    public List<Category> getCategory() {
        return categoryDAO.getCategory();
    }

}
