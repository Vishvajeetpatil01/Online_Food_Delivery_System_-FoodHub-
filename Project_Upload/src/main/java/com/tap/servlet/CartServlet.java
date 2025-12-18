package com.tap.servlet;

import java.io.IOException;

import com.tap.daoimpl.MenuDaoImpl;
import com.tap.model.Cart;
import com.tap.model.CartItem;
import com.tap.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        // ----- Get oldRestaurantId safely -----
        Integer oldRestaurantId = (Integer) session.getAttribute("oldRestaurantId");
        if (oldRestaurantId == null) {
            oldRestaurantId = 0;
        }

        // ----- Get new restaurantId safely from MenuServlet-----
        Integer newRestaurantId = (Integer) session.getAttribute("restaurantId");
        if (newRestaurantId == null) {
            newRestaurantId = 0;
        }

        // ----- Get cart from session -----
        Cart cart = (Cart) session.getAttribute("cart");

        // ----- Create new cart if null OR restaurant changed -----
        if (cart == null || oldRestaurantId != newRestaurantId) {
        	System.out.println("New Cart is created...");
            cart = new Cart();
            session.setAttribute("cart", cart);
            session.setAttribute("oldRestaurantId", newRestaurantId);
        }

        String action = req.getParameter("action");

        if (action != null) {
            switch (action) {

                case "add":
                    addItemToCart(req, cart);
                    break;

                case "update":
                    updateItemInCart(req, cart);
                    break;

                case "delete":
                    deleteItemFromCart(req, cart);
                    break;

                case "clear":
                    session.removeAttribute("cart");
                    break;
            }
        }

        resp.sendRedirect("cart.jsp");
    }

    private void addItemToCart(HttpServletRequest req, Cart cart) {
        int menuId = Integer.parseInt(req.getParameter("menuId"));
        int quantity = Integer.parseInt(req.getParameter("quantity"));

        MenuDaoImpl impl = new MenuDaoImpl();
        Menu menu = impl.getMenu(menuId);

        CartItem cartItem = new CartItem(
                menuId,
                menu.getMenuName(),
                quantity,
                menu.getPrice()
        );

        cart.addItem(cartItem);
    }

    private void updateItemInCart(HttpServletRequest req, Cart cart) {
        int menuId = Integer.parseInt(req.getParameter("menuId"));
        int quantity = Integer.parseInt(req.getParameter("quantity"));

        if (quantity <= 0) {
            cart.removeItem(menuId);
            return;
        }

        cart.updateItem(menuId, quantity);
    }

    private void deleteItemFromCart(HttpServletRequest req, Cart cart) {
        int menuId = Integer.parseInt(req.getParameter("menuId"));
        cart.removeItem(menuId);
    }
}
