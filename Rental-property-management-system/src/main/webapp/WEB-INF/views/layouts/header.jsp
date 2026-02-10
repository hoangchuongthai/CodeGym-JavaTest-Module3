<%--
  Created by IntelliJ IDEA.
  User: thaih
  Date: 2026/02/10
  Time: 19:47
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">Rental Property Management System</a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent"
                aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">

                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#"
                       id="navbarSpaceDropdown" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">
                        Space Manager
                    </a>
                    <ul class="dropdown-menu" aria-labelledby="navbarSpaceDropdown">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/spaces/create">Add new</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/spaces">Show List</a></li>
                    </ul>
                </li>

            </ul>
        </div>
    </div>
</nav>
