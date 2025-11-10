package com.thien.httmserver.control;

import com.thien.httmserver.dao.VidLabelDAO;
import com.thien.httmserver.dao.VidSampleDAO;
import com.thien.httmserver.model.Admin;
import com.thien.httmserver.model.VideoLabel;
import com.thien.httmserver.model.VideoSample;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;

@WebServlet("/manage/video-sample/*")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,
        maxFileSize = 1024 * 1024 * 50,
        maxRequestSize = 1024 * 1024 * 100
)
public class VidSampleControl extends HttpServlet {

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String path = request.getPathInfo();
        if (path == null || path.equals("/")) {
            String key = (request.getParameter("keyword") != null) ?  request.getParameter("keyword") : "";
            int page = (request.getParameter("page") != null) ? Integer.parseInt(request.getParameter("page")) : 1;
            ArrayList<VideoSample> videoSamples = this.searchSample(key, page, 10);

            request.setAttribute("totalPages", (int) Math.ceil((double) videoSamples.size() / 10));
            request.setAttribute("currentPage", page);

            System.out.println(videoSamples.size());
            System.out.println(request.getAttribute("currentPage") + " " + request.getAttribute("totalPages"));

            request.setAttribute("videoSamples", videoSamples);
            request.getRequestDispatcher("/manageVideoSampleView.jsp").forward(request, response);
        } else {
            switch (path) {
                case "/add":
                    request.getRequestDispatcher("/addSampleView.jsp").forward(request, response);
                    break;
                case  "/detail":
                    handleViewSampleDetail(request, response);
                    break;
                case "/update":
                    VidSampleDAO vidSampleDAO = new VidSampleDAO();
                    VideoSample videoSample = vidSampleDAO.getById(Integer.parseInt(request.getParameter("id")));
                    request.setAttribute("sample", videoSample);
                    request.getRequestDispatcher("/updateSampleView.jsp").forward(request, response);
                    break;
            }
        }

    }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("admin") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String path = request.getPathInfo();
        switch (path) {
            case "/add":
                handleAddSample(request, session);
                response.sendRedirect(request.getContextPath() + "/manage/video-sample");
                break;
            case "/delete":
                handleDelSample(Integer.parseInt(request.getParameter("sampleId")));
                response.sendRedirect(request.getContextPath() + "/manage/video-sample");
                break;
            case "/update":
                handleUpdateSample(request, session);
                response.sendRedirect(request.getContextPath() + "/manage/video-sample");
                break;
        }
    }

    public ArrayList<VideoSample> searchSample(String keyword,  int page,  int limit) {
        VidSampleDAO vidSampleDAO = new VidSampleDAO();
        return vidSampleDAO.searchSample(keyword, page, limit);
    }

    private void handleAddSample(HttpServletRequest request, HttpSession session) throws ServletException, IOException {
        Part filePart = request.getPart("videoFile");
        String videoName = request.getParameter("name");
        String originalFileName = filePart.getSubmittedFileName();

        String fileExtension = "";
        int dotIndex = originalFileName.lastIndexOf('.');
        if (dotIndex >= 0) {
            fileExtension = originalFileName.substring(dotIndex);
        }

        String uploadPath = "D:\\Thien\\btl-httm\\httmserver\\uploads\\videos";

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        String savedFileName = System.currentTimeMillis() + "_" + videoName + fileExtension;
        String fullPath = uploadPath + File.separator + savedFileName;

        filePart.write(fullPath);

        System.out.println("save at: " + fullPath);

        //handle save video sample
        VidLabelDAO vidLabelDAO = new VidLabelDAO();
        VideoLabel vidLabel = vidLabelDAO.findByName(request.getParameter("label").toLowerCase());
        if (vidLabel == null) {
            vidLabel = new VideoLabel(request.getParameter("label").toLowerCase(), "auto gen");
            vidLabel.setId(vidLabelDAO.save(vidLabel));
        }

        Admin ad = (Admin) session.getAttribute("admin");

        VideoSample v = new VideoSample(videoName, new java.sql.Date(System.currentTimeMillis()),
                vidLabel, "/uploads/videos/" + savedFileName, request.getParameter("description"), ad);

        VidSampleDAO splDAO = new VidSampleDAO();
        splDAO.save(v);
    }

    private void handleDelSample(int sampleId) throws IOException {
        VidSampleDAO splDAO = new VidSampleDAO();
        splDAO.deleteById(sampleId);
    }

    private void handleViewSampleDetail(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        VidSampleDAO splDAO = new VidSampleDAO();
        VideoSample videoSample = splDAO.getById(Integer.parseInt(request.getParameter("id")));

        if (videoSample != null) {
            request.setAttribute("sample", videoSample);
        }

        request.getRequestDispatcher("/sampleDetail.jsp").forward(request, response);
    }

    private void handleUpdateSample(HttpServletRequest request, HttpSession session) throws ServletException, IOException {
        //add new video
        Part filePart = request.getPart("videoFile");
        String videoName = request.getParameter("name");
        String originalFileName = filePart.getSubmittedFileName();
        String savedFileName = new File(request.getParameter("path")).getName();

        if (originalFileName != null && !originalFileName.equals("")) {
            String fileExtension = "";
            int dotIndex = originalFileName.lastIndexOf('.');
            if (dotIndex >= 0) {
                fileExtension = originalFileName.substring(dotIndex);
            }

            String uploadPath = "D:\\Thien\\btl-httm\\httmserver\\uploads\\videos";

            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }

            savedFileName = System.currentTimeMillis() + "_" + videoName + fileExtension;
            String fullPath = uploadPath + File.separator + savedFileName;

            filePart.write(fullPath);

            //delete old video
            String root = "D:\\Thien\\btl-httm\\httmserver\\";
            File fileToDelete = new File(root + request.getParameter("path"));

            if (fileToDelete.exists()) {
                boolean deleted = fileToDelete.delete();
                System.out.println("del success" + deleted);
            } else {
                System.out.println("file not exist");
            }
        }


        //get vid label
        VidLabelDAO vidLabelDAO = new VidLabelDAO();
        VideoLabel vidLabel = vidLabelDAO.findByName(request.getParameter("label"));
        if (vidLabel == null) {
            vidLabel = new VideoLabel(request.getParameter("label"), "auto gen");
            vidLabel.setId(vidLabelDAO.save(vidLabel));
        }

        Admin ad = (Admin) session.getAttribute("admin");

        VideoSample v = new VideoSample(Integer.parseInt(request.getParameter("id")), videoName, new java.sql.Date(System.currentTimeMillis()),
                vidLabel, "/uploads/videos/" + savedFileName, request.getParameter("description"), ad);

        VidSampleDAO splDAO = new VidSampleDAO();
        splDAO.update(v);
    }

}
