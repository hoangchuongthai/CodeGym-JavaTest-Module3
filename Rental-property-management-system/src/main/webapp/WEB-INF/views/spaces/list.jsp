<%--&lt;%&ndash;--%>
<%--  Created by IntelliJ IDEA.--%>
<%--  User: thaih--%>
<%--  Date: 2026/02/10--%>
<%--  Time: 19:43--%>
<%--  To change this template use File | Settings | File Templates.--%>
<%--&ndash;%&gt;--%>
<%--<%@ page import="java.util.List" %>--%>
<%--<%@ page import="com.codegym.myapp.entities.Space" %>--%>
<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>--%>

<%--<%--%>
<%--    List<Space> spaces = (List<Space>) request.getAttribute("spaces");--%>
<%--    String filterType = (String) request.getAttribute("filterType");--%>
<%--    String filterPrice = (String) request.getAttribute("filterPrice");--%>
<%--    String filterFloor = (String) request.getAttribute("filterFloor");--%>
<%--    if (filterType == null) filterType = "";--%>
<%--    if (filterPrice == null) filterPrice = "";--%>
<%--    if (filterFloor == null) filterFloor = "";--%>
<%--%>--%>

<%--<html>--%>
<%--<head>--%>
<%--    <title>Spaces</title>--%>
<%--    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet"--%>
<%--          integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">--%>
<%--</head>--%>
<%--<body>--%>
<%--<div class="container">--%>
<%--    <%@ include file="../layouts/header.jsp"%>--%>

<%--    <div class="col-12 mx-auto">--%>
<%--        <h2 class="text-center mt-4">Space List</h2>--%>

<%--        <div class="d-flex justify-content-between mt-4">--%>
<%--            <a href="/spaces/create" class="btn btn-success">Create</a>--%>

<%--            <form class="row g-2" method="get" action="/spaces/search" style="min-width: 680px;">--%>
<%--                <div class="col">--%>
<%--                    <select class="form-select" name="type">--%>
<%--                        <option value="">-- Type --</option>--%>
<%--                        <option value="VAN_PHONG_CHIA_SE" <%= "VAN_PHONG_CHIA_SE".equals(filterType) ? "selected" : "" %>>Văn phòng chia sẻ</option>--%>
<%--                        <option value="VAN_PHONG_TRON_GOI" <%= "VAN_PHONG_TRON_GOI".equals(filterType) ? "selected" : "" %>>Văn phòng trọn gói</option>--%>
<%--                    </select>--%>
<%--                </div>--%>

<%--                <div class="col">--%>
<%--                    <input type="number" class="form-control" name="price" placeholder="Price"--%>
<%--                           value="<%= filterPrice %>"/>--%>
<%--                </div>--%>

<%--                <div class="col">--%>
<%--                    <select class="form-select" name="floor">--%>
<%--                        <option value="">-- Floor --</option>--%>
<%--                        <% for (int i = 1; i <= 15; i++) { %>--%>
<%--                        <option value="<%= i %>" <%= String.valueOf(i).equals(filterFloor) ? "selected" : "" %>><%= i %></option>--%>
<%--                        <% } %>--%>
<%--                    </select>--%>
<%--                </div>--%>

<%--                <div class="col-auto">--%>
<%--                    <button type="submit" class="btn btn-primary">Search</button>--%>
<%--                    <a href="/spaces" class="btn btn-outline-secondary">Reset</a>--%>
<%--                </div>--%>
<%--            </form>--%>
<%--        </div>--%>

<%--        <table class="table table-striped mt-4">--%>
<%--            <thead>--%>
<%--            <tr>--%>
<%--                <th>ID</th>--%>
<%--                <th>Code</th>--%>
<%--                <th>Status</th>--%>
<%--                <th>Area(m2)</th>--%>
<%--                <th>Floor</th>--%>
<%--                <th>Type</th>--%>
<%--                <th>Price(VND)</th>--%>
<%--                <th>Start</th>--%>
<%--                <th>End</th>--%>
<%--                <th>Actions</th>--%>
<%--            </tr>--%>
<%--            </thead>--%>
<%--            <tbody>--%>
<%--            <% if (spaces == null || spaces.isEmpty()) { %>--%>
<%--            <tr>--%>
<%--                <td colspan="10" class="text-center">No spaces found.</td>--%>
<%--            </tr>--%>
<%--            <% } else { %>--%>
<%--            <% for (Space s : spaces) { %>--%>
<%--            <tr>--%>
<%--                <td><%= s.getId() %></td>--%>
<%--                <td><%= s.getCode() %></td>--%>
<%--                <td><%= s.getStatus() %></td>--%>
<%--                <td><%= s.getArea() %></td>--%>
<%--                <td><%= s.getFloor() %></td>--%>
<%--                <td><%= s.getSpaceType() %></td>--%>
<%--                <td><%= s.getPrice() %></td>--%>
<%--                <td><%= s.getStartDate() %></td>--%>
<%--                <td><%= s.getEndDate() %></td>--%>
<%--                <td>--%>
<%--                    <a onclick="return confirm('Bạn có chắc chắn muốn xóa mặt bằng với mã số <%= s.getCode() %> không?')"--%>
<%--                       href="/spaces/delete?code=<%= s.getCode() %>"--%>
<%--                       class="btn btn-sm btn-danger">Delete</a>--%>
<%--                </td>--%>
<%--            </tr>--%>
<%--            <% } %>--%>
<%--            <% } %>--%>
<%--            </tbody>--%>
<%--        </table>--%>

