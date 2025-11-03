<%--
  Created by IntelliJ IDEA.
  User: ADMIN
  Date: 26/10/2025
  Time: 16:12 CH
  To change this template use File | Settings | File Templates.
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<div class="header">
    <div class="container">
        <div class="inner-wrap">
            <div class="inner-content">
                <span class="text-dark fw-bold">Welcome! ${sessionScope.admin.fullName}</span>
            </div>
            <div class="inner-avatar">
                <i style="color: #041e38;" class="fas fa-user-circle fa-2x ms-3 me-2"></i>
            </div>
        </div>
    </div>
</div>