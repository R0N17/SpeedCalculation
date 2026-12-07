
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>SpeedCalculation | Results</title>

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
            max-width: 650px;
            margin: 40px auto;
            padding: 35px;
            background: #1B1626;
            border: 1px solid #30263D;
            border-radius: 12px;
        }

        h1 {
            color: #B51F36;
            text-align: center;
            margin-bottom: 10px;
        }

        .subtitle {
            text-align: center;
            color: #AAA3B5;
            margin-bottom: 30px;
        }

        h2 {
            color: #FFFFFF;
            border-bottom: 1px solid #44334F;
            padding-bottom: 10px;
        }

        .details p {
            color: #D4CEDB;
            padding: 5px 0;
        }

        .result-box {
            background: #100D18;
            border-left: 4px solid #B51F36;
            padding: 20px;
            margin: 15px 0;
            border-radius: 6px;
        }

        .result-box p {
            color: #AAA3B5;
            margin-bottom: 8px;
        }

        .result-value {
            color: #FFFFFF;
            font-size: 25px;
            font-weight: bold;
        }

        .actions {
            display: flex;
            gap: 12px;
            margin-top: 30px;
        }

        .actions a {
            flex: 1;
            text-align: center;
            text-decoration: none;
            padding: 13px;
            border-radius: 6px;
            font-weight: bold;
        }

        .primary {
            background: #B51F36;
            color: white;
        }

        .secondary {
            background: #30263D;
            color: white;
        }

        .actions a:hover {
            opacity: 0.85;
        }

        @media (max-width: 500px) {
            .actions {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Calculation Results</h1>
    <p class="subtitle">Vehicle Performance Analysis</p>

    <h2>Vehicle Information</h2>

    <div class="details">
        <p><strong>Vehicle:</strong> ${vehicleName}</p>
        <p><strong>Starting Speed:</strong> ${startingSpeed} km/h</p>
        <p><strong>Target Speed:</strong> ${targetSpeed} km/h</p>
        <p><strong>Time Taken:</strong> ${timeSeconds} seconds</p>
    </div>

    <h2>Performance Results</h2>

    <div class="result-box">
        <p>Average Acceleration</p>
        <div class="result-value">
            ${acceleration} m/s²
        </div>
    </div>

    <div class="result-box">
        <p>G-Force</p>
        <div class="result-value">
            ${gForce} G
        </div>
    </div>

    <div class="actions">
        <a href="index.jsp" class="primary">
            New Calculation
        </a>

        <a href="history" class="secondary">
            View History
        </a>
    </div>

</div>

</body>
</html>


