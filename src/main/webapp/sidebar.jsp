<%--
  Created by IntelliJ IDEA.
  User: ADMIN
  Date: 26/10/2025
  Time: 16:12 CH
  To change this template use File | Settings | File Templates.
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<aside id="sidebar">
    <div class="">
        <div class="sidebar-title">
            <i class=""></i>
        </div>
    </div>

    <ul class="sidebar-nav">
        <li class="sidebar-item">
            <a href="<c:url value='/' />" class="sidebar-link">
                <i class="lni lni-dashboard"></i>
                <span>Home</span>
            </a>
        </li>
        <li class="sidebar-item">
            <a href="<c:url value='/manage/video-sample'/>" class="sidebar-link">
                <i class="lni lni-video"></i>
                <span>Manage video</span>
            </a>
        </li>
    </ul>

    <div class="sidebar-footer">
        <form id="logout-form" action="<c:url value='/logout'/>" method="post" style="display: none;"></form>
        <button type="submit" form="logout-form">
            <a href="#" class="sidebar-link">
                <i class="lni lni-exit"></i>
                <span>Logout</span>
            </a>
        </button>

    </div>
</aside>
