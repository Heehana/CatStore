package catstore.business;

import java.text.NumberFormat;
import java.util.Locale;
import java.io.Serializable;

public class LineItem implements Serializable {

    private Long lineItemId;
    private Product product;
    private int quantity = 1;

    public LineItem() {
    }

    public Long getLineItemId() {
        return lineItemId;
    }

    public void setLineItemId(Long lineItemId) {
        this.lineItemId = lineItemId;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public Product getProduct() {
        return product;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public int getQuantity() {
        return quantity;
    }


    public double getTotal() {
        double total = product.getPrice() * quantity;
        return total;
    }

    // 获取格式化后的总价
    public String getTotalCurrencyFormat() {
        NumberFormat currency = NumberFormat.getCurrencyInstance();
        return currency.format(this.getTotal());
    }

    public String getPriceCurrencyFormat() {
        NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(Locale.CHINA);
        return currencyFormat.format(this.getProduct().getPrice());
    }

    // 获取产品ID（返回 String 类型）
    public String getProductId() {
        return product.getCode();  // 假设 Product 的 ID 是 String 类型
    }
}
