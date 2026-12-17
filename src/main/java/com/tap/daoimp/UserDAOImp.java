
package com.tap.daoimp;

import java.util.List;
import java.util.ArrayList;
import java.sql.*;

import com.tap.dao.UserDAO;
import com.tap.model.User;
import com.tap.utility.DbConnection;

public class UserDAOImp implements UserDAO {

    @Override
    public int addUser(User user) {

        String INSERT_QUERY =
            "INSERT INTO users (name,email,password,address,role,phone,createdDate,lastLoginDate) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        Timestamp currentTime =
            new Timestamp(System.currentTimeMillis());

        try (Connection con = DbConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(
                 INSERT_QUERY, Statement.RETURN_GENERATED_KEYS)) {

            pstmt.setString(1, user.getName());
            pstmt.setString(2, user.getEmail());
            pstmt.setString(3, user.getPassword());
            pstmt.setString(4, user.getAddress());
            pstmt.setString(5, user.getRole());
            pstmt.setString(6, user.getPhone());

            pstmt.setTimestamp(7, currentTime);
            pstmt.setTimestamp(8, currentTime);

            int result = pstmt.executeUpdate();

            if (result > 0) {

                user.setCreatedDate(currentTime);
                user.setLastLoginDate(currentTime);

                try (ResultSet rs = pstmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        user.setUserId(rs.getInt(1));
                    }
                }
            }

            return result;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return 0;
    }

    @Override
    public User getUser(int id) {

        String SELECT_QUERY =
            "SELECT * FROM users WHERE id=?";

        try (Connection con = DbConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY)) {

            pstmt.setInt(1, id);

            try (ResultSet res = pstmt.executeQuery()) {

                if (res.next()) {
                    return getUserFromResultSet(res);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public static User getUserFromResultSet(ResultSet res)
            throws SQLException {

        int id = res.getInt("id");
        String name = res.getString("name");
        String email = res.getString("email");
        String password = res.getString("password");
        String address = res.getString("address");
        String role = res.getString("role");
        String phone = res.getString("phone");

        Timestamp createdDate =
            res.getTimestamp("createdDate");

        Timestamp lastLoginDate =
            res.getTimestamp("lastLoginDate");

        User user = new User(
            id,
            name,
            email,
            password,
            address,
            role,
            createdDate,
            lastLoginDate
        );

        user.setPhone(phone);

        return user;
    }

    @Override
    public void updateUser(User user) {

        String UPDATE_QUERY =
            "UPDATE users SET name=?, email=?, password=?, address=?, role=?, phone=?, lastLoginDate=? WHERE id=?";

        try (Connection con = DbConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(UPDATE_QUERY)) {

            pstmt.setString(1, user.getName());
            pstmt.setString(2, user.getEmail());
            pstmt.setString(3, user.getPassword());
            pstmt.setString(4, user.getAddress());
            pstmt.setString(5, user.getRole());
            pstmt.setString(6, user.getPhone());

            pstmt.setTimestamp(7,
                new Timestamp(System.currentTimeMillis()));

            pstmt.setInt(8, user.getUserId());

            pstmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteUser(int id) {

        String DELETE_QUERY =
            "DELETE FROM users WHERE id=?";

        try (Connection con = DbConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(DELETE_QUERY)) {

            pstmt.setInt(1, id);
            pstmt.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<User> getAllUser() {

        String SELECT_QUERY =
            "SELECT * FROM users";

        List<User> users = new ArrayList<>();

        try (Connection con = DbConnection.getConnection();
             Statement stmt = con.createStatement();
             ResultSet res = stmt.executeQuery(SELECT_QUERY)) {

            while (res.next()) {
                User user = getUserFromResultSet(res);
                users.add(user);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return users;
    }

    // Existing email login method
    public User getUserByEmail(String email) {

        String SELECT_QUERY =
            "SELECT * FROM users WHERE email=?";

        try (Connection con = DbConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY)) {

            pstmt.setString(1, email);

            try (ResultSet res = pstmt.executeQuery()) {

                if (res.next()) {
                    return getUserFromResultSet(res);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    // New mobile number lookup for OTP login
    public User getUserByPhone(String phone) {

        String SELECT_QUERY =
            "SELECT * FROM users WHERE phone=?";

        try (Connection con = DbConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(SELECT_QUERY)) {

            pstmt.setString(1, phone);

            try (ResultSet res = pstmt.executeQuery()) {

                if (res.next()) {
                    return getUserFromResultSet(res);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }
}
