<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        body {font-family:Arial;}
        .container {max-width:400px; margin:40px auto; padding:35px; background:#FFF;}
        input{margin:10px 0; width:100%;padding:8px;}
    </style>
</head>
<body>
<div class="container">
    <h2>Login</h2>
    <form method="post" action="login.jsp">
        <label>Username:</label>
        <input type="text" name="username" required>
        <label>Password:</label>
        <input type="password" name="password" required>
        <input type="submit" value="Login">
    </form>
<%
if("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("username") != null) {
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:XE", "kavya", "kavya55");
        PreparedStatement ps = con.prepareStatement("SELECT role FROM users WHERE username=? AND password=?");
        ps.setString(1, username);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();
        if(rs.next()) {
            String userRole = rs.getString("role");
            session.setAttribute("user", username);
            session.setAttribute("role", userRole);
            out.println("<p style='color:green;'>Login successful! Redirecting...</p>");
            response.setHeader("Refresh", "2; URL=books.jsp");
        } else {
            out.println("<p style='color:red;'>Invalid credentials.</p>");
        }
        rs.close(); ps.close(); con.close();
    } catch(Exception e) {
        out.println("<p style='color:red;'>Error: " + e + "</p>");
    }
}
%>
    <div>
        <p>Don't have an account? <a href="register.jsp">Register here</a></p>
    </div>
</div>
</body>
</html>
