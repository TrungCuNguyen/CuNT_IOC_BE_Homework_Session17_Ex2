package presentation;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import entity.Customer;
import utils.ConnectDB;

public class CustomerQueryDemo {
    public static void main(String[] args) {
        Connection conn = ConnectDB.openConnection();

        ArrayList<Customer> customers = new ArrayList<>();
        try (Statement statement = conn.createStatement();
             ResultSet resultSet = statement.executeQuery(
                     "SELECT * FROM customers WHERE loyalty_points >= 500 ORDER BY loyalty_points DESC");) {
            while (resultSet.next()) {
                customers.add(new Customer(
                        resultSet.getInt("customer_id"),
                        resultSet.getString("full_name"),
                        resultSet.getString("email"),
                        resultSet.getInt("loyalty_points"),
                        resultSet.getBoolean("is_active")));
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        System.out.println(
                "=======================================================================================" +
                        "\n     DANH SÁCH KHÁCH HÀNG VIP (ĐIỂM TÍCH LŨY >= 500) - RIKKEI STORE" +
                        "\n=======================================================================================");
        System.out.println(
                "ID     | HỌ VÀ TÊN                 | EMAIL                          | ĐIỂM       | TRẠNG THÁI");
        System.out.println(
                "---------------------------------------------------------------------------------------");

        for (Customer customer : customers) {
            System.out.println(
                    String.format("%6d | %-25s | %-30s | %-10d | %-10s",
                            customer.getCustomerId(),
                            customer.getFullName(),
                            customer.getEmail(),
                            customer.getLoyaltyPoints(),
                            customer.isActive() ? "Active" : "Inactive"));
        }
    }
}