<%--        <p class="text-muted">Sorted by area ASC (diện tích tăng dần).</p>--%>
<%--    </div>--%>
<%--</div>--%>
<%--<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"--%>
<%--        integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p"--%>
<%--        crossorigin="anonymous"></script>--%>
<%--<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js"--%>
<%--        integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF"--%>
<%--        crossorigin="anonymous"></script>--%>
<%--</body>--%>
<%--</html>--%>
<%@ page import="java.util.List" %>
<%@ page import="com.codegym.myapp.entities.Space" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    List<Space> spaces = (List<Space>) request.getAttribute("spaces");
    if (spaces == null) spaces = new java.util.ArrayList<>();

    // giữ lại giá trị search (nếu có) để show lại trên form
    String qType = request.getParameter("type");
    String qFloor = request.getParameter("floor");
    String qFrom = request.getParameter("from");
    String qTo = request.getParameter("to");

    if (qType == null) qType = "";
    if (qFloor == null) qFloor = "";
    if (qFrom == null) qFrom = "";
    if (qTo == null) qTo = "";
%>

<html>
<head>
    <title>Space List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
          crossorigin="anonymous">
</head>
<body>
<div class="container">
    <%@ include file="../layouts/header.jsp" %>

    <div class="col-12 mx-auto">
        <h2 class="text-center mt-4">Space List</h2>

        <div class="d-flex justify-content-between mt-4">
            <a class="btn btn-success" href="${pageContext.request.contextPath}/spaces/create">Add new</a>
        </div>

        <form class="row g-3 align-items-end mt-3 mb-3"
              method="get"
              action="${pageContext.request.contextPath}/spaces/search">

            <div class="col-md-3">
                <label class="form-label fw-bold">Type</label>
                <select class="form-select" name="type">
                    <option value="" <%= qType.isEmpty() ? "selected" : "" %>>-- All --</option>
                    <option value="VAN_PHONG_CHO_THUE" <%= "VAN_PHONG_CHO_THUE".equals(qType) ? "selected" : "" %>>Cho thuê</option>
                    <option value="VAN_PHONG_CHIA_SE" <%= "VAN_PHONG_CHIA_SE".equals(qType) ? "selected" : "" %>>Chia sẻ</option>
                    <option value="VAN_PHONG_TRON_GOI" <%= "VAN_PHONG_TRON_GOI".equals(qType) ? "selected" : "" %>>Trọn gói</option>
                    <option value="CAN_HO_CHO_THUE" <%= "CAN_HO_CHO_THUE".equals(qType) ? "selected" : "" %>>Căn hộ cho thuê</option>
                </select>
            </div>

            <div class="col-md-2">
                <label class="form-label fw-bold">Floor</label>
                <select class="form-select" name="floor">
                    <option value="" <%= qFloor.isEmpty() ? "selected" : "" %>>--</option>
                    <% for (int i = 1; i <= 15; i++) { %>
                    <option value="<%= i %>" <%= String.valueOf(i).equals(qFloor) ? "selected" : "" %>><%= i %></option>
                    <% } %>
                </select>
            </div>

            <div class="col-md-5">
                <label class="form-label fw-bold">Rental date</label>
                <div class="d-flex gap-2 align-items-center">
                    <span class="text-nowrap">From</span>
                    <input type="date" class="form-control" name="from" value="<%= qFrom %>">

                    <span class="text-nowrap">To</span>
                    <input type="date" class="form-control" name="to" value="<%= qTo %>">
                </div>
            </div>

            <div class="col-md-2">
                <button type="submit" class="btn btn-info text-white w-100">Search</button>
            </div>
        </form>

        <!-- ===== TABLE ===== -->
        <table class="table table-striped mt-2">
            <thead>
            <tr>
                <th>ID</th>
                <th>Code</th>
                <th>Status</th>
                <th>Area</th>
                <th>Floor</th>
                <th>Type</th>
                <th>Price</th>
                <th>Start</th>
                <th>End</th>
                <th>Actions</th>
            </tr>
            </thead>

            <tbody>
            <% if (spaces.isEmpty()) { %>
            <tr>
                <td colspan="10" class="text-center">No data</td>
            </tr>
            <% } else { %>
            <% for (Space s : spaces) { %>
            <tr>
                <td><%= s.getId() %></td>
                <td><%= s.getCode() %></td>
                <td><%= s.getStatus() %></td>
                <td><%= s.getArea() %></td>
                <td><%= s.getFloor() %></td>
                <td><%= s.getSpaceType() %></td>
                <td><%= s.getPrice() %></td>
                <td><%= s.getStartDate() %></td>
                <td><%= s.getEndDate() %></td>
                <td>
                    <a onclick="return confirm('Delete this space?')"
                       href="${pageContext.request.contextPath}/spaces/delete?code=<%= s.getCode() %>"
                       class="btn btn-sm btn-danger">
                        Delete
                    </a>
                </td>
            </tr>
            <% } %>
            <% } %>
            </tbody>
        </table>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"
        integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p"
        crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js"
        integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF"
        crossorigin="anonymous"></script>
</body>
</html>

