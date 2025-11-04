<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>JNTU Calc Application - Sample</title>
</head>
<body>
  <h2>JNTU Calc Application (Sample)</h2>
  <form method="post" action="index.jsp">
    <label>Number 1: <input type="number" step="any" name="a" required></label><br><br>
    <label>Number 2: <input type="number" step="any" name="b" required></label><br><br>
    <select name="op">
      <option value="add">Add (+)</option>
      <option value="sub">Subtract (-)</option>
      <option value="mul">Multiply (*)</option>
      <option value="div">Divide (/)</option>
    </select><br><br>
    <button type="submit">Calculate</button>
  </form>
  <hr/>
  <% 
    String a = request.getParameter("a");
    String b = request.getParameter("b");
    String op = request.getParameter("op");
    if (a != null && b != null && op != null) {
        try {
            double da = Double.parseDouble(a);
            double db = Double.parseDouble(b);
            double res = 0;
            switch(op) {
                case "add": res = da + db; break;
                case "sub": res = da - db; break;
                case "mul": res = da * db; break;
                case "div": if (db != 0) res = da / db; else out.println("<p style='color:red;'>Cannot divide by zero</p>"); break;
            }
            out.println("<h3>Result: " + res + "</h3>");
        } catch(Exception e) {
            out.println("<p style='color:red;'>Invalid input</p>");
        }
    }
  %>
</body>
</html>
