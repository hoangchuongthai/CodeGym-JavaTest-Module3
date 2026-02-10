package com.codegym.myapp.models;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.codegym.myapp.entities.Space;
import com.codegym.myapp.models.BaseModel;

public class SpaceModel extends BaseModel {

    public List<Space> getAll() throws SQLException {
        String sql = "SELECT * FROM spaces ORDER BY id ASC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        List<Space> list = new ArrayList<>();
        while (rs.next()) {
            list.add(mapRow(rs));
        }
        return list;
    }

    public boolean existsByCode(String code) throws SQLException {
        String sql = "SELECT 1 FROM spaces WHERE code = ? LIMIT 1";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, code);
        ResultSet rs = ps.executeQuery();
        return rs.next();
    }

    public void create(Space space) throws SQLException {
        String sql = "INSERT INTO spaces(code, area, status, floor, space_type, price, start_date, end_date, description) " +
                "VALUES(?, ?, ?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, space.getCode());
        ps.setDouble(2, space.getArea());
        ps.setString(3, space.getStatus());
        ps.setInt(4, space.getFloor());
        ps.setString(5, space.getSpaceType());
        ps.setLong(6, space.getPrice());
        ps.setDate(7, space.getStartDate());
        ps.setDate(8, space.getEndDate());
        ps.setString(9, space.getDescription());
        ps.executeUpdate();
    }

    public void deleteByCode(String code) throws SQLException {
        String sql = "DELETE FROM spaces WHERE code = ?";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, code);
        ps.executeUpdate();
    }

    /**
     * Search by (space_type, price, floor) - any combination.
     * If a field is null/empty, it will be ignored.
     */
    public List<Space> search(String spaceType, Long price, Integer floor) throws SQLException {
        StringBuilder sql = new StringBuilder("SELECT * FROM spaces WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (spaceType != null && !spaceType.isBlank()) {
            sql.append(" AND space_type = ?");
            params.add(spaceType);
        }
        if (price != null) {
            sql.append(" AND price = ?");
            params.add(price);
        }
        if (floor != null) {
            sql.append(" AND floor = ?");
            params.add(floor);
        }

        sql.append(" ORDER BY area ASC");

        PreparedStatement ps = conn.prepareStatement(sql.toString());
        for (int i = 0; i < params.size(); i++) {
            ps.setObject(i + 1, params.get(i));
        }

        ResultSet rs = ps.executeQuery();
        List<Space> list = new ArrayList<>();
        while (rs.next()) {
            list.add(mapRow(rs));
        }
        return list;
    }

    private Space mapRow(ResultSet rs) throws SQLException {
        Space s = new Space();
        s.setId(rs.getInt("id"));
        s.setCode(rs.getString("code"));
        s.setArea(rs.getDouble("area"));
        s.setStatus(rs.getString("status"));
        s.setFloor(rs.getInt("floor"));
        s.setSpaceType(rs.getString("space_type"));
        s.setPrice(rs.getLong("price"));
        s.setStartDate(rs.getDate("start_date"));
        s.setEndDate(rs.getDate("end_date"));
        s.setDescription(rs.getString("description"));
        return s;
    }
}
