package catstore.business;

import java.util.*;
import java.io.Serializable;
import java.text.NumberFormat;

public class Cart implements Serializable {

    private List<LineItem> items;//集合

    public Cart() {
        items = new ArrayList<>();
    }
//定义一个私有的List<LineItem>类型变量items，用于存储购物车中的商品项
    public void setItems(List<LineItem> lineItems) {
        items = lineItems;
    }

    public List<LineItem> getItems() {
        return items;
    }

    public int getCount() {
        return items.size();
    }

    public void addItem(LineItem item) {
        //If the item already exists in the cart, only the quantity is changed.
        String code = item.getProduct().getCode();
        int quantity = item.getQuantity();
        for (LineItem lineItem : items) {
            if (lineItem.getProduct().getCode().equals(code)) {
                lineItem.setQuantity(quantity);
                return;
            }
        }
        items.add(item);
    }

    public void removeItem(LineItem item) {
        String code = item.getProduct().getCode();
        for (int i = 0; i < items.size(); i++) {
            LineItem lineItem = items.get(i);
            if (lineItem.getProduct().getCode().equals(code)) {//当前 LineItem 对象的商品代码与要删除的商品代码匹配
                items.remove(i);
                return;
            }
        }
    }
    public String getTotalCurrencyFormat() {
        NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(Locale.CHINA);
        return currencyFormat.format(this.getTotalQuantity());
    }

    public int getTotalQuantity() {
        int total = 0;
        for (LineItem item : items) {
            total += item.getQuantity();
        }
        return total;
    }
}