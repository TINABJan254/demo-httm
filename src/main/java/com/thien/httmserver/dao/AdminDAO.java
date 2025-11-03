package com.thien.httmserver.dao;

import com.thien.httmserver.model.Admin;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdminDAO extends DAO{

    public AdminDAO() {
        super();
    }

    public Admin checkLogin(String username, String password) {
        String sql = "SELECT * FROM tblAdmin WHERE username = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String pass = rs.getString("password");
                if (pass.equals(password)) {
                    return new Admin(rs.getInt("id"), username, rs.getString("fullname"), rs.getString("email"));
                } else {
                    return null;
                }
            }
        } catch (SQLException e){
            e.printStackTrace();
        }

        return null;
    }
}
