<%--
  Created by IntelliJ IDEA.
  User: ADMIN
  Date: 02/11/2025
  Time: 10:08 SA
  To change this template use File | Settings | File Templates.
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<html>
<head>
    <title>Title</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="<c:url value='/css/style.css' />">
</head>
<body>
    <jsp:include page = "sidebar.jsp"/>
    <div class="main">
        <jsp:include page="header.jsp"/>
        <main class="content px-3 py-4">
            <div class="container-fluid">
                <div class="mb-3">
                    <div class="inner-breadcrum">
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item"> <a href="<c:url value='/' />">Home</a></li>
                            <li class="breadcrumb-item"> <a href="<c:url value='/manage/video-sample'/>">Manage sample</a></li>
                            <li class="breadcrumb-item active">View detail</li>
                        </ol>
                    </div>
                    <hr>
<%--                    <div class="inner-head">--%>
<%--                        <h3 class="fw-bold fs-4 my-3">Video sample with id = ${sample.id}</h3>--%>
<%--                    </div>--%>
                    <div class="sample-content">
<%--                        <div class="inner-product-image">--%>
<%--                            <img src="/images/product/${product.image}" alt="">--%>
<%--                        </div>--%>
                        <video width="640" height="360" controls>
                            <source src="${pageContext.request.contextPath}${sample.path}" type="video/mp4">
                            Trình duyệt của bạn không hỗ trợ thẻ video.
                        </video>

                        <div class="inner-sample-info">
                            <table class="table table-striped">
                                <tr>
                                    <th>ID</th>
                                    <td>${sample.id}</td>
                                </tr>
                                <tr>
                                    <th>Name</th>
                                    <td>${sample.name}</td>
                                </tr>
                                <tr>
                                    <th>Label</th>
                                    <td>${sample.label.name}</td>
                                </tr>
                                <tr>
                                    <th>Path</th>
                                    <td>${sample.path}</td>
                                </tr>
                                <tr>
                                    <th>Create date</th>
                                    <td><fmt:formatDate value="${sample.createDate}" pattern="dd/MM/yyyy" /></td>
                                </tr>
                                <tr>
                                    <th>Description</th>
                                    <td>${sample.description}</td>
                                </tr>

                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>
