
package com.tap.daoimp;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.List;
import java.util.ArrayList;
import java.sql.ResultSet;

import com.tap.model.OrderItem;
import com.tap.dao.OrderItemDAO;
import com.tap.utility.DbConnection;

public class OrderItemDAOImp implements OrderItemDAO {

    @Override
    public void addOrderItem(OrderItem orderitem) {

        String INSERT_QUERY =
            "INSERT INTO orderitem (orderid,quantity,itemtotal,menuid) VALUES (?, ?, ?, ?)";

        Connection con = DbConnection.getConnection();

        try {

            PreparedStatement pstmt = con.prepareStatement(INSERT_QUERY);

            pstmt.setInt(1, orderitem.getOrderid());
            pstmt.setInt(2, orderitem.getQuantity());
            pstmt.setBigDecimal(3, orderitem.getItemtotal());
            pstmt.setInt(4, orderitem.getMenuid());

            System.out.println("setted");

            pstmt.executeUpdate();

            System.out.println("exe");

        }
        catch(SQLException e) {
            e.printStackTrace();
            throw new RuntimeException(e);
        }
    }

    @Override
    public OrderItem getOrderItem(int orderitemid) {

        String SELECT_QUERY =
            "select * from orderitem where orderitemid=?";

        OrderItem orderitem = null;

        Connection con = DbConnection.getConnection();

        try {

            PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);

            pstmt.setInt(1, orderitemid);

            ResultSet res = pstmt.executeQuery();

            while(res.next()) {
                orderitem = getOrderItemFromResultSet(res);
            }

        }
        catch(SQLException e) {
            System.out.println(e.getMessage());
        }

        return orderitem;
    }

    public static OrderItem getOrderItemFromResultSet(ResultSet res)
            throws SQLException {

        int orderitemid = res.getInt("orderitemid");
        int orderid = res.getInt("orderid");
        int quantity = res.getInt("quantity");
        BigDecimal itemtotal = res.getBigDecimal("itemtotal");
        int menuid = res.getInt("menuid");

        OrderItem orderitem = new OrderItem(
            orderitemid,
            orderid,
            quantity,
            itemtotal,
            menuid
        );

        return orderitem;
    }

    @Override
    public void updateOrderItem(OrderItem orderitem) {

        String UPDATE_QUERY =
            "update orderitem set orderid=?,quantity=?,itemtotal=?,menuid=? where orderitemid=?";

        Connection con = DbConnection.getConnection();

        try {

            PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY);

            pstmt.setInt(1, orderitem.getOrderid());
            pstmt.setInt(2, orderitem.getQuantity());
            pstmt.setBigDecimal(3, orderitem.getItemtotal());
            pstmt.setInt(4, orderitem.getMenuid());
            pstmt.setInt(5, orderitem.getOrderitemid());

            int i = pstmt.executeUpdate();

            System.out.println(i);

        }
        catch(SQLException e) {
            System.out.println(e.getMessage());
        }
    }

    @Override
    public void deleteOrderItem(int orderitemid) {

        String DELETE_QUERY =
            "DELETE from orderitem where orderitemid=?";

        Connection con = DbConnection.getConnection();

        try {

            PreparedStatement pstmt = con.prepareStatement(DELETE_QUERY);

            pstmt.setInt(1, orderitemid);

            pstmt.executeUpdate();

        }
        catch(SQLException e) {
            System.out.println(e.getMessage());
        }
    }

    @Override
    public List<OrderItem> getOrderItemsByOrderId(int orderid) {

        String SELECT_QUERY =
            "SELECT * FROM orderitem WHERE orderid = ?";

        List<OrderItem> items = new ArrayList<>();

        try {

            Connection con = DbConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY);

            pstmt.setInt(1, orderid);

            ResultSet res = pstmt.executeQuery();

            while (res.next()) {

                OrderItem item = getOrderItemFromResultSet(res);

                items.add(item);
            }

        }
        catch (SQLException e) {
            e.printStackTrace();
        }

        return items;
    }

    @Override
    public List<OrderItem> getAllOrderItem() {

        String SELECT_QUERY = "SELECT * FROM orderitem";

        List<OrderItem> orderitem = new ArrayList<>();

        Connection con = DbConnection.getConnection();

        try {

            Statement stmt = con.createStatement();

            ResultSet res = stmt.executeQuery(SELECT_QUERY);

            while(res.next()) {

                OrderItem r = getOrderItemFromResultSet(res);

                orderitem.add(r);
            }

        }
        catch(SQLException e) {
            System.out.println(e.getMessage());
        }

        return orderitem;
    }
}
