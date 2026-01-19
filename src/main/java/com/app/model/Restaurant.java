package com.app.model;

public class Restaurant {

    private int restaurantId;
    private String name;
    private int deliveryTime;
    private String address;
    private double rating;
    private boolean active;
    private String imagePath;
    private String cuisineType;

    // GETTERS & SETTERS

    public int getRestaurantId() {
        return restaurantId;
    }

    public void setRestaurantId(int restaurantId) {
        this.restaurantId = restaurantId;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public int getDeliveryTime() {
        return deliveryTime;
    }

    public void setDeliveryTime(int deliveryTime) {
        this.deliveryTime = deliveryTime;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public double getRating() {
        return rating;
    }

    public void setRating(double rating) {
        this.rating = rating;
    }

    // 🔥 THIS WAS MISSING (MAIN FIX)
    public boolean isActive() {
        return active;
    }

    public void setActive(boolean active) {
        this.active = active;
    }

    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public String getCuisineType() {
        return cuisineType;
    }

    public void setCuisineType(String cuisineType) {
        this.cuisineType = cuisineType;
    }

	@Override
	public String toString() {
		return "Restaurant [restaurantId=" + restaurantId + ", name=" + name + ", deliveryTime=" + deliveryTime
				+ ", address=" + address + ", rating=" + rating + ", active=" + active + ", imagePath=" + imagePath
				+ ", cuisineType=" + cuisineType + "]";
	}
}