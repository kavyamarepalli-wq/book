<%@ page import="java.sql.*" %>
<%
String role = (String) session.getAttribute("role");
if (role == null || !"admin".equalsIgnoreCase(role)) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Stock Management</title>
    <style>
        body { font-family: Arial; background: #f1f1f1;}
        .container { max-width: 600px; margin: 40px auto; background: #fff; padding: 30px; border-radius: 10px;}
        table { width: 100%; border-collapse:collapse; margin-top:20px;}
        th, td { border:1px solid #ccc; padding: 8px;}
        input[type="number"] { width:70px; }
        input[type="submit"] { padding:10px 20px; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Update Book Stock</h2>
        <form method="post" action="admin.jsp">
            <label>Select Book:</label>
            <select name="book_id" required>
                <option value="">Select</option>
                <%
                Class.forName("oracle.jdbc.driver.OracleDriver");
                Connection con = DriverManager.getConnection(
                  "jdbc:oracle:thin:@localhost:1521:XE", "kavya", "kavya55");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT book_id, title FROM book");
                while (rs.next()) {
                    out.println("<option value='"+rs.getInt(1)+"'>"+rs.getString(2)+"</option>");
                }
                rs.close();st.close();
                %>
            </select>
            <br><br>
            <label>Enter Additional Stock:</label>
            <input type="number" name="add_stock" min="1" required>
            <input type="submit" name="update" value="Update Stock">
        </form>

        <%
        if(request.getParameter("update") != null){
            int bookId = Integer.parseInt(request.getParameter
