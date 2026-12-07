
package net.codejava.speedcalculation;

public class AccelerationCalculator {

    public double convertToMetersPerSecond(double kmh) {
        return kmh / 3.6;
    }

    public double calculateAcceleration(
            double startingSpeed,
            double targetSpeed,
            double time) {

        double initialVelocity =
                convertToMetersPerSecond(startingSpeed);

        double finalVelocity =
                convertToMetersPerSecond(targetSpeed);

        return (finalVelocity - initialVelocity) / time;
    }

    public double calculateGForce(double acceleration) {
        return acceleration / 9.81;
    }
}
