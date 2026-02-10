<%@ page import="java.util.Map" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    Map<String, String> errors = (Map<String, String>) request.getAttribute("errors");
    if (errors == null) errors = new java.util.HashMap<>();

    String old_code = (String) request.getAttribute("old_code");
    String old_area = (String) request.getAttribute("old_area");
    String old_status = (String) request.getAttribute("old_status");
    String old_floor = (String) request.getAttribute("old_floor");
    String old_type = (String) request.getAttribute("old_type");
    String old_price = (String) request.getAttribute("old_price");
    String old_start = (String) request.getAttribute("old_start");
    String old_end = (String) request.getAttribute("old_end");
    String old_desc = (String) request.getAttribute("old_desc");

    if (old_code == null) old_code = "";
    if (old_area == null) old_area = "";
    if (old_status == null) old_status = "TRONG";
    if (old_floor == null) old_floor = "1";
    if (old_type == null) old_type = "VAN_PHONG_CHIA_SE";
    if (old_price == null) old_price = "";
    if (old_start == null) old_start = "";
    if (old_end == null) old_end = "";
    if (old_desc == null) old_desc = "";
%>

<html>
<head>
    <title>Create Space</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">

    <style>
        .form-like {
            max-width: 900px;
            margin: 0 auto;
        }
        .lbl {
            min-width: 170px;
            font-weight: 600;
        }
        .req:after {
            content: " (*)";
            color: #d00;
            font-weight: 700;
        }
        .err {
            color: #d00;
            font-size: 0.9rem;
            margin-top: 4px;
        }
        .field-row {
            align-items: center;
            margin-bottom: 14px;
        }
        .vnd-suffix {
            min-width: 45px;
            text-align: left;
            padding-left: 10px;
            font-weight: 600;
        }
        .btn-bar {
            display: flex;
            justify-content: center;
            gap: 18px;
            margin-top: 18px;
        }
        /* make like the mock */
        input.form-control, select.form-select, textarea.form-control {
            border: 1px solid #000;
            border-radius: 2px;
        }
    </style>
</head>

<body>
<div class="container">
    <%@ include file="../layouts/header.jsp"%>

    <div class="form-like">
        <h2 class="text-center mt-4 mb-4">Create New Space</h2>

        <form method="post" action="/spaces/create" onsubmit="return validateDates();">
            <!-- Code -->
            <div class="row field-row">
                <div class="col-12 col-md-3 lbl req">Mã mặt bằng</div>
                <div class="col-12 col-md-9">
                    <input class="form-control"
                           name="code"
                           value="<%= old_code %>"
                           placeholder="MB01-01-01"
                           pattern="MB\\d{2}-\\d{2}-\\d{2}"
                           title="Format: MBXX-XX-XX (vd: MB01-01-01)"
                           required>
                    <div class="err"><%= errors.getOrDefault("code", "") %></div>
                </div>
            </div>

            <!-- Area -->
            <div class="row field-row">
                <div class="col-12 col-md-3 lbl req">Diện tích</div>
                <div class="col-12 col-md-9">
                    <input class="form-control" type="number" name="area" min="21" step="0.1"
                           value="<%= old_area %>" placeholder="> 20 (m2)" required>
                    <div class="err"><%= errors.getOrDefault("area", "") %></div>
                </div>
            </div>

            <!-- Status -->
            <div class="row field-row">
                <div class="col-12 col-md-3 lbl req">Trạng thái</div>
                <div class="col-12 col-md-9">
                    <select class="form-select" name="status" required>
                        <option value="TRONG" <%= "TRONG".equals(old_status) ? "selected" : "" %>>Trống</option>
                        <option value="HA_TANG" <%= "HA_TANG".equals(old_status) ? "selected" : "" %>>Hạ tầng</option>
                        <option value="DAY_DU" <%= "DAY_DU".equals(old_status) ? "selected" : "" %>>Đầy đủ</option>
                    </select>
                    <div class="err"><%= errors.getOrDefault("status", "") %></div>
                </div>
            </div>

            <!-- Floor -->
            <div class="row field-row">
                <div class="col-12 col-md-3 lbl req">Tầng</div>
                <div class="col-12 col-md-9">
                    <select class="form-select" name="floor" required style="max-width: 120px;">
                        <% for (int i = 1; i <= 15; i++) { %>
                        <option value="<%= i %>" <%= String.valueOf(i).equals(old_floor) ? "selected" : "" %>><%= i %></option>
                        <% } %>
                    </select>
                    <div class="err"><%= errors.getOrDefault("floor", "") %></div>
                </div>
            </div>

            <!-- Type -->
            <div class="row field-row">
                <div class="col-12 col-md-3 lbl req">Loại văn phòng</div>
                <div class="col-12 col-md-9">
                    <select class="form-select" name="type" required>
                        <option value="VAN_PHONG_CHO_THUE" <%= "VAN_PHONG_CHO_THUE".equals(old_type) ? "selected" : "" %>>Cho thuê</option>
                        <option value="VAN_PHONG_CHIA_SE" <%= "VAN_PHONG_CHIA_SE".equals(old_type) ? "selected" : "" %>>Văn phòng chia sẻ</option>
                        <option value="VAN_PHONG_TRON_GOI" <%= "VAN_PHONG_TRON_GOI".equals(old_type) ? "selected" : "" %>>Văn phòng trọn gói</option>
                        <option value="CAN_HO_CHO_THUE" <%= "CAN_HO_CHO_THUE".equals(old_type) ? "selected" : "" %>>Căn hộ cho thuê</option>
                    </select>
                    <div class="err"><%= errors.getOrDefault("type", "") %></div>
                </div>
            </div>

            <!-- Description -->
            <div class="row field-row">
                <div class="col-12 col-md-3 lbl">Mô tả chi tiết</div>
                <div class="col-12 col-md-9">
                    <textarea class="form-control" name="description" rows="3"><%= old_desc %></textarea>
                </div>
            </div>

            <!-- Price -->
            <div class="row field-row">
                <div class="col-12 col-md-3 lbl req">Giá cho thuê</div>
                <div class="col-12 col-md-9 d-flex align-items-center">
                    <input class="form-control" style="max-width: 260px;"
                           type="number" name="price" min="1000001"
                           value="<%= old_price %>" required>
                    <div class="vnd-suffix">VND</div>
                </div>
                <div class="offset-md-3 col-md-9">
                    <div class="err"><%= errors.getOrDefault("price", "") %></div>
                </div>
            </div>

            <!-- Dates (Start / End in one row like mock) -->
            <div class="row field-row">
                <div class="col-12 col-md-3 lbl req">Ngày bắt đầu</div>
                <div class="col-12 col-md-4">
                    <div class="input-group">
                        <input class="form-control" name="start_date" id="start_date"
                               value="<%= old_start %>" placeholder="dd/MM/yyyy" required>
                        <span class="input-group-text">📅</span>
                    </div>
                    <div class="err"><%= errors.getOrDefault("start_date", "") %></div>
                </div>

                <div class="col-12 col-md-2 lbl req" style="min-width: auto;">Ngày kết thúc</div>
                <div class="col-12 col-md-3">
                    <div class="input-group">
                        <input class="form-control" name="end_date" id="end_date"
                               value="<%= old_end %>" placeholder="dd/MM/yyyy" required>
                        <span class="input-group-text">📅</span>
                    </div>
                    <div class="err"><%= errors.getOrDefault("end_date", "") %></div>
                </div>
            </div>

            <!-- Buttons -->
            <div class="btn-bar">
                <button class="btn btn-outline-primary px-4" type="submit">Lưu</button>
                <a class="btn btn-outline-secondary px-4" href="/spaces">Hủy</a>
            </div>
        </form>
    </div>
