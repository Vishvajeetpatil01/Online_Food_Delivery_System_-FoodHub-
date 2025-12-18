package com.tap.model;

import java.util.HashMap;
import java.util.Map;

public class Cart {

    private Map<Integer, CartItem> items;

    public Cart() {
        items = new HashMap<>();
    }

    public void addItem(CartItem item) {
        int id = item.getItemId();

        if (items.containsKey(id)) {
            CartItem existing = items.get(id);
            existing.setQuantity(existing.getQuantity() + item.getQuantity());
        } else {
            items.put(id, item);
        }
    }

    public void updateItem(int id, int quantity) {
        if (items.containsKey(id)) {
            items.get(id).setQuantity(quantity);
        }
    }

    public void removeItem(int id) {
        items.remove(id);
    }

    public Map<Integer, CartItem> getItems() {
        return items;
    }
}
