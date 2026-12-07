
package net.codejava.speedcalculation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CalculationDAO {

    public void saveCalculation(
            int vehicleID,
            double startingSpeed,
            double targetSpeed,
            double timeSeconds,
            double acceleration,
            double gForce) {

        String sql = "INSERT INTO Calculations "
                + "(Vehicle_ID, Starting_Speed, Target_Speed, "
                + "Time_seconds, Acceleration, G_Force) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, vehicleID);
            statement.setDouble(2, startingSpeed);
            statement.setDouble(3, targetSpeed);
            statement.setDouble(4, timeSeconds);
            statement.setDouble(5, acceleration);
            statement.setDouble(6, gForce);

            statement.executeUpdate();

            System.out.println("Calculation saved successfully.");

        } catch (SQLException e) {
            System.out.println("Failed to save calculation.");
            e.printStackTrace();
        }
    }

    public List<Calculation> getAllCalculations() {

        List<Calculation> calculations = new ArrayList<>();

        System.out.println("Starting history retrieval...");

        String sql =
                "SELECT c.Calculation_ID, c.Vehicle_ID, v.Vehicle_Name, "
                + "c.Starting_Speed, c.Target_Speed, "
                + "c.Time_seconds, c.Acceleration, c.G_Force "
                + "FROM Calculations c "
                + "INNER JOIN Vehicle v ON c.Vehicle_ID = v.Vehicle_ID "
                + "ORDER BY c.Calculation_ID DESC";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {

                int calculationID = resultSet.getInt("Calculation_ID");
                int vehicleID = resultSet.getInt("Vehicle_ID");
                String vehicleName = resultSet.getString("Vehicle_Name");

                double startingSpeed = resultSet.getDouble("Starting_Speed");
                double targetSpeed = resultSet.getDouble("Target_Speed");
                double timeSeconds = resultSet.getDouble("Time_seconds");
                double acceleration = resultSet.getDouble("Acceleration");
                double gForce = resultSet.getDouble("G_Force");

                calculations.add(new Calculation(
                        calculationID,
                        vehicleID,
                        vehicleName,
                        startingSpeed,
                        targetSpeed,
                        timeSeconds,
                        acceleration,
                        gForce
                ));
            }

        } catch (SQLException e) {
            System.out.println("Failed to retrieve calculations.");
            e.printStackTrace();
        }

        System.out.println("Total calculations retrieved: "
                + calculations.size());

        return calculations;
    }

    // Delete one calculation
    public void deleteCalculation(int calculationID) {

        String sql = "DELETE FROM Calculations WHERE Calculation_ID = ?";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, calculationID);

            int rowsDeleted = statement.executeUpdate();

            System.out.println("Calculations deleted: " + rowsDeleted);

        } catch (SQLException e) {
            System.out.println("Failed to delete calculation.");
            e.printStackTrace();
        }
    }

    // Delete all calculations
    public void deleteAllCalculations() {

        String sql = "DELETE FROM Calculations";

        try (Connection connection = DatabaseConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            int rowsDeleted = statement.executeUpdate();

            System.out.println("Total calculations deleted: " + rowsDeleted);

        } catch (SQLException e) {
            System.out.println("Failed to delete calculation history.");
            e.printStackTrace();
        }
    }
}



    
    









