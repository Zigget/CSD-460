package com.moffatbay.dao;

import com.moffatbay.bean.FavoriteAttraction;
import com.moffatbay.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FavoriteDAO {

    public boolean addFavorite(
            int customerId,
            int attractionId) {

        String sql =
                """
                INSERT INTO favorite_attraction
                (
                    customer_id,
                    attraction_id
                )
                VALUES (?,?)
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(sql)
        ) {

            stmt.setInt(1, customerId);
            stmt.setInt(2, attractionId);

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }

    public boolean removeFavorite(
            int favoriteId) {

        String sql =
                """
                DELETE FROM favorite_attraction
                WHERE favorite_id=?
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(sql)
        ) {

            stmt.setInt(1, favoriteId);

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }

    public boolean isFavorite(
            int customerId,
            int attractionId) {

        String sql =
                """
                SELECT favorite_id
                FROM favorite_attraction
                WHERE customer_id=?
                AND attraction_id=?
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(sql)
        ) {

            stmt.setInt(1, customerId);
            stmt.setInt(2, attractionId);

            ResultSet rs =
                    stmt.executeQuery();

            return rs.next();

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }

    public List<FavoriteAttraction>
    getUserFavorites(
            int customerId) {

        List<FavoriteAttraction> favorites =
                new ArrayList<>();

        String sql =
                """
                SELECT
                    f.favorite_id,
                    f.customer_id,
                    a.attraction_id,
                    a.attraction_name,
                    a.image_url,
                    f.created_at
                FROM favorite_attraction f
                JOIN attraction a
                    ON f.attraction_id =
                       a.attraction_id
                WHERE f.customer_id=?
                ORDER BY f.created_at DESC
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(sql)
        ) {

            stmt.setInt(1, customerId);

            ResultSet rs =
                    stmt.executeQuery();

            while (rs.next()) {

                FavoriteAttraction favorite =
                        new FavoriteAttraction();

                favorite.setFavoriteId(
                        rs.getInt(
                                "favorite_id"));

                favorite.setCustomerId(
                        rs.getInt(
                                "customer_id"));

                favorite.setAttractionId(
                        rs.getInt(
                                "attraction_id"));

                favorite.setAttractionName(
                        rs.getString(
                                "attraction_name"));

                favorite.setImageUrl(
                        rs.getString(
                                "image_url"));

                favorite.setCreatedAt(
                        rs.getTimestamp(
                                "created_at"));

                favorites.add(favorite);
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return favorites;
    }
}