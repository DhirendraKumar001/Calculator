<%@ page import="java.lang.Math" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%! 
    public String eval(String expression) {
        try {
            if (expression.contains("^")) {
                String[] parts = expression.split("\\^");
                if (parts.length == 2)
                    return String.valueOf(Math.pow(Double.parseDouble(parts[0]), Double.parseDouble(parts[1])));
            } else if (expression.contains("%")) {
                String[] parts = expression.split("%");
                if (parts.length == 2)
                    return String.valueOf(Double.parseDouble(parts[0]) % Double.parseDouble(parts[1]));
            } else if (expression.contains("+")) {
                String[] parts = expression.split("\\+");
                if (parts.length == 2)
                    return String.valueOf(Double.parseDouble(parts[0]) + Double.parseDouble(parts[1]));
            } else if (expression.contains("-")) {
                String[] parts = expression.split("(?<=\\d)-(?=\\d)");
                if (parts.length == 2)
                    return String.valueOf(Double.parseDouble(parts[0]) - Double.parseDouble(parts[1]));
            } else if (expression.contains("*")) {
                String[] parts = expression.split("\\*");
                if (parts.length == 2)
                    return String.valueOf(Double.parseDouble(parts[0]) * Double.parseDouble(parts[1]));
            } else if (expression.contains("/")) {
                String[] parts = expression.split("/");
                if (parts.length == 2) {
                    double denom = Double.parseDouble(parts[1]);
                    if (denom == 0) return "Divide by 0";
                    return String.valueOf(Double.parseDouble(parts[0]) / denom);
                }
            }
        } catch (Exception e) {
            return "Error";
        }
        return expression;
    }
%>

<%
    String input = request.getParameter("display") != null ? request.getParameter("display") : "";
    String result = "";

    if (request.getParameter("btn") != null) {
        String btn = request.getParameter("btn");

        try {
            switch (btn) {
                case "=":
                    result = eval(input);
                    input = result;
                    break;
                case "C":
                    input = "";
                    break;
                case "⌫":
                    if (input.length() > 0)
                        input = input.substring(0, input.length() - 1);
                    break;
                case "√":
                    input = String.valueOf(Math.sqrt(Double.parseDouble(input)));
                    break;
                case "sin":
                    input = String.valueOf(Math.sin(Math.toRadians(Double.parseDouble(input))));
                    break;
                case "cos":
                    input = String.valueOf(Math.cos(Math.toRadians(Double.parseDouble(input))));
                    break;
                case "tan":
                    input = String.valueOf(Math.tan(Math.toRadians(Double.parseDouble(input))));
                    break;
                case "log":
                    double val = Double.parseDouble(input);
                    if (val > 0)
                        input = String.valueOf(Math.log10(val));
                    else
                        input = "Error";
                    break;
                case "^":
                case "%":
                case "+":
                case "-":
                case "*":
                case "/":
                    input += btn;
                    break;
                default:
                    input += btn;
            }
        } catch (Exception e) {
            input = "Error";
        }
    }
%>

<html>
<head>
    <title>Scientific Calculator</title>
    <style>
    body {
        background-color: #111;
        font-family: 'Segoe UI', sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }

    .calculator {
        background: linear-gradient(145deg, #1e1e1e, #2a2a2a);
        padding: 20px;
        border-radius: 16px;
        box-shadow: 0 0 25px rgba(0, 0, 0, 0.8);
        width: 340px;
    }

    .display {
        width: 100%;
        height: 55px;
        font-size: 22px;
        padding: 10px 15px;
        border-radius: 10px;
        background-color: #000;
        color: #0f0;
        font-weight: bold;
        text-align: right;
        border: 1px solid #333;
        box-shadow: inset 0 0 4px #000;
        margin-bottom: 15px;
    }

    .row {
        display: grid;
        grid-template-columns: repeat(4, 1fr);
        gap: 10px;
        margin-bottom: 10px;
    }

    .btn {
        padding: 12px;
        font-size: 16px;
        border: none;
        border-radius: 8px;
        background-color: #2d2d2d;
        color: white;
        font-weight: 500;
        cursor: pointer;
        transition: 0.15s ease-in-out;
    }

    .btn:hover {
        background-color: #3a3a3a;
    }

    .btn.op {
        background-color: #ff9800;
        color: white;
    }

    .btn.func {
        background-color: #1976d2;
        color: white;
    }

    .btn.equals {
        background-color: #43a047;
        color: white;
        grid-column: span 2;
    }

    .btn.clear {
        background-color: #d32f2f;
        color: white;
    }
</style>



</head>
<body>
    <form method="post" class="calculator">
        <input type="text" class="display" name="display" value="<%= input %>" readonly />

        <div class="row">
    <input type="submit" class="btn clear" name="btn" value="C" />
    <input type="submit" class="btn" name="btn" value="⌫" />
    <input type="submit" class="btn op" name="btn" value="%" />
    <input type="submit" class="btn op" name="btn" value="/" />
</div>
<div class="row">
    <input type="submit" class="btn func" name="btn" value="sin" />
    <input type="submit" class="btn func" name="btn" value="cos" />
    <input type="submit" class="btn func" name="btn" value="tan" />
    <input type="submit" class="btn func" name="btn" value="√" />
</div>
<div class="row">
    <input type="submit" class="btn" name="btn" value="7" />
    <input type="submit" class="btn" name="btn" value="8" />
    <input type="submit" class="btn" name="btn" value="9" />
    <input type="submit" class="btn op" name="btn" value="*" />
</div>
<div class="row">
    <input type="submit" class="btn" name="btn" value="4" />
    <input type="submit" class="btn" name="btn" value="5" />
    <input type="submit" class="btn" name="btn" value="6" />
    <input type="submit" class="btn op" name="btn" value="-" />
</div>
<div class="row">
    <input type="submit" class="btn" name="btn" value="1" />
    <input type="submit" class="btn" name="btn" value="2" />
    <input type="submit" class="btn" name="btn" value="3" />
    <input type="submit" class="btn op" name="btn" value="+" />
</div>
<div class="row">
    <input type="submit" class="btn" name="btn" value="0" />
    <input type="submit" class="btn" name="btn" value="." />
    <input type="submit" class="btn op" name="btn" value="^" />
    <input type="submit" class="btn op" name="btn" value="log" />
</div>
<div class="row">
    <input type="submit" class="btn equals" name="btn" value="=" />
</div>

    </form>
</body>
</html>
