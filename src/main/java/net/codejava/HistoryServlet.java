package net.codejava;

import net.codejava.speedcalculation.CalculationDAO;
import net.codejava.speedcalculation.Calculation;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/history")
public class HistoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        CalculationDAO calculationDAO = new CalculationDAO();

        List<Calculation> calculations =
                calculationDAO.getAllCalculations();

        request.setAttribute("calculations", calculations);

        request.getRequestDispatcher("/WEB-INF/history.jsp")
               .forward(request, response);
    }
}