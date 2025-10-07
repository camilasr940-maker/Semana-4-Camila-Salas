<%-- 
    Document   : lista
    Created on : 7 oct 2025, 3:10:55 p. m.
    Author     : camil
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Lista de Productos</title>
</head>
<body>
    <h1>Lista de Productos</h1>
    <%
        
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        String mensaje = "";

        
        String URL_BD = "jdbc:mysql://localhost:3306/tienda?useSSL=false&serverTimezone=UTC";
        String USER_BD = "root"; 
        String PASSWORD_BD = "Cc20062606*"; 

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(URL_BD, USER_BD, PASSWORD_BD);
            stmt = conn.createStatement();
            
            
            String sql = "SELECT id, nombre, precio, stock FROM productos";
            rs = stmt.executeQuery(sql);
    %>

    <table border="1">
        <thead>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Precio</th>
                <th>Stock</th>
            </tr>
        </thead>
        <tbody>
            <%
            
                while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("nombre") %></td>
                <td><%= String.format("$%.2f", rs.getDouble("precio")) %></td>
                <td><%= rs.getInt("stock") %></td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>

    <%
        } catch (Exception e) {
            mensaje = "❌ Error al consultar los productos: " + e.getMessage();
            out.println("<p>" + mensaje + "</p>");
        } finally {
            
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
               
            }
        }
    %>
    
    <p><a href="index.html">Volver al Formulario de Registro</a></p>
</body>
</html>
