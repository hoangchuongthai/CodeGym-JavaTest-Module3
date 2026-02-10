<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container">
    <%@ include file="./layouts/header.jsp"%>

    <div class="col-12 mx-auto">
        <h2 class="text-center mt-4">Home Page</h2>
        <p class="text-center mt-2 text-muted">
            Rental Property Management System helps manage the space and related information.
        </p>
    </div>

    <div class="row mt-4 g-3">
        <div class="col-md-9">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title mb-3">Main Functions</h5>
                    <ul class="mb-0">
                        <li><b>Space Manager:</b> Add New / Show List / Search / Delete</li>
                    </ul>

                    <div class="mt-3">
                        <a class="btn btn-success me-2" href="${pageContext.request.contextPath}/spaces/create">Add new Space</a>
                        <a class="btn btn-outline-primary me-2" href="${pageContext.request.contextPath}/spaces">Space List</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js"></script>
</body>
</html>
