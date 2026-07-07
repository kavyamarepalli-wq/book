<%@ page import="java.sql.*" %>
<%
String user = (String) session.getAttribute("user");
String role = (String) session.getAttribute("role");
if(user == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book List</title>
    <style>
        body { font-family: Arial, sans-serif; margin:0; padding:0;}
        .container { max-width: 900px; margin: 40px auto; background:#fff; padding:28px; border-radius:9px; }
        table { width: 100%; border-collapse: collapse; margin-top: 30px;}
        th, td { border: 1px solid #aaa; padding: 7px; text-align: center;}
        th { background: #ececec; font-weight: bold;}
        .cart-link { float: right; }
        .menubar { margin-bottom: 25px; }
        .admin-link { text-align:right; margin-bottom: 18px;}
    </style>
</head>
<body>
    <div class="container">
        <div class="menubar">
            <span>Welcome, <b><%=user%></b></span>
            <a class="cart-link" href="cart.jsp">🛒 View Cart</a>
        </div>
<%
if ("admin".equalsIgnoreCase(role)) {
%>
        <div class="admin-link">
            <a href="admin.jsp"><strong>Go to Admin Panel (Stock Update)</strong></a>
        </div>
<%
}
%>
        <h2>Available Books</h2>
        <table>
            <tr>
                <th>BOOK_ID</th>
                <th>TITLE</th>
                <th>AUTHOR</th>
                <th>PRICE</th>
                <th>STOCK</th>
                <th>Add to Cart</th>
            </tr>
<%
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection con = DriverManager.getConnection(
    "jdbc:oracle:thin:@localhost:1521:XE", "kavya", "kavya55");
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT book_id, title, author, price, stock FROM book");
while(rs.next()) {
%>
            <tr>
                <td><%=rs.getInt("book_id")%></td>
                <td><%=rs.getString("title")%></td>
                <td><%=rs.getString("author")%></td>
                <td><%=rs.getInt("price")%></td>
                <td>
                    <%=rs.getInt("stock")%>
                    <% if(rs.getInt("stock")==0){ out.print(" <span style='color:red;'>(Out of Stock)</span>"); } %>
                </td>
                <td>
                    <% if(rs.getInt("stock") > 0) { %>
                    <form method="post" action="cart.jsp" style="margin:0;">
                        <input type="hidden" name="book_id" value="<%=rs.getInt("book_id")%>">
                        <input type="submit" value="Add to Cart">
                    </form>
                    <% } else { %>
                    <span style="color:gray;">Not Available</span>
                    <% } %>
                </td>
            </tr>
<%
}
rs.close(); st.close(); con.close();
%>
        </table>
    </div>
</body>
</html>
