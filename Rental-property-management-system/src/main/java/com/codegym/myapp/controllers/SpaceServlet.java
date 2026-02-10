package com.codegym.myapp.controllers;

import com.codegym.myapp.services.SpaceService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;

@WebServlet(name = "spaceServlet", urlPatterns = {"/spaces", "/spaces/*"})
public class SpaceServlet extends HttpServlet {

    private final SpaceService spaceService = new SpaceService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();

        try {
            if (path == null || "/".equals(path)) {
                spaceService.renderList(request, response);
                return;
            }

            switch (path) {
                case "/create":
                    spaceService.renderCreate(request, response);
                    return;

                case "/search":
                    spaceService.renderSearch(request, response);
                    return;

                case "/delete":
                    String code = request.getParameter("code");
                    if (code != null && !code.isBlank()) {
                        spaceService.deleteByCode(code.trim());
                    }
                    response.sendRedirect("/spaces");
                    return;

                default:
                    response.setStatus(404);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();

        try {
            if ("/create".equals(path)) {
                Map<String, String> errors = spaceService.create(request);

                if (errors.isEmpty()) {
                    response.sendRedirect("/spaces");
                    return;
                }

                // Keep old values
                request.setAttribute("errors", errors);
                request.setAttribute("old_code", request.getParameter("code"));
                request.setAttribute("old_area", request.getParameter("area"));
                request.setAttribute("old_status", request.getParameter("status"));
                request.setAttribute("old_floor", request.getParameter("floor"));
                request.setAttribute("old_type", request.getParameter("type"));
                request.setAttribute("old_price", request.getParameter("price"));
                request.setAttribute("old_start", request.getParameter("start_date"));
                request.setAttribute("old_end", request.getParameter("end_date"));
                request.setAttribute("old_desc", request.getParameter("description"));

                spaceService.renderCreate(request, response);
                return;
            }

            response.setStatus(404);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
