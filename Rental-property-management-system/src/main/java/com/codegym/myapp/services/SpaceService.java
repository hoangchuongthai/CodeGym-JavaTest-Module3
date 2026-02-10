package com.codegym.myapp.services;

import com.codegym.myapp.entities.Space;
import com.codegym.myapp.models.SpaceModel;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.sql.Date;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.ResolverStyle;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class SpaceService {

    private final SpaceModel spaceModel = new SpaceModel();

    private static final DateTimeFormatter DDMMYYYY =
            DateTimeFormatter.ofPattern("dd/MM/uuuu").withResolverStyle(ResolverStyle.STRICT);

    public void renderList(HttpServletRequest request, HttpServletResponse response) {
        try {
            List<Space> spaces = spaceModel.getAll();
            request.setAttribute("spaces", spaces);
            RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/views/spaces/list.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public void renderSearch(HttpServletRequest request, HttpServletResponse response) {
        try {
            String type = request.getParameter("type");
            String priceStr = request.getParameter("price");
            String floorStr = request.getParameter("floor");

            Long price = null;
            if (priceStr != null && !priceStr.isBlank()) {
                price = Long.parseLong(priceStr);
            }

            Integer floor = null;
            if (floorStr != null && !floorStr.isBlank()) {
                floor = Integer.parseInt(floorStr);
            }

            List<Space> spaces = spaceModel.search(type, price, floor);
            request.setAttribute("spaces", spaces);

            // keep filter values on UI
            request.setAttribute("filterType", type == null ? "" : type);
            request.setAttribute("filterPrice", priceStr == null ? "" : priceStr);
            request.setAttribute("filterFloor", floorStr == null ? "" : floorStr);

            RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/views/spaces/list.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public void renderCreate(HttpServletRequest request, HttpServletResponse response) {
        try {
            RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/views/spaces/create.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public Map<String, String> create(HttpServletRequest request) throws SQLException {
        Map<String, String> errors = new HashMap<>();

        String code = trim(request.getParameter("code"));
        String status = trim(request.getParameter("status"));
        String floorStr = trim(request.getParameter("floor"));
        String type = trim(request.getParameter("type"));
        String areaStr = trim(request.getParameter("area"));
        String priceStr = trim(request.getParameter("price"));
        String startStr = trim(request.getParameter("start_date"));
        String endStr = trim(request.getParameter("end_date"));
        String description = trim(request.getParameter("description"));

        // required basic
        if (code.isEmpty()) errors.put("code", "Code is required");
        if (areaStr.isEmpty()) errors.put("area", "Area is required");
        if (floorStr.isEmpty()) errors.put("floor", "Floor is required");
        if (status.isEmpty()) errors.put("status", "Status is required");
        if (type.isEmpty()) errors.put("type", "Type is required");
        if (priceStr.isEmpty()) errors.put("price", "Price is required");
        if (startStr.isEmpty()) errors.put("start_date", "Start date is required");
        if (endStr.isEmpty()) errors.put("end_date", "End date is required");

        // server validate: duplicate code
        if (!code.isEmpty() && spaceModel.existsByCode(code)) {
            errors.put("code", "Mã mặt bằng vừa thêm đã tồn tại");
        }

        // parse numeric
        double area = 0;
        int floor = 0;
        long price = 0;

        try {
            if (!areaStr.isEmpty()) area = Double.parseDouble(areaStr);
        } catch (Exception e) {
            errors.put("area", "Area must be a number");
        }

        try {
            if (!floorStr.isEmpty()) floor = Integer.parseInt(floorStr);
        } catch (Exception e) {
            errors.put("floor", "Floor must be a number");
        }

        try {
            if (!priceStr.isEmpty()) price = Long.parseLong(priceStr);
        } catch (Exception e) {
            errors.put("price", "Price must be a number");
        }

        // validate business
        if (areaStr.length() > 0 && area <= 20) errors.put("area", "Diện tích phải > 20");
        if (priceStr.length() > 0 && price <= 1_000_000) errors.put("price", "Giá phải > 1.000.000");
        if (floorStr.length() > 0 && (floor < 1 || floor > 15)) errors.put("floor", "Tầng phải từ 1 đến 15");

        // parse dates dd/MM/yyyy -> sql Date
        Date startDate = null;
        Date endDate = null;

        try {
            if (!startStr.isEmpty()) {
                LocalDate ld = LocalDate.parse(startStr, DDMMYYYY);
                startDate = Date.valueOf(ld);
            }
        } catch (Exception e) {
            errors.put("start_date", "Ngày bắt đầu sai định dạng dd/MM/yyyy");
        }

        try {
            if (!endStr.isEmpty()) {
                LocalDate ld = LocalDate.parse(endStr, DDMMYYYY);
                endDate = Date.valueOf(ld);
            }
        } catch (Exception e) {
            errors.put("end_date", "Ngày kết thúc sai định dạng dd/MM/yyyy");
        }

        // server validate: end-start >= 6 months
        if (startDate != null && endDate != null) {
            LocalDate s = startDate.toLocalDate();
            LocalDate e = endDate.toLocalDate();
            if (e.isBefore(s.plusMonths(6))) {
                errors.put("end_date", "Ngày kết thúc phải sau ngày bắt đầu ít nhất 6 tháng");
            }
        }

        if (!errors.isEmpty()) return errors;

        Space space = new Space();
        space.setCode(code);
        space.setArea(area);
        space.setStatus(status);
        space.setFloor(floor);
        space.setSpaceType(type);
        space.setPrice(price);
        space.setStartDate(startDate);
        space.setEndDate(endDate);
        space.setDescription(description);

        spaceModel.create(space);
        return errors; // empty = success
    }

    public void deleteByCode(String code) throws SQLException {
        spaceModel.deleteByCode(code);
    }

    private String trim(String s) {
        return s == null ? "" : s.trim();
    }
}