</div>

<script>
    function isValidDDMMYYYY(s) {
        const re = /^(\d{2})\/(\d{2})\/(\d{4})$/;
        const m = s.match(re);
        if (!m) return false;
        const dd = parseInt(m[1], 10);
        const mm = parseInt(m[2], 10);
        const yyyy = parseInt(m[3], 10);
        const d = new Date(yyyy, mm - 1, dd);
        return d.getFullYear() === yyyy && d.getMonth() === (mm - 1) && d.getDate() === dd;
    }

    function addMonths(date, months) {
        const d = new Date(date.getTime());
        const day = d.getDate();
        d.setMonth(d.getMonth() + months);
        if (d.getDate() < day) d.setDate(0);
        return d;
    }

    function parseDDMMYYYY(s) {
        const parts = s.split('/');
        return new Date(parseInt(parts[2], 10), parseInt(parts[1], 10) - 1, parseInt(parts[0], 10));
    }

    function validateDates() {
        const start = document.getElementById('start_date').value.trim();
        const end = document.getElementById('end_date').value.trim();

        if (!isValidDDMMYYYY(start) || !isValidDDMMYYYY(end)) {
            alert("Ngày phải đúng định dạng dd/MM/yyyy");
            return false;
        }

        // theo đề: >= 6 months
        const s = parseDDMMYYYY(start);
        const e = parseDDMMYYYY(end);
        const minEnd = addMonths(s, 6);

        if (e < minEnd) {
            alert("Ngày kết thúc phải sau ngày bắt đầu ít nhất 6 tháng");
            return false;
        }
        return true;
    }
</script>

<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"
        integrity="sha384-IQsoLXl5PILFhosVNubq5LC7Qb9DXgDA9i+tQ8Zj3iwWAwPtgFTxbJ8NT4GN1R8p"
        crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.min.js"
        integrity="sha384-cVKIPhGWiC2Al4u+LWgxfKTRIcfu0JTxR+EQDz/bgldoEyl4H0zUF0QKbrJ0EcQF"
        crossorigin="anonymous"></script>
</body>
</html>
