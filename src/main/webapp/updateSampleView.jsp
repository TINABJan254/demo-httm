<%--
  Created by IntelliJ IDEA.
  User: ADMIN
  Date: 02/11/2025
  Time: 23:58 CH
  To change this template use File | Settings | File Templates.
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin manage sample</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="<c:url value='/css/style.css' />">

</head>

<body>
<div class="wrapper">
    <jsp:include page = "sidebar.jsp"/>
    <jsp:include page="header.jsp"/>
    <div class="main">
        <main class="content px-3 py-4">
            <div class="container-fluid">
                <div class="mb-3">
                    <div class="inner-breadcrum">
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item"> <a href="<c:url value='/' />">Home</a></li>
                            <li class="breadcrumb-item"><a href="<c:url value='/manage/video-sample/' />">Manage video sample</a></li>
                            <li class="breadcrumb-item active">Update sample</li>
                        </ol>
                    </div>
                    <hr>
                    <div class="inner-form">
                        <div class="row">
                            <div class="col-12 col-md-6 mx-auto">
                                <div class="col-12 col-md-6 mx-auto mb-3">
                                    <h3>Update sample</h3>
                                </div>

                                <form method="post" enctype="multipart/form-data"
                                      action="<c:url value='/manage/video-sample/update' />" class="row">

                                    <!-- hidden id -->
                                    <input type="hidden" name="id" value="${sample.id}"/>

                                    <div class="mb-3 col-12 col-md-6">
                                        <label class="form-label">Name:</label>
                                        <input type="text" class="form-control" name="name"
                                               value="${sample.name}" />
                                    </div>

                                    <div class="mb-3 col-12 col-md-6">
                                        <label class="form-label">Label</label>
                                        <input type="text" class="form-control" name="label"
                                               value="${sample.label.name}" />
                                    </div>

                                    <div class="mb-3 col-12">
                                        <label class="form-label">Description:</label>
                                        <textarea class="form-control" name="description">${sample.description}</textarea>
                                    </div>

                                    <div class="mb-3 col-12 col-md-6">
                                        <label for="videoFile" class="form-label">Change video (optional):</label>
                                        <input class="form-control" type="file" id="videoFile" accept="video/*" name="videoFile">
                                    </div>

                                    <input type="hidden" name="path" value="${sample.path}"/>

                                    <div class="form-btn col-12 mb-5">
                                        <button type="submit" class="btn btn-warning">Update</button>
                                    </div>
                                </form>

                                <div class="mt-3">
                                    <p>Current video:</p>
                                    <video width="320" height="180" controls>
                                        <source src="${pageContext.request.contextPath}${sample.path}" type="video/mp4">
                                    </video>
                                </div>

                            </div>
                        </div>
                    </div>
                </div>
        </main>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>

</html>