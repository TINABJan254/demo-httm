<%--
  Created by IntelliJ IDEA.
  User: ADMIN
  Date: 26/10/2025
  Time: 16:12 CH
  To change this template use File | Settings | File Templates.
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<div class="sidebar">
    <!-- Home Button -->
    <div class="side-bar-item1">
        <i class="fas fa-home icon-traffic"></i>
        <p style="font-size: 20px; padding-top: 15px">
            <a href="<c:url value='/' />" style="color: white; text-decoration: none;">Home</a>
        </p>
    </div>

    <!-- Video Management Button with Dropdown -->
    <div class="side-bar-item">
        <div class="side-bar-item1" style="width: 100%;">
            <i class="fas fa-video icon-traffic"></i>
            <p style="font-size: 20px; padding-top: 15px">
                <a href="#" style="color: white; text-decoration: none;" onclick="toggleDropdown()">Manage Video</a>
            </p>
            <i class="fas fa-chevron-down icon-down" id="dropdown-arrow"></i>
        </div>

        <!-- Dropdown Menu -->
        <ul class="ul-chose" id="video-dropdown">
            <li>
                <a href="<c:url value='/manage/video-sample'/>" style="color: white; text-decoration: none;">All Videos</a>
            </li>
            <li>
                <a href="<c:url value='/manage/video-label'/>" style="color: white; text-decoration: none;">Add New Video</a>
            </li>
        </ul>
    </div>

    <!-- Logout Button -->
    <div class="side-bar-item1">
        <i class="fas fa-sign-out-alt icon-traffic"></i>
        <p style="font-size: 20px; padding-top: 15px">
            <a href="#" style="color: white; text-decoration: none;">Logout</a>
        </p>
    </div>
</div>

<script>
    function toggleDropdown() {
        const dropdown = document.getElementById('video-dropdown');
        const arrow = document.getElementById('dropdown-arrow');

        if (dropdown.style.display === 'block') {
            dropdown.style.display = 'none';
            arrow.classList.remove('fa-chevron-up');
            arrow.classList.add('fa-chevron-down');
        } else {
            dropdown.style.display = 'block';
            arrow.classList.remove('fa-chevron-down');
            arrow.classList.add('fa-chevron-up');
        }
    }
</script>