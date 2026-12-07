package com.moffatbay.dao;

import com.moffatbay.bean.Attraction;
import com.moffatbay.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AttractionDAO {

    private Attraction mapAttraction(ResultSet rs)
            throws SQLException {

        Attraction attraction =
                new Attraction();

        attraction.setAttractionId(
                rs.getInt("attraction_id"));

        attraction.setAttractionName(
                rs.getString("attraction_name"));

        attraction.setDescription(
                rs.getString("description"));

        attraction.setLocation(
                rs.getString("location"));

        attraction.setAttractionType(
                rs.getString("attraction_type"));

        attraction.setWebsiteUrl(
                rs.getString("website_url"));

        attraction.setImageUrl(
                rs.getString("image_url"));

        attraction.setDistanceFromLodge(
                rs.getDouble("distance_from_lodge"));

        attraction.setCategory(
                rs.getString("category"));

        attraction.setDuration(
                rs.getString("duration"));

        attraction.setOperatingHours(
                rs.getString(
                        "operating_hours"));

        attraction.setAdmissionPrice(
                rs.getDouble(
                        "admission_price"));

        attraction.setFeatured(
                rs.getBoolean("featured"));

        return attraction;
    }

    public List<Attraction>
    getAllAttractions() {

        List<Attraction> attractions =
                new ArrayList<>();

        String sql =
                """
                SELECT *
                FROM attraction
                ORDER BY featured DESC,
                         attraction_name
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(
                                sql);

                ResultSet rs =
                        stmt.executeQuery()
        ) {

            while (rs.next()) {

                attractions.add(
                        mapAttraction(rs));
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return attractions;
    }

    public Attraction
    getAttractionById(int id) {

        String sql =
                """
                SELECT *
                FROM attraction
                WHERE attraction_id=?
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(
                                sql)
        ) {

            stmt.setInt(1, id);

            ResultSet rs =
                    stmt.executeQuery();

            if (rs.next()) {

                return mapAttraction(rs);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return null;
    }

    public List<Attraction>
    getFeaturedAttractions() {

        List<Attraction> attractions =
                new ArrayList<>();

        String sql =
                """
                SELECT *
                FROM attraction
                WHERE featured=TRUE
                ORDER BY attraction_name
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(
                                sql);

                ResultSet rs =
                        stmt.executeQuery()
        ) {

            while (rs.next()) {

                attractions.add(
                        mapAttraction(rs));
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return attractions;
    }

    public List<Attraction>
    getAttractionsByCategory(
            String category) {

        List<Attraction> attractions =
                new ArrayList<>();

        String sql =
                """
                SELECT *
                FROM attraction
                WHERE category=?
                ORDER BY attraction_name
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(
                                sql)
        ) {

            stmt.setString(
                    1,
                    category);

            ResultSet rs =
                    stmt.executeQuery();

            while (rs.next()) {

                attractions.add(
                        mapAttraction(rs));
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return attractions;
    }

    public List<Attraction>
    searchAttractions(
            String keyword) {

        List<Attraction> attractions =
                new ArrayList<>();

        String sql =
                """
                SELECT *
                FROM attraction
                WHERE attraction_name LIKE ?
                OR description LIKE ?
                OR category LIKE ?
                ORDER BY attraction_name
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(
                                sql)
        ) {

            String search =
                    "%" + keyword + "%";

            stmt.setString(1, search);
            stmt.setString(2, search);
            stmt.setString(3, search);

            ResultSet rs =
                    stmt.executeQuery();

            while (rs.next()) {

                attractions.add(
                        mapAttraction(rs));
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return attractions;
    }

    public boolean insertAttraction(
            Attraction attraction) {

        String sql =
                """
                INSERT INTO attraction(
                attraction_name,
                description,
                location,
                attraction_type,
                website_url,
                image_url,
                distance_from_lodge,
                category,
                duration,
                operating_hours,
                admission_price,
                featured)

                VALUES(?,?,?,?,?,?,?,?,?,?,?,?)
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(
                                sql)
        ) {

            stmt.setString(
                    1,
                    attraction.getAttractionName());

            stmt.setString(
                    2,
                    attraction.getDescription());

            stmt.setString(
                    3,
                    attraction.getLocation());

            stmt.setString(
                    4,
                    attraction.getAttractionType());

            stmt.setString(
                    5,
                    attraction.getWebsiteUrl());

            stmt.setString(
                    6,
                    attraction.getImageUrl());

            stmt.setDouble(
                    7,
                    attraction.getDistanceFromLodge());

            stmt.setString(
                    8,
                    attraction.getCategory());

            stmt.setString(
                    9,
                    attraction.getDuration());

            stmt.setString(
                    10,
                    attraction.getOperatingHours());

            stmt.setDouble(
                    11,
                    attraction.getAdmissionPrice());

            stmt.setBoolean(
                    12,
                    attraction.isFeatured());

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }

    public boolean updateAttraction(
            Attraction attraction) {

        String sql =
                """
                UPDATE attraction
                SET attraction_name=?,
                    description=?,
                    location=?,
                    attraction_type=?,
                    website_url=?,
                    image_url=?,
                    distance_from_lodge=?,
                    category=?,
                    duration=?,
                    operating_hours=?,
                    admission_price=?,
                    featured=?
                WHERE attraction_id=?
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(
                                sql)
        ) {

            stmt.setString(
                    1,
                    attraction.getAttractionName());

            stmt.setString(
                    2,
                    attraction.getDescription());

            stmt.setString(
                    3,
                    attraction.getLocation());

            stmt.setString(
                    4,
                    attraction.getAttractionType());

            stmt.setString(
                    5,
                    attraction.getWebsiteUrl());

            stmt.setString(
                    6,
                    attraction.getImageUrl());

            stmt.setDouble(
                    7,
                    attraction.getDistanceFromLodge());

            stmt.setString(
                    8,
                    attraction.getCategory());

            stmt.setString(
                    9,
                    attraction.getDuration());

            stmt.setString(
                    10,
                    attraction.getOperatingHours());

            stmt.setDouble(
                    11,
                    attraction.getAdmissionPrice());

            stmt.setBoolean(
                    12,
                    attraction.isFeatured());

            stmt.setInt(
                    13,
                    attraction.getAttractionId());

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }

    public boolean deleteAttraction(
            int attractionId) {

        String sql =
                """
                DELETE FROM attraction
                WHERE attraction_id=?
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(
                                sql)
        ) {

            stmt.setInt(
                    1,
                    attractionId);

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }
}