package catstore.business;

import java.math.BigDecimal; //处理大数
import java.text.NumberFormat;
import java.util.List;
import java.util.Locale;

public class Product {
    private String code; 
    private String category;
    private String name;
    private String image;
    private String description;
    private double price;  // 以适应带有货币符号
    private double originalPrice;  
    private String discountTag;
    private boolean isFavorited; 
    private boolean isActive;  // 添加isActive字段表示商品是否上架
  
    public Product() {}
    
    
    public String getCode() { return code; }
    public void setCode(String code) { this.code= code; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public double getPrice() { return price; }
    public void setPrice( double price) { this.price = price; }
    
    public String getPriceCurrencyFormat() {
        NumberFormat currency = NumberFormat.getCurrencyInstance(Locale.CHINA);
        return currency.format(price);
    }

    public double getOriginalPrice() { return originalPrice; }
    public void setOriginalPrice( double originalPrice) { this.originalPrice = originalPrice; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public String getDiscountTag() { return discountTag; }
    public void setDiscountTag(String discountTag) { this.discountTag = discountTag; }

    public boolean isFavorited() { return isFavorited; }
    public void setFavorited(boolean isFavorited) { this.isFavorited = isFavorited; }
    
    public boolean isActive() { return isActive; }
    public void setActive(boolean isActive) { this.isActive = isActive; }
    
    // Detail 类，用于存储产品细节
    public static class Detail {
        private String icon;
        private String text;

        public Detail(String icon, String text) {
            this.icon = icon;
            this.text = text;
        }

        public String getIcon() { return icon; }
        public void setIcon(String icon) { this.icon = icon; }

        public String getText() { return text; }
        public void setText(String text) { this.text = text; }
    }
}