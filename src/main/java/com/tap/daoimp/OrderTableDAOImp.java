
package com.tap.daoimp;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import com.tap.model.OrderTable;
import com.tap.utility.DbConnection;
import com.tap.dao.OrderTableDAO;

public class OrderTableDAOImp implements OrderTableDAO {

    @Override
    public int addOrderTable(OrderTable ordertable) {

        int orderid = 0;

        String INSERT_QUERY =
            "INSERT INTO ordertable (userid, orderdate, totalamount, status, paymentmethod, restaurantid) VALUES (?, ?, ?, ?, ?, ?)";

        try {

            Connection con = DbConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(
                INSERT_QUERY,
                Statement.RETURN_GENERATED_KEYS
            );

            pstmt.setInt(1, ordertable.getUserid());

            pstmt.setTimestamp(2,
                new Timestamp(System.currentTimeMillis()));

            pstmt.setBigDecimal(3, ordertable.getTotalamount());

            pstmt.setString(4, ordertable.getStatus());

            pstmt.setString(5, ordertable.getPaymentmethod());

            pstmt.setInt(6, ordertable.getRestaurantid());

            int i = pstmt.executeUpdate();

            if (i > 0) {

                ResultSet rs = pstmt.getGeneratedKeys();

                if (rs.next()) {
                    orderid = rs.getInt(1);
                }
            }

        } catch (SQLException e) {

            e.printStackTrace();

            throw new RuntimeException(e);
        }

        if (orderid > 0) {
            return orderid;
        }

        throw new RuntimeException("Order ID not generated");
    }

    @Override
    public OrderTable getOrderTable(int orderid) {

        String SELECT_QUERY =
            "SELECT * FROM ordertable WHERE orderid=?";

        OrderTable ordertable = null;

        Connection con = DbConnection.getConnection();

        try {

            PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);

            pstmt.setInt(1, orderid);

            ResultSet res = pstmt.executeQuery();

            while (res.next()) {
                ordertable = getOrderTableFromResultSet(res);
            }

        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }

        return ordertable;
    }

    public static OrderTable getOrderTableFromResultSet(ResultSet res)
            throws SQLException {

        int orderid = res.getInt("orderid");
        int userid = res.getInt("userid");
        Timestamp orderdate = res.getTimestamp("orderdate");
        BigDecimal totalamount = res.getBigDecimal("totalamount");
        String status = res.getString("status");
        String paymentmethod = res.getString("paymentmethod");
        int restaurantid = res.getInt("restaurantid");

        OrderTable ordertable = new OrderTable(
            orderid,
            userid,
            orderdate,
            totalamount,
            status,
            paymentmethod,
            restaurantid
        );

        return ordertable;
    }

    @Override
    public void updateOrderTable(OrderTable ordertable) {

        String UPDATE_QUERY =
            "UPDATE ordertable SET userid=?, orderdate=?, totalamount=?, status=?, paymentmethod=?, restaurantid=? WHERE orderid=?";

        Connection con = DbConnection.getConnection();

        try {

            PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);

            pstmt.setInt(1, ordertable.getUserid());
            pstmt.setTimestamp(2, ordertable.getOrderdate());
            pstmt.setBigDecimal(3, ordertable.getTotalamount());
            pstmt.setString(4, ordertable.getStatus());
            pstmt.setString(5, ordertable.getPaymentmethod());
            pstmt.setInt(6, ordertable.getRestaurantid());
            pstmt.setInt(7, ordertable.getOrderid());

            int i = pstmt.executeUpdate();

            System.out.println(i);

        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }

    @Override
    public void deleteOrderTable(int orderid) {

        String DELETE_QUERY =
            "DELETE FROM ordertable WHERE orderid=?";

        Connection con = DbConnection.getConnection();

        try {

            PreparedStatement pstmt = con.prepareStatement(DELETE_QUERY);

            pstmt.setInt(1, orderid);

            pstmt.executeUpdate();

        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }

    @Override
    public List<OrderTable> getAllOrderTable() {

        String SELECT_QUERY = "SELECT * FROM ordertable";

        List<OrderTable> ordertable = new ArrayList<>();

        Connection con = DbConnection.getConnection();

        try {

            Statement stmt = con.createStatement();

            ResultSet res = stmt.executeQuery(SELECT_QUERY);

            while (res.next()) {

                OrderTable r = getOrderTableFromResultSet(res);

                ordertable.add(r);
            }

        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }

        return ordertable;
    }

    // Get all orders belonging to a particular user
    @Override
    public List<OrderTable> getOrdersByUserId(int userid) {

        String SELECT_QUERY =
            "SELECT * FROM ordertable WHERE userid = ? ORDER BY orderdate DESC";

        List<OrderTable> orders = new ArrayList<>();

        try {

            Connection con = DbConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);

            pstmt.setInt(1, userid);

            ResultSet res = pstmt.executeQuery();

            while (res.next()) {

                OrderTable order = getOrderTableFromResultSet(res);

                orders.add(order);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return orders;
    }
}
