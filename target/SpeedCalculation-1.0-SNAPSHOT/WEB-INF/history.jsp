
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="net.codejava.speedcalculation.Calculation"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Calculation History</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 40px 20px;
            background: #100D18;
            color: #FFFFFF;
            font-family: Arial, sans-serif;
        }

        .container {
            max-width: 1100px;
            margin: auto;
        }

        h1 {
            color: #B51F36;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #B8B4C2;
            margin-bottom: 30px;
        }

        .table-container {
            overflow-x: auto;
            background: #1B1626;
            padding: 20px;
            border-radius: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 14px;
            text-align: left;
            border-bottom: 1px solid #383044;
            white-space: nowrap;
        }

        th {
            color: #B51F36;
            background: #241D30;
        }

        tr:hover {
            background: #292235;
        }

        .empty {
            color: #B8B4C2;
            padding: 20px 0;
        }

        .back-button {
            display: inline-block;
            margin-top: 25px;
            padding: 12px 20px;
            background: #B51F36;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }

        .back-button:hover {
            background: #90182B;
        }

        .delete-button {
            padding: 8px 12px;
            background: #8B1E32;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .delete-button:hover {
            background: #B51F36;
        }

        .clear-button {
            padding: 10px 16px;
            background: #8B1E32;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin-bottom: 20px;
        }

        .clear-button:hover {
            background: #B51F36;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Calculation History</h1>
    <p class="subtitle">View your previously saved vehicle calculations.</p>

    <div class="table-container">

        <%
            List<Calculation> calculations =
                (List<Calculation>) request.getAttribute("calculations");

            if (calculations != null && !calculations.isEmpty()) {
        %>

        <form method="POST"
              action="<%= request.getContextPath() %>/delete-history"
              onsubmit="return confirm('Are you sure you want to delete ALL calculation history?');">

            <input type="hidden" name="action" value="deleteAll">

            <button type="submit" class="clear-button">
                Clear All History
            </button>

        </form>

        <table>
            <tr>
                <th>Vehicle</th>
                <th>Starting Speed</th>
                <th>Target Speed</th>
                <th>Time Taken</th>
                <th>Acceleration</th>
                <th>G-Force</th>
                <th>Action</th>
            </tr>

            <%
                for (Calculation calculation : calculations) {
            %>

            <tr>
                <td><%= calculation.getVehicleName() %></td>
                <td><%= calculation.getStartingSpeed() %> km/h</td>
                <td><%= calculation.getTargetSpeed() %> km/h</td>
                <td><%= calculation.getTimeSeconds() %> seconds</td>
                <td><%= calculation.getAcceleration() %> m/s²</td>
                <td><%= calculation.getGForce() %> G</td>

                <td>
                    <form method="POST"
                          action="<%= request.getContextPath() %>/delete-history"
                          onsubmit="return confirm('Delete this calculation?');">

                        <input type="hidden" name="action" value="deleteOne">

                        <input type="hidden"
                               name="calculationID"
                               value="<%= calculation.getCalculationID() %>">

                        <button type="submit" class="delete-button">
                            Delete
                        </button>

                    </form>
                </td>
            </tr>

            <%
                }
            %>
        </table>

        <%
            } else {
        %>

        <p class="empty">No calculations found.</p>

        <%
            }
        %>

    </div>

    <a class="back-button"
       href="<%= request.getContextPath() %>/index.jsp">
        Back to Calculator
    </a>

</div>

</body>
</html>

