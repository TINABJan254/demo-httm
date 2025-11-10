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
    <title>Admin manage</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link href="https://cdn.lineicons.com/4.0/lineicons.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="<c:url value='/css/style.css' />">

    <!-- JavaScript để cập nhật giá trị id -->
    <script>
        function setDeleteId(vidSampleId) {
            document.getElementById("deleteVidSampleId").value = vidSampleId;
        }
    </script>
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
                            <li class="breadcrumb-item active">Manage video sample</li>
                        </ol>
                    </div>
                    <hr>
                    <div class="inner-head">
                        <h3 class="fw-bold fs-4 my-3"></h3>
                        <a href="<c:url value='/manage/video-sample/add'/>">
                            <button class="btn btn-primary">Add sample</button>
                        </a>
                    </div>
                   <!-- Thanh Search -->
                    <div class="inner-search mb-4">
                        <div class="row">
                            <div class="col-md-8">
                                <form action="<c:url value='/manage/video-sample'/>" method="GET" class="row g-3 align-items-center">
                                    <div class="col-auto">
                                        <label for="searchKeyword" class="col-form-label fw-bold">Search:</label>
                                    </div>
                                    <div class="col-auto">
                                        <input type="text"
                                               class="form-control"
                                               id="searchKeyword"
                                               name="keyword"
                                               placeholder="Enter name sample"
                                               value="${param.keyword}">
                                    </div>
                                    <div class="col-auto">
                                        <button type="submit" class="btn btn-success">
                                            <i class="fas fa-search me-1"></i> Search
                                        </button>
                                    </div>
                                    <c:if test="${not empty param.keyword}">
                                        <div class="col-auto">
                                            <a href="<c:url value='/manage/video-sample'/>" class="btn btn-secondary">
                                                <i class="fas fa-times me-1"></i> Reset
                                            </a>
                                        </div>
                                    </c:if>
                                </form>
                            </div>
                        </div>
                    </div>
                    <!-- End Thanh Search -->

                    <div class="inner-table-header mb-3">
                        <h3 class="fw-bold fs-4">Results</h3>
                    </div>

                    <div class="inner-table">
                        <div class="row">
                            <div class="col-12 mx-auto">
                                <table class="table table-striped">
                                    <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Name</th>
                                        <th>Label</th>
                                        <th>Path</th>
                                        <th>Create date</th>
                                        <th>Action</th>
                                    </tr>
                                    </thead>
                                    <tbody>

                                    <c:forEach var="sample" items="${videoSamples}">
                                        <tr>
                                            <th>${sample.id}</th>
                                            <td>${sample.name}</td>
<%--                                            <td>${sample.description}</td>--%>
                                            <td>${sample.label != null ? sample.label.name : 'N/A'}</td>
                                            <td>${sample.path}</td>
                                            <td><fmt:formatDate value="${sample.createDate}" pattern="dd/MM/yyyy" /></td>

<%--                                            <td>${sample.admin != null ? sample.admin.id : 'N/A'}</td>--%>
                                            <td>
                                                <a href="<c:url value='/manage/video-sample/detail?id=${sample.id}'/>" class="btn btn-success">View</a>
                                                <a href="<c:url value='/manage/video-sample/update?id=${sample.id}'/>" class="btn btn-warning mx-2">Update</a>
                                                <!-- Button trigger modal -->
                                                <button type="button" class="btn btn-danger" onclick="setDeleteId('${sample.id}')" data-bs-toggle="modal" data-bs-target="#deleteWarningModal">
                                                    Delete
                                                </button>

                                                <!-- Modal -->
                                                <div class="modal fade" id="deleteWarningModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
                                                    <div class="modal-dialog">
                                                        <div class="modal-content">
                                                            <div class="modal-header">
                                                                <h1 class="modal-title fs-5" id="exampleModalLabel">Warning</h1>
                                                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                                            </div>
                                                            <div class="modal-body">
                                                                Are you sure to delete this sample?
                                                            </div>
                                                            <div class="modal-footer">
                                                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">No</button>
                                                                <form action="<c:url value='/manage/video-sample/delete'/>" method = "POST">
                                                                    <input type="hidden" name="sampleId" id="deleteVidSampleId"/>
                                                                    <button type="submit button" class="btn btn-success">Yes</button>
                                                                </form>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>

                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
