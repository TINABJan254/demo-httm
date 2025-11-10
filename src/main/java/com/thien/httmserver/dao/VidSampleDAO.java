package com.thien.httmserver.dao;

import com.thien.httmserver.model.Admin;
import com.thien.httmserver.model.VideoLabel;
import com.thien.httmserver.model.VideoSample;

import java.io.File;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class VidSampleDAO extends DAO{
    public VidSampleDAO(){
        super();
    }

    public ArrayList<VideoSample> searchSample(String name, int page, int limit){
        ArrayList<VideoSample> res = new ArrayList<>();

//        String sql = "SELECT * FROM tblVideoSample WHERE name LIKE ?";
        String sql = """
            SELECT s.id AS splId, s.name AS splName, s.path, s.description AS splDescription, s.createDate, s.tblAdminid,
                   lb.id AS labelId, lb.name as labelName, lb.description AS labelDescription
            FROM tblVideoSample s
            JOIN tblVideoLabel lb ON s.tblVideoLabelid = lb.id
            WHERE s.name LIKE ?
            LIMIT ? OFFSET ?
        """;
        int offset = (page - 1) * limit;
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, "%" + name + "%");
            ps.setInt(2, limit);
            ps.setInt(3, offset);

            var rs = ps.executeQuery();

            while (rs.next()) {
                VideoSample v = new VideoSample();
                v.setId(rs.getInt("splId"));
                v.setName(rs.getString("splName"));
                v.setCreateDate(rs.getDate("createDate"));
                v.setPath(rs.getString("path"));
                v.setDescription(rs.getString("splDescription"));

                Admin a = new Admin();
                a.setId(rs.getInt("tblAdminid"));
                v.setAdmin(a);

                VideoLabel lb = new VideoLabel(rs.getInt("labelId"), rs.getString("labelName"),
                        rs.getString("labelDescription"));
                v.setLabel(lb);

                res.add(v);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return res;
    }

    public boolean save(VideoSample videoSample){
        String sql = "INSERT INTO tblVideoSample (name, createDate, path, description, tblAdminid, tblVideoLabelid) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, videoSample.getName());
            ps.setDate(2, videoSample.getCreateDate());
            ps.setString(3, videoSample.getPath());
            ps.setString(4, videoSample.getDescription());
            ps.setInt(5, videoSample.getAdmin().getId());
            ps.setInt(6, videoSample.getLabel().getId());

            int rowsInserted = ps.executeUpdate();
            return rowsInserted > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteById(int id){

        //delete video
        String path = "";
        try (PreparedStatement ps = con.prepareStatement("SELECT path FROM tblVideoSample WHERE id = ?")) {
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                path = rs.getString("path");
                System.out.println(">>>>>>>>>>>" + path);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        String root = "D:\\Thien\\btl-httm\\httmserver\\";
        File fileToDelete = new File(root + path);

        if (fileToDelete.exists()) {
            boolean deleted = fileToDelete.delete();
            System.out.println("del success" + deleted);
        } else {
            System.out.println("file not exist");
        }

        //delete vidsample from database
        String sql = "DELETE FROM tblVideoSample WHERE id = ?";
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);

            int rowsDeleted = ps.executeUpdate();
            return rowsDeleted > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

    public VideoSample getById(int id){
        String sql = """
            SELECT s.id AS splId, s.name AS splName, s.path, s.createDate, s.description AS splDesc,
                lb.id AS lbId, lb.name as lbName, lb.description AS lbDesc
            FROM tblVideoSample s
            JOIN tblVideoLabel lb ON s.tblVideoLabelid = lb.id
            WHERE s.id = ?
        """;

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                VideoSample videoSample = new VideoSample();
                videoSample.setId(rs.getInt("splId"));
                videoSample.setName(rs.getString("splName"));
                videoSample.setCreateDate(rs.getDate("createDate"));
                videoSample.setPath(rs.getString("path"));
                videoSample.setDescription(rs.getString("splDesc"));
                videoSample.setLabel(new VideoLabel(rs.getInt("lbId"), rs.getString("lbName"), rs.getString("lbDesc")));

                return videoSample;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    public boolean update(VideoSample videoSample){
        String sql = """
            UPDATE tblVideoSample 
            SET name = ?, path = ?, description = ?, tblVideoLabelid = ?
            WHERE id = ?;
        """;

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, videoSample.getName());
            ps.setString(2, videoSample.getPath());
            ps.setString(3, videoSample.getDescription());
            ps.setInt(4, videoSample.getLabel().getId());
            ps.setInt(5, videoSample.getId());

            int rowsUpdated = ps.executeUpdate();
            return rowsUpdated > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }

}
