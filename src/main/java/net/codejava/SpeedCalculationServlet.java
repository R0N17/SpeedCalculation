

package net.codejava;

import net.codejava.speedcalculation.AccelerationCalculator;
import net.codejava.speedcalculation.VehicleDAO;
import net.codejava.speedcalculation.CalculationDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/calculate")
public class SpeedCalculationServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        String vehicleName = request.getParameter("vehicleName");
        double startingSpeed = Double.parseDouble(
                request.getParameter("startingSpeed"));
        double targetSpeed = Double.parseDouble(
                request.getParameter("targetSpeed"));
        double timeSeconds = Double.parseDouble(
                request.getParameter("timeSeconds"));

        VehicleDAO vehicleDAO = new VehicleDAO();

        int vehicleID = vehicleDAO.addVehicle(vehicleName);

        AccelerationCalculator calculator =
                new AccelerationCalculator();

        double acceleration = calculator.calculateAcceleration(
                startingSpeed, targetSpeed, timeSeconds);

        double gForce = calculator.calculateGForce(acceleration);

        CalculationDAO calculationDAO = new CalculationDAO();

        calculationDAO.saveCalculation(
                vehicleID,
                startingSpeed,
                targetSpeed,
                timeSeconds,
                acceleration,
                gForce
        );

        request.setAttribute("vehicleName", vehicleName);
        request.setAttribute("startingSpeed", startingSpeed);
        request.setAttribute("targetSpeed", targetSpeed);
        request.setAttribute("timeSeconds", timeSeconds);
        request.setAttribute("acceleration", acceleration);
        request.setAttribute("gForce", gForce);

        request.getRequestDispatcher("results.jsp")
               .forward(request, response);
    }
}



