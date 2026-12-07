
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SpeedCalculation | Performance Dashboard</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #0d0b12;
            color: #f5f3f7;
            min-height: 100vh;
        }

        /* Navigation */

        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 24px 8%;
            border-bottom: 1px solid #25182e;
        }

        .logo {
            font-size: 23px;
            font-weight: bold;
            color: #e52b45;
        }

        .logo span {
            color: white;
        }

        nav a {
            color: #d5ceda;
            text-decoration: none;
            margin-left: 28px;
            font-size: 14px;
        }

        nav a:hover {
            color: #ed334e;
        }

        /* Main dashboard */

        .container {
            width: 84%;
            max-width: 1200px;
            margin: 65px auto;
        }

        .hero {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 50px;
            margin-bottom: 55px;
        }

        .hero-text {
            flex: 1;
        }

        .eyebrow {
            color: #e52b45;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-size: 12px;
            margin-bottom: 18px;
        }

        .hero h1 {
            font-size: 48px;
            line-height: 1.15;
            margin-bottom: 20px;
        }

        .hero h1 span {
            color: #e52b45;
        }

        .hero p {
            color: #aaa2b3;
            line-height: 1.8;
            max-width: 480px;
        }

        .hero-visual {
            flex: 1;
            min-height: 260px;
            border-radius: 18px;
            background:
                radial-gradient(ellipse at 75% 35%, #70213e 0%, transparent 45%),
                linear-gradient(135deg, #30143e, #15101e 65%, #0d0b12);
            border: 1px solid #492044;
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            padding: 30px;
            overflow: hidden;
        }

        .hero-visual .visual-label {
            color: #e52b45;
            letter-spacing: 3px;
            font-size: 11px;
            margin-bottom: 10px;
        }

        .hero-visual h2 {
            font-size: 27px;
        }

        .hero-visual p {
            font-size: 13px;
            margin-top: 8px;
        }

        /* Calculator */

        .section-title {
            margin-bottom: 22px;
        }

        .section-title h2 {
            font-size: 25px;
            margin-bottom: 8px;
        }

        .section-title p {
            color: #92899c;
            font-size: 14px;
        }

        .calculator-card {
            background: #1b1325;
            border: 1px solid #38213f;
            border-radius: 15px;
            padding: 32px;
            max-width: 700px;
        }

        .form-group {
            margin-bottom: 22px;
        }

        .form-group label {
            display: block;
            margin-bottom: 9px;
            font-size: 14px;
            color: #ded8e5;
        }

        .form-group input {
            width: 100%;
            padding: 13px;
            background: #100d17;
            border: 1px solid #6d2548;
            border-radius: 7px;
            color: white;
            font-size: 14px;
            outline: none;
        }

        .form-group input:focus {
            border-color: #ed334e;
        }

        .calculate-btn {
            background: #d92743;
            color: white;
            border: none;
            padding: 14px 28px;
            border-radius: 7px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
        }

        .calculate-btn:hover {
            background: #f13b55;
        }

        footer {
            text-align: center;
            padding: 30px;
            color: #766d80;
            font-size: 12px;
            border-top: 1px solid #25182e;
            margin-top: 70px;
        }

        /* Smaller screens */

        @media (max-width: 750px) {
            .hero {
                flex-direction: column;
                align-items: stretch;
            }

            .hero h1 {
                font-size: 36px;
            }

            .container {
                width: 90%;
                margin-top: 40px;
            }

            nav {
                padding: 20px 5%;
            }

            nav a {
                margin-left: 12px;
            }
        }
    </style>
</head>

<body>

    <nav>
        <div class="logo">SPEED<span>CALCULATOR</span></div>

        <div>
            <a href="index.jsp">Dashboard</a>
            <a href="history">History</a>
        </div>
    </nav>

    <main class="container">

        <section class="hero">

            <div class="hero-text">
                <div class="eyebrow">Automotive Performance</div>

                <h1>
                    Understand Your
                    <span>Performance.</span>
                </h1>

                <p>
                    Measure acceleration, calculate G-force and explore
                    your vehicle's performance. Enter your figures and
                    let the numbers speak.
                </p>
            </div>

            <div class="hero-visual">
                <div class="visual-label">SPEEDCALCULATOR</div>
                <h2>Performance Meets Precision.</h2>
                <p>Every second. Every kilometre. Every calculation.</p>
            </div>

        </section>

        <section>

            <div class="section-title">
                <h2>Vehicle Calculator</h2>
                <p>Enter your vehicle details to begin.</p>
            </div>

            <div class="calculator-card">

                <form action="calculate" method="post">

                    <div class="form-group">
                        <label>Vehicle Name</label>
                        <input type="text" name="vehicleName"
                               placeholder="e.g. Honda Civic Type R" required>
                    </div>

                    <div class="form-group">
                        <label>Starting Speed (km/h)</label>
                        <input type="number" name="startingSpeed"
                               step="any" placeholder="0" required>
                    </div>

                    <div class="form-group">
                        <label>Target Speed (km/h)</label>
                        <input type="number" name="targetSpeed"
                               step="any" placeholder="100" required>
                    </div>

                    <div class="form-group">
                        <label>Time Taken (seconds)</label>
                        <input type="number" name="timeSeconds"
                               step="any" min="0.01" placeholder="7" required>
                    </div>

                    <button type="submit" class="calculate-btn">
                        Calculate Performance
                    </button>

                </form>

            </div>

        </section>

    </main>

    <footer>
        SpeedCalculation | Automotive Performance Analysis
    </footer>

</body>
</html>