<%-- pagination
                <c:if test="${totalPages > 0}">
                    <div class="inner-pagination">
                        <a class="${1 eq currentPage ? 'page-link disabled' : 'page-link'}" href="/admin/product?limit=${limit}&page=${currentPage - 1}">&laquo;</a>

                        <c:forEach begin="0" end="${totalPages - 1}" varStatus="loop">
                            <a class="${(loop.index + 1) eq currentPage ? 'page-link active' : 'page-link'}" href="/admin/product?limit=${limit}&page=${loop.index + 1}">${loop.index + 1}</a>
                        </c:forEach>

                        <a class="${totalPages eq currentPage ? 'page-link disabled' : 'page-link'}" href="/admin/product?limit=${limit}&page=${currentPage + 1}">&raquo;</a>

                        <div class="option__page__limit">
                            <p>Size:</p>
                            <select name="limit" id="limit_select">
                                <option value="5" ${limit == 5 ? 'selected' : ''}>5</option>
                                <option value="10" ${limit == 10 ? 'selected' : ''}>10</option>
                                <option value="15" ${limit == 15 ? 'selected' : ''}>15</option>
                                <option value="20" ${limit == 20 ? 'selected' : ''}>20</option>
                            </select>
                            <input type="hidden" name="page" value="${currentPage}" />
                        </div>
                    </div>
                </c:if>
--%>

                <c:if test="${totalPages > 0}">
                    <div class="inner-pagination">

                        <!-- Nút Previous -->
                        <c:url var="prevUrl" value="/manage/video-sample">
                            <c:param name="page" value="${currentPage - 1}" />
                            <c:if test="${not empty param.keyword}">
                                <c:param name="keyword" value="${param.keyword}" />
                            </c:if>
                        </c:url>
                        <a class="page-link ${currentPage == 1 ? 'disabled' : ''}" href="${prevUrl}">&laquo;</a>

                        <!-- Các trang -->
                        <c:forEach begin="1" end="${totalPages}" var="i">
                            <c:url var="pageUrl" value="/manage/video-sample">
                                <c:param name="page" value="${i}" />
                                <c:if test="${not empty param.keyword}">
                                    <c:param name="keyword" value="${param.keyword}" />
                                </c:if>
                            </c:url>
                            <a class="page-link ${i == currentPage ? 'active' : ''}" href="${pageUrl}">${i}</a>
                        </c:forEach>

                        <!-- Nút Next -->
                        <c:url var="nextUrl" value="/manage/video-sample">
                            <c:param name="page" value="${currentPage + 1}" />
                            <c:if test="${not empty param.keyword}">
                                <c:param name="keyword" value="${param.keyword}" />
                            </c:if>
                        </c:url>
                        <a class="page-link ${currentPage == totalPages ? 'disabled' : ''}" href="${nextUrl}">&raquo;</a>

                    </div>
                </c:if>


            <%--
                <div class="inner-pagination">
                    <!-- Nút Previous -->
                    <a class="page-link" href="/manage/video-sample?limit=10&page=1">&laquo;</a>

                    <!-- Các trang -->
                    <a class="page-link active" href="/manage/video-sample?limit=10&page=1">1</a>
                    <a class="page-link" href="/manage/video-sample?limit=10&page=2">2</a>
                    <a class="page-link" href="/manage/video-sample?limit=10&page=3">3</a>

                    <!-- Nút Next -->
                    <a class="page-link" href="/manage/video-sample?limit=10&page=3">&raquo;</a>
                </div>
--%>

            </div>
    </div>
    </main>
</div>
</div>
</div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>

</html>