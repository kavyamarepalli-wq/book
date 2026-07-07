<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <style>
        body {font-family: Arial;}
        .container {max-width:400px; margin:40px auto; padding:35px; background:#FFF;}
        input,select{margin:10px 0; width:100%;padding:8px;}
        input[type="submit"]{margin:0;}
    </style>
</head>
<body>
    <div class="container">
        <h2>Register</h2>
        <form method="post" action="register.jsp">
            <label>Username:</label>
            <input type="text" name="username" required>
            <label>Password:</label>
            <input type="password" name="password" required>
            <label>Email:</label>
            <input type="email" name="email" required>
            <label>Role:</label>
            <select name="role" required>
                <option value="customer">Customer</option>
                <option value="admin">Admin</option>
            </select>
            <input type="submit" value="Register">
        </form>
<%
if("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("username") != null) {
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String email = request.getParameter("email");
    String role = request.getParameter("role");
    boolean canRegister = true;
    String message = "";

    try {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        Connection con = DriverManager.getConnection(
            "jdbc:oracle:thin:@localhost:1521:XE", "kavya", "kavya55");

        if("admin".equalsIgnoreCase(role)) {
            PreparedStatement psAdmin = con.prepareStatement("SELECT COUNT(*) FROM users WHERE role='admin'");
            ResultSet rsAdmin = psAdmin.executeQuery();
            rsAdmin.next();
            int adminCount = rsAdmin.getInt(1);
            if(adminCount > 0) {
                canRegister = false;
                message = "<p style='color:red;'>Only one admin account allowed!</p>";
            }
            rsAdmin.close(); psAdmin.close();
        }

        if(canRegister) {
            PreparedStatement psCheck = con.prepareStatement("SELECT COUNT(*) FROM users WHERE username=?");
            psCheck.setString(1, username);
            ResultSet rsCheck = psCheck.executeQuery();
            rsCheck.next();
            if(rsCheck.getInt(1) > 0) {
                canRegister = false;
                message = "<p style='color:red;'>Username already exists!</p>";
            }
            rsCheck.close(); psCheck.close();
        }

        if(canRegister) {
            PreparedStatement ps = con.prepareStatement("INSERT INTO users (username, password, email, role) VALUES (?, ?, ?, ?)");
            ps.setString(1, username);
            ps.setString(2, password);
            ps.setString(3, email);
            ps.setString(4, role);
            ps.executeUpdate();
            ps.close();

            message = "<p style='color:green;'>Registration successful! Redirecting to login...</p>";
            out.println(message);
            response.setHeader("Refresh","2; URL=login.jsp");
        } else {
            out.println(message);
        }
        con.close();
    } catch(Exception e) {
        out.println("<p style='color:red;'>Error: " + e + "</p>");
    }
}
%>
        <div>
            <p>Already registered? <a href="login.jsp">Login here</a></p>
        </div>
    </div>
</body>
</html>
