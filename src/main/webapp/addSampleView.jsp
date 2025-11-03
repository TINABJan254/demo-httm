<%--
  Created by IntelliJ IDEA.
  User: ADMIN
  Date: 26/10/2025
  Time: 17:11 CH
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
    <div class="main">
        <jsp:include page="header.jsp"/>
        <main class="content px-3 py-4">
            <div class="container-fluid">
                <div class="mb-3">
                    <div class="inner-breadcrum">
                        <ol class="breadcrumb mb-4">
                            <li class="breadcrumb-item"> <a href="<c:url value='/' />">Home</a></li>
                            <li class="breadcrumb-item">Manage video sample</li>
                            <li class="breadcrumb-item active">Add sample</li>
                        </ol>
                    </div>
                    <hr>
                    <div class="inner-form">
                        <div class="row">
                            <div class="col-12 col-md-6 mx-auto">
                                <div class="col-12 col-md-6 mx-auto mb-3">
                                    <h3>Add video sample</h3>
                                </div>
                                <form method="post" enctype="multipart/form-data" action="<c:url value='/manage/video-sample/add' />" class="row">

                                    <div class="mb-3 col-12 col-md-6">
                                        <label class="form-label">Name:</label>

                                        <input type="text" class="form-control" name = "name"/>
                                    </div>

                                    <div class="mb-3 col-12 col-md-6">
                                        <label class="form-label">Label</label>

                                        <input type="text" class="form-control" name = "label"/>
                                    </div>

                                    <div class="mb-3 col-12">
                                        <label class="form-label">Description:</label>

                                        <textarea type="text" class="form-control" name="description"></textarea>
                                    </div>

                                    <div class="mb-3 col-12 col-md-6">
                                        <label for="videoFile" class="form-label">Video:</label>
                                        <input class="form-control" type="file" id="videoFile" accept="video/*" name="videoFile">
                                    </div>

                                    <div class="form-btn col-12 mb-5">
                                        <button type="submit" class="btn btn-primary">Add</button>
                                    </div>
                                </form>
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