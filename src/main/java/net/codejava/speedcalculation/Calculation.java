
package net.codejava.speedcalculation;

public class Calculation {

    private int calculationID;
    private int vehicleID;
    private String vehicleName;
    private double startingSpeed;
    private double targetSpeed;
    private double timeSeconds;
    private double acceleration;
    private double gForce;

    public Calculation(
            int calculationID,
            int vehicleID,
            String vehicleName,
            double startingSpeed,
            double targetSpeed,
            double timeSeconds,
            double acceleration,
            double gForce) {

        this.calculationID = calculationID;
        this.vehicleID = vehicleID;
        this.vehicleName = vehicleName;
        this.startingSpeed = startingSpeed;
        this.targetSpeed = targetSpeed;
        this.timeSeconds = timeSeconds;
        this.acceleration = acceleration;
        this.gForce = gForce;
    }

    public int getCalculationID() {
        return calculationID;
    }

    public int getVehicleID() {
        return vehicleID;
    }

    public String getVehicleName() {
        return vehicleName;
    }

    public double getStartingSpeed() {
        return startingSpeed;
    }

    public double getTargetSpeed() {
        return targetSpeed;
    }

    public double getTimeSeconds() {
        return timeSeconds;
    }

    public double getAcceleration() {
        return acceleration;
    }

    public double getGForce() {
        return gForce;
    }
}




