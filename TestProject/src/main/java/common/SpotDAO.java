package common;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SpotDAO {

    public List<SpotDTO> searchSpots(String category, String sort, String hasWifi, String hasSocket, 
                                     String foodAllowed, String hasTable, String needsPermission) {
        List<SpotDTO> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM chilnavi WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (category != null && !category.isEmpty()) {
            sql.append(" AND category = ?");
            params.add(category);
        }

        if ("1".equals(hasWifi)) { sql.append(" AND has_wifi = 1"); }
        if ("1".equals(hasSocket)) { sql.append(" AND has_socket = 1"); }
        if ("1".equals(foodAllowed)) { sql.append(" AND food_allowed = 1"); }
        if ("1".equals(hasTable)) { sql.append(" AND has_table = 1"); }
        if ("1".equals(needsPermission)) { sql.append(" AND needs_permission = 0"); }

        if (sort != null) {
            switch (sort) {
                case "capacity_desc":
                    sql.append(" ORDER BY CAST(NULLIF(capacity, '') AS UNSIGNED) DESC");
                    break;
                case "crowd_asc":
                    sql.append(" ORDER BY crowd_level ASC");
                    break;
                default:
                    sql.append(" ORDER BY id ASC");
                    break;
            }
        }

        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql.toString())) {

            for (int i = 0; i < params.size(); i++) {
                pstmt.setObject(i + 1, params.get(i));
            }

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToDTO(rs));
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return list;
    }

    public SpotDTO getSpotById(int id) {
        String sql = "SELECT * FROM chilnavi WHERE id = ?";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToDTO(rs);
                }
            }
        } catch (SQLException | ClassNotFoundException e) {
            e.printStackTrace();
        }
        return null;
    }

    private SpotDTO mapResultSetToDTO(ResultSet rs) throws SQLException {
        SpotDTO spot = new SpotDTO();
        spot.setId(rs.getInt("id"));
        spot.setName(rs.getString("name"));
        spot.setCategory(rs.getString("category"));
        spot.setIsOutdoor(rs.getInt("is_outdoor"));
        spot.setOpeningHours(rs.getString("opening_hours"));
        spot.setHasTable(rs.getInt("has_table"));
        spot.setFoodAllowed(rs.getInt("food_allowed"));
        spot.setCrowdLevel(rs.getInt("crowd_level"));
        spot.setVendingMachineDist(rs.getInt("vending_machine_dist"));
        spot.setHasWifi(rs.getInt("has_wifi"));
        spot.setNeedsPermission(rs.getInt("needs_permission"));
        spot.setHasSocket(rs.getInt("has_socket"));
        spot.setCapacity(rs.getString("capacity"));
        spot.setNotes(rs.getString("notes"));
        return spot;
    }

    public void updateCrowdLevel(int id, int change) {
        String sql = "UPDATE chilnavi SET crowd_level = GREATEST(0, crowd_level + ?) WHERE id = ?";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, change);
            pstmt.setInt(2, id);
            pstmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void resetCrowdLevel(int id) {
        String sql = "UPDATE chilnavi SET crowd_level = 0 WHERE id = ?";
        try (Connection conn = DBManager.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            pstmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}