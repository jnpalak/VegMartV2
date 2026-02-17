package com.yash.vegmart.daoimpl;

import com.yash.vegmart.dao.CategoryDAO;
import com.yash.vegmart.model.Category;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class CategoryDAOImpl implements CategoryDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public boolean saveCategory(Category category) {
        sessionFactory.getCurrentSession().save(category);
        return true;
    }

    @Override
    public List<Category> getCategory() {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Category", Category.class)
                .list();
    }
}
