package com.thien.httmserver.control;

import com.thien.httmserver.dao.VidSampleDAO;
import com.thien.httmserver.model.VideoSample;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.*;

@WebServlet("/videos")
public class DisplayVidControl extends HttpServlet {

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        VidSampleDAO vidSampleDAO = new VidSampleDAO();
        VideoSample video = vidSampleDAO.getById(id);

        if (video != null) {

            String root = "D:/Thien/btl-httm/httmserver";

            String vidPath = video.getPath();
            if (vidPath.startsWith("/")) {
                vidPath = vidPath.substring(1);
            }
            File videoFile = new File(root, vidPath);

            if (!videoFile.exists()) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found");
                return;
            }
            response.setContentType("video/mp4");
            response.setContentLengthLong(videoFile.length());

            try (var in = new FileInputStream(videoFile);
                 var out = response.getOutputStream()) {
                byte[] buffer = new byte[8192];
                int bytesRead;
                while ((bytesRead = in.read(buffer)) != -1) {
                    out.write(buffer, 0, bytesRead);
                }
            }
        }
    }

}
