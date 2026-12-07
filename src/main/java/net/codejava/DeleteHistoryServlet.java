
package net.codejava;

import net.codejava.speedcalculation.CalculationDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/delete-history")
public class DeleteHistoryServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        CalculationDAO calculationDAO = new CalculationDAO();

        String action = request.getParameter("action");

        if ("deleteOne".equals(action)) {

            try {
                int calculationID = Integer.parseInt(
                        request.getParameter("calculationID"));

                if (calculationID <= 0) {
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST);
                    return;
                }

                calculationDAO.deleteCalculation(calculationID);

            } catch (NumberFormatException e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

        } else if ("deleteAll".equals(action)) {

            calculationDAO.deleteAllCalculations();

        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }

        response.sendRedirect(request.getContextPath() + "/history");
    }
}
