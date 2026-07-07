<%@ page import="java.sql.*, java.util.*" %>
<%
String user = (String) session.getAttribute("user");
if(user == null) { response.sendRedirect("login.jsp"); return; }

if(request.getParameter("book_id") != null) {
    List<Integer> cart = (List<Integer>) session.getAttribute("cart");
    if(cart == null) cart = new ArrayList<>();
    cart.add(Integer.parseInt(request.getParameter("book_id")));
    session.setAttribute("cart", cart);
    out.println("<p style='color:green;'>Book added to cart!</p>");
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Cart</title>
    <style>
        body { font-family: Arial; }
        .container { max-width: 700px; margin: 40px auto; background:#fff; padding:25px; border-radius:10px; }
        table { width: 100%; border-collapse: collapse; margin-top: 30px; }
        th, td { border: 1px solid #aaa; padding: 7px; text-align: center; }
        th { background: #ececec; font-weight: bold; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Your Cart</h2>
        <table>
            <tr>
                <th>BOOK_ID</th>
                <th>TITLE</th>
                <th>AUTHOR</th>
                <th>PRICE</th>
            </tr>
<%
List<Integer> cart = (List<Integer>) session.getAttribute("cart");
if(cart != null && !cart.isEmpty()) {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection con = DriverManager.getConnection(
        "jdbc:oracle:thin:@localhost:1521:XE", "kavya", "kavya55");
    for(Integer bid : cart) {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM book WHERE book_id=?");
        ps.setInt(1, bid);
        ResultSet rs = ps.executeQuery();
        while(rs.next()) {
%>
            <tr>
                <td><%=rs.getInt("book_id")%></td>
                <td><%=rs.getString("title")%></td>
                <td><%=rs.getString("author")%></td>
                <td><%=rs.getInt("price")%></td>
            </tr>
<%
        }
        rs.close(); ps.close();
    }
    con.close();
} else {
%>
            <tr><td colspan='4'>Cart is empty!</td></tr>
<%
}
%>
        </table>
        <p><a href="books.jsp">Continue Shopping</a></p>
    </div>
</body>
</html>
