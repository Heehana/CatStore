package catstore.data;

import java.sql.*;
import java.util.*;

import catstore.business.*;

public class LineItemDB {

    //This method adds one lineItem to the LineItems table.
	public static long insert(long invoiceID, LineItem lineItem) {
	    Connection connection = null;
	    PreparedStatement ps = null;
	    ResultSet rs = null;
	    String query = "INSERT INTO LineItem(InvoiceID, ProductID, Quantity) " + 
	                   "VALUES (?, ?, ?)";
	    try {
	        connection = DataSourceUtils.getConnection();
	        ps = connection.prepareStatement(query);
	        ps.setLong(1, invoiceID);
	        
	        // 确保 productID 转换为 long 类型
	        // 如果 ProductID 是字符串，尝试转换为 long 类型
	        long productId = Long.parseLong(lineItem.getProduct().getCode()); // 假设 id 可以转换为 long
	        ps.setLong(2, productId);
	        
	        ps.setInt(3, lineItem.getQuantity());
	        return ps.executeUpdate();
	    } catch (SQLException | NumberFormatException e) {
	        System.err.println(e);
	        return 0;
	    } finally {
	        DBUtil.closeResultSet(rs);
	        DBUtil.closePreparedStatement(ps);
	        DataSourceUtils.freeConnection(connection);
	    }
	}

	public static List<LineItem> selectLineItems(long invoiceID) {
		// TODO Auto-generated method stub
		 Connection connection = null;
	        PreparedStatement ps = null;
	        ResultSet rs = null;
	        
	        String query = "SELECT * FROM LineItem WHERE InvoiceID = ?";
	        try {
	            connection = DataSourceUtils.getConnection();
	            ps = connection.prepareStatement(query);
	            ps.setLong(1, invoiceID);
	            rs = ps.executeQuery();
	            
	            List<LineItem> lineItems = new ArrayList<>();
	            while (rs.next()) {
	                LineItem lineItem = new LineItem();
	                
	                // 获取产品ID（转换为long）
	                long productID = rs.getLong("ProductID");
	                
	                // 使用selectProduct方法获取产品详情
	                Product product = ProductDB.selectProduct(productID);
	                lineItem.setProduct(product);
	                lineItem.setQuantity(rs.getInt("Quantity"));
	                lineItems.add(lineItem);
	            }
	            return lineItems;
	        } catch (SQLException e) {
	            System.err.println(e);
	            return null;
	        } finally {
	            DBUtil.closeResultSet(rs);
	            DBUtil.closePreparedStatement(ps);
	            DataSourceUtils.freeConnection(connection);
	        }
	}
}
