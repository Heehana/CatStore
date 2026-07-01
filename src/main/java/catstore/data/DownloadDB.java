package catstore.data;

import java.sql.*;

import catstore.business.*;

public class DownloadDB {

	public static long insert(Download download) {
		// ConnectionPool pool = ConnectionPool.getInstance();
		Connection connection = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		try {
			connection = DataSourceUtils.getConnection();

			String query = "INSERT INTO Download " + "(UserID, DownloadDate, ProductCode) " + "VALUES "
					+ "(?, NOW(), ?)";

			ps = connection.prepareStatement(query);
			ps.setLong(1, download.getUser().getId());
			ps.setString(2, download.getProductCode());
			return ps.executeUpdate();
		} catch (SQLException e) {
			System.err.println(e);
			return 0;
		} finally {
			DBUtil.closeResultSet(rs);
			DBUtil.closePreparedStatement(ps);
			DataSourceUtils.freeConnection(connection);
		}
	}
}