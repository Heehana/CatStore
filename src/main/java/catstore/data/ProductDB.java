package catstore.data;

import java.sql.*;
import java.util.*;

import catstore.business.*;

public class ProductDB {

    // This method returns null if a product isn't found.
    public static Product selectProduct(String productCode) {
        Connection connection = null; //数据库连接
        PreparedStatement ps = null;  //SQL语句
        ResultSet rs = null;          //查询结果

        String query = "SELECT * FROM Products WHERE ProductCode = ?"; //查询语句 //? 是一个占位符，通过 PreparedStatement 设置实际的 productCode 值
        try {
            connection = DataSourceUtils.getConnection();
            ps = connection.prepareStatement(query);
            ps.setString(1, productCode); 
            rs = ps.executeQuery();       
            if (rs.next()) {
                Product p = new Product();//创建Product对象
                
                    p.setCode(rs.getString("ProductCode"));
                    p.setCategory(rs.getString("category"));
                    p.setName(rs.getString("name"));
                    p.setImage(rs.getString("image"));
                    p.setDescription(rs.getString("description"));
                    p.setPrice(rs.getDouble("price"));
                    p.setOriginalPrice(rs.getDouble("originalPrice"));
                    p.setDiscountTag(rs.getString("discountTag"));
                    p.setFavorited(rs.getBoolean("isFavorited"));
                  
                  
                return p;
            } else {
                return null;
            }
        } catch (SQLException e) {
            System.err.println(e);
            return null;
        } finally {
            DBUtil.closeResultSet(rs);
            DBUtil.closePreparedStatement(ps);
            DataSourceUtils.freeConnection(connection);
        }
    }

    // This method returns null if a product isn't found.
    public static Product selectProduct(long productID) {
        Connection connection = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String query = "SELECT * FROM Products WHERE ProductCode = ?";
        try {
            connection = DataSourceUtils.getConnection();
            ps = connection.prepareStatement(query);
            ps.setLong(1, productID);
            rs = ps.executeQuery();
            if (rs.next()) {
            	 Product p = new Product();
                 
                 p.setCode(rs.getString("ProductCode"));
                 p.setCategory(rs.getString("category"));
                 p.setName(rs.getString("name"));
                 p.setImage(rs.getString("image"));
                 p.setDescription(rs.getString("description"));
                 p.setPrice(rs.getDouble("price"));
                 p.setOriginalPrice(rs.getDouble("originalPrice"));
                 p.setDiscountTag(rs.getString("discountTag"));
                 p.setFavorited(rs.getBoolean("isFavorited"));
               
                return p;
            } else {
                return null;
            }
        } catch (SQLException e) {
            System.err.println(e);
            return null;
        } finally {
            DBUtil.closeResultSet(rs);
            DBUtil.closePreparedStatement(ps);
            DataSourceUtils.freeConnection(connection);
        }
    }

    // This method returns all products.
    public static List<Product> selectProducts() {
        Connection connection = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String query = "SELECT * FROM Products";
        try {
            connection = DataSourceUtils.getConnection();
            ps = connection.prepareStatement(query);
            rs = ps.executeQuery();
            ArrayList<Product> products = new ArrayList<>();
            while (rs.next()) {
            	 Product p = new Product();
                 
                 p.setCode(rs.getString("ProductCode"));
                 p.setCategory(rs.getString("category"));
                 p.setName(rs.getString("name"));
                 p.setImage(rs.getString("image"));
                 p.setDescription(rs.getString("description"));
                 p.setPrice(rs.getDouble("price"));
                 p.setOriginalPrice(rs.getDouble("originalPrice"));
                 p.setDiscountTag(rs.getString("discountTag"));
                 p.setFavorited(rs.getBoolean("isFavorited"));
               
                products.add(p);
            }
            return products;
        } catch (SQLException e) {
            System.err.println(e);
            return null;
        } finally {
            DBUtil.closeResultSet(rs);
            DBUtil.closePreparedStatement(ps);
            DataSourceUtils.freeConnection(connection);
        }
    }
    
 // 方法返回所有Product的列表
    public static List<Product> getAllProducts() {
        Connection connection = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String query = "SELECT * FROM Products";
        try {
            connection = DataSourceUtils.getConnection();
            ps = connection.prepareStatement(query);
            rs = ps.executeQuery();
            ArrayList<Product> products = new ArrayList<>();
            while (rs.next()) {
            	 Product p = new Product();
                 
                 p.setCode(rs.getString("ProductCode"));
                 p.setCategory(rs.getString("category"));
                 p.setName(rs.getString("name"));
                 p.setImage(rs.getString("image"));
                 p.setDescription(rs.getString("description"));
                 p.setPrice(rs.getDouble("price"));
                 p.setOriginalPrice(rs.getDouble("originalPrice"));
                 p.setDiscountTag(rs.getString("discountTag"));
                 p.setFavorited(rs.getBoolean("isFavorited"));
               
                products.add(p);
            }
            return products;
        } catch (SQLException e) {
            System.err.println(e);
            return null;
        } finally {
            DBUtil.closeResultSet(rs);
            DBUtil.closePreparedStatement(ps);
            DataSourceUtils.freeConnection(connection);
        }
    }

    public boolean deleteProduct(String productCode) {
        Connection connection = null; //数据库连接
        PreparedStatement ps = null;  //SQL语句
        ResultSet rs = null;          //查询结果

        String query = "UPDATE Products SET is_active = 0 WHERE ProductCode = ?"; //更新语句 //? 是一个占位符，通过 PreparedStatement 设置实际的 productCode 值
        try {
            connection = DataSourceUtils.getConnection();
            ps = connection.prepareStatement(query);
            ps.setString(1, productCode);  
            int rows = ps.executeUpdate();//执行更新操作
            return rows > 0;//如果行更新,则返回true
        } catch (SQLException e) {
            System.err.println(e);
            return false;
        } finally {
            DBUtil.closeResultSet(rs);
            DBUtil.closePreparedStatement(ps);
            DataSourceUtils.freeConnection(connection);
        }
    }
    
    public boolean addProduct(Product product) {
    	Connection connection = null; //数据库连接
        PreparedStatement ps = null;  //SQL语句
        ResultSet rs = null;          //查询结果
        // SQL语句，注意列名要和数据库表结构一致
        String sql = "INSERT INTO Products (ProductCode, category, name, image, description, price, originalPrice, discountTag, isFavorited) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try {
        	connection = DataSourceUtils.getConnection();
            ps = connection.prepareStatement(sql);
        	
            
            // 设置参数
            ps.setString(1, product.getCode());             // 设置产品编码
            ps.setString(2, product.getCategory());         // 设置产品分类
            ps.setString(3, product.getName());             // 设置产品名称
            ps.setString(4, product.getImage());            // 设置图片URL
            ps.setString(5, product.getDescription());      // 设置描述
            ps.setDouble(6, product.getPrice());            // 设置价格
            ps.setDouble(7, product.getOriginalPrice());    // 设置原价
            ps.setString(8, product.getDiscountTag());      // 设置折扣标签
            ps.setBoolean(9, product.isFavorited());        // 设置是否被收藏
            
            // 执行更新
         
            int rowsAffected = ps.executeUpdate();
            System.err.println(rowsAffected);
            // 如果影响行数大于0，表示插入成功
            return rowsAffected > 0;
            
        } catch (SQLException e) {
            // 打印错误日志，实际项目中应使用日志框架
        	System.err.println("SQL Exception: " + e.getMessage());
            return false;
        }finally {
            
            DBUtil.closePreparedStatement(ps);
            DataSourceUtils.freeConnection(connection);
        }
    }

}
