package com.moffatbay.bean;

import java.io.Serializable;

public class Attraction implements Serializable {

    private static final long serialVersionUID = 1L;

    private int attractionId;
    private String attractionName;
    private String description;
    private String location;
    private String attractionType;
    private String websiteUrl;
    private String imageUrl;
    private double distanceFromLodge;

    private String category;
    private String duration;
    private String operatingHours;
    private double admissionPrice;
    private boolean featured;

    public Attraction() {
    }

    public int getAttractionId() {
        return attractionId;
    }

    public void setAttractionId(int attractionId) {
        this.attractionId = attractionId;
    }

    public String getAttractionName() {
        return attractionName;
    }

    public void setAttractionName(String attractionName) {
        this.attractionName = attractionName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getAttractionType() {
        return attractionType;
    }

    public void setAttractionType(String attractionType) {
        this.attractionType = attractionType;
    }

    public String getWebsiteUrl() {
        return websiteUrl;
    }

    public void setWebsiteUrl(String websiteUrl) {
        this.websiteUrl = websiteUrl;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public double getDistanceFromLodge() {
        return distanceFromLodge;
    }

    public void setDistanceFromLodge(double distanceFromLodge) {
        this.distanceFromLodge = distanceFromLodge;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public String getDuration() {
        return duration;
    }

    public void setDuration(String duration) {
        this.duration = duration;
    }

    public String getOperatingHours() {
        return operatingHours;
    }

    public void setOperatingHours(String operatingHours) {
        this.operatingHours = operatingHours;
    }

    public double getAdmissionPrice() {
        return admissionPrice;
    }

    public void setAdmissionPrice(double admissionPrice) {
        this.admissionPrice = admissionPrice;
    }

    public boolean isFeatured() {
        return featured;
    }

    public void setFeatured(boolean featured) {
        this.featured = featured;
    }

    @Override
    public String toString() {
        return "Attraction{"
                + "attractionId=" + attractionId
                + ", attractionName='" + attractionName + '\''
                + ", category='" + category + '\''
                + ", admissionPrice=" + admissionPrice
                + ", featured=" + featured
                + '}';
    }
}