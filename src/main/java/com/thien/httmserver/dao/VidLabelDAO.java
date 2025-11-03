package com.thien.httmserver.dao;

import com.thien.httmserver.model.VideoLabel;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class VidLabelDAO extends DAO{
    public VidLabelDAO(){
        super();
    }

    public VideoLabel findByName(String name) {
        String sql = "SELECT * FROM tblVideoLabel WHERE name = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, name);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                VideoLabel v = new VideoLabel(rs.getInt("id"),
                        rs.getString("name"), rs.getString("description"));
                return v;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public int save(VideoLabel v) {
        String sql = "INSERT INTO tblVideoLabel (name, description) VALUES (?, ?)";
        int generatedId = -1;
        try (PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, v.getName());
            ps.setString(2, v.getDescription());

            int rowsInserted = ps.executeUpdate();
            if (rowsInserted > 0) {
                try (ResultSet rs = ps.getGeneratedKeys()) {
                    if (rs.next()) {
                        generatedId = rs.getInt(1);
                    }
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return generatedId;
    }
}
