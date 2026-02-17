package com.yash.vegmart.daoimpl;

import com.yash.vegmart.dao.ProductDAO;
import com.yash.vegmart.model.Category;
import com.yash.vegmart.model.Vegetable;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.List;

@Repository
public class ProductDAOImpl implements ProductDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public Category getcategoryById(int id) {
        return sessionFactory
                .getCurrentSession()
                .get(Category.class, id);
    }

    @Override
    public boolean saveProduct(Vegetable veg) {
        sessionFactory
                .getCurrentSession()
                .save(veg);
        return true;
    }

    @Override
    public List<Vegetable> getAllProducts() {
        return sessionFactory
                .getCurrentSession()
                .createQuery("FROM Vegetable", Vegetable.class)
                .list();
    }

    @Override
    public List<Vegetable> getProductsByCategory(int categoryId) {
        return sessionFactory
                .getCurrentSession()
                .createQuery(
                        "FROM Vegetable v WHERE v.category.categoryId = :catId",
                        Vegetable.class)
                .setParameter("catId", categoryId)
                .list();
    }

    @Override
    public Vegetable getProductById(int id) {
        return sessionFactory
                .getCurrentSession()
                .get(Vegetable.class, id);
    }

    @Override
    public void updateProduct(Vegetable veg) {
        sessionFactory
                .getCurrentSession()
                .update(veg);
    }

    @Override
    public boolean updateProductAdmin(Vegetable oldProduct) {
        sessionFactory
                .getCurrentSession()
                .update(oldProduct);
        return true;
    }

    @Override
    public boolean updateDiscount(int pid, int discount) {
        Vegetable v = sessionFactory
                .getCurrentSession()
                .get(Vegetable.class, pid);

        if (v != null) {
            v.setDiscount(discount);
            sessionFactory.getCurrentSession().update(v);
            return true;
        }
        return false;
    }

    @Override
    public boolean deleteProduct(int productId) {
        Vegetable veg = sessionFactory
                .getCurrentSession()
                .get(Vegetable.class, productId);

        if (veg != null) {
            sessionFactory.getCurrentSession().delete(veg);
            return true;
        }
        return false;
    }
    @Override
    public List<Vegetable> searchVegetables(String keyword) {

        return sessionFactory
                .getCurrentSession()
                .createQuery(
                        "FROM Vegetable v " +
                                "WHERE lower(v.name) LIKE :key " +
                                "OR lower(v.description) LIKE :key",
                        Vegetable.class
                )
                .setParameter("key", "%" + keyword.toLowerCase() + "%")
                .list();
    }
}
