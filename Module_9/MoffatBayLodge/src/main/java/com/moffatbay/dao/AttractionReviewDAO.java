package com.moffatbay.dao;

import com.moffatbay.bean.AttractionReview;
import com.moffatbay.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AttractionReviewDAO {

    public boolean addReview(
            AttractionReview review) {

        String sql =
                """
                INSERT INTO attraction_review
                (
                    attraction_id,
                    customer_id,
                    rating,
                    review_text
                )
                VALUES (?,?,?,?)
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(sql)
        ) {

            stmt.setInt(
                    1,
                    review.getAttractionId());

            stmt.setInt(
                    2,
                    review.getCustomerId());

            stmt.setInt(
                    3,
                    review.getRating());

            stmt.setString(
                    4,
                    review.getReviewText());

            return stmt.executeUpdate() > 0;

        } catch(Exception e) {

            e.printStackTrace();
        }

        return false;
    }

    public List<AttractionReview>
    getReviewsByAttraction(
            int attractionId) {

        List<AttractionReview> reviews =
                new ArrayList<>();

        String sql =
                """
                SELECT
                    ar.*,
                    CONCAT(
                        u.first_name,
                        ' ',
                        u.last_name
                    ) customer_name

                FROM attraction_review ar

                JOIN users u
                    ON ar.customer_id =
                       u.customer_id

                WHERE attraction_id=?

                ORDER BY review_date DESC
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(sql)
        ) {

            stmt.setInt(
                    1,
                    attractionId);

            ResultSet rs =
                    stmt.executeQuery();

            while(rs.next()) {

                AttractionReview review =
                        new AttractionReview();

                review.setReviewId(
                        rs.getInt(
                                "review_id"));

                review.setAttractionId(
                        rs.getInt(
                                "attraction_id"));

                review.setCustomerId(
                        rs.getInt(
                                "customer_id"));

                review.setCustomerName(
                        rs.getString(
                                "customer_name"));

                review.setRating(
                        rs.getInt(
                                "rating"));

                review.setReviewText(
                        rs.getString(
                                "review_text"));

                review.setReviewDate(
                        rs.getTimestamp(
                                "review_date"));

                reviews.add(review);
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return reviews;
    }

    public boolean deleteReview(
            int reviewId) {

        String sql =
                """
                DELETE FROM attraction_review
                WHERE review_id=?
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(sql)
        ) {

            stmt.setInt(
                    1,
                    reviewId);

            return stmt.executeUpdate() > 0;

        } catch(Exception e) {

            e.printStackTrace();
        }

        return false;
    }

    public double getAverageRating(
            int attractionId) {

        String sql =
                """
                SELECT AVG(rating)
                average_rating
                FROM attraction_review
                WHERE attraction_id=?
                """;

        try (
                Connection conn =
                        DBConnection.getConnection();

                PreparedStatement stmt =
                        conn.prepareStatement(sql)
        ) {

            stmt.setInt(
                    1,
                    attractionId);

            ResultSet rs =
                    stmt.executeQuery();

            if(rs.next()) {

                return rs.getDouble(
                        "average_rating");
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return 0.0;
    }
}