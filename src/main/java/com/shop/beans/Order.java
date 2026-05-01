package com.shop.beans;

import java.sql.Timestamp;

public class Order {
    private int       id;
    private int       userId;
    private String    status;
    private double    total;
    private String    address;
    private Timestamp createdAt;

    public Order() {}

    public int       getId()          { return id; }
    public void      setId(int id)    { this.id = id; }

    public int       getUserId()               { return userId; }
    public void      setUserId(int userId)     { this.userId = userId; }

    public String    getStatus()               { return status; }
    public void      setStatus(String status)  { this.status = status; }

    public double    getTotal()                { return total; }
    public void      setTotal(double total)    { this.total = total; }

    public String    getAddress()                { return address; }
    public void      setAddress(String address)  { this.address = address; }

    public Timestamp getCreatedAt()                    { return createdAt; }
    public void      setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public String getStatusLabel() {
        if (status == null) return "—";
        switch (status) {
            case "PENDING":    return "Ожидает обработки";
            case "PROCESSING": return "Обрабатывается";
            case "SHIPPED":    return "Отправлен";
            case "DELIVERED":  return "Доставлен";
            case "CANCELLED":  return "Отменён";
            default:           return status;
        }
    }
}
