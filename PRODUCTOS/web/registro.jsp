<%-- 
    Document   : registro
    Created on : 7 oct 2025, 3:10:43 p. m.
    Author     : camil
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Resultado del Registro</title>
</head>
<body>
    <h1>Resultado del Registro</h1>
    <%
       
        String nombre = request.getParameter("nombre");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        
        
        Connection conn = null;
        PreparedStatement ps = null;
        String mensaje = "";

        
        String URL_BD = "jdbc:mysql://localhost:3306/tienda?useSSL=false&serverTimezone=UTC";
        String USER_BD = "root"; 
        String PASSWORD_BD = "Cc20062606*"; 

        try {
           
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            conn = DriverManager.getConnection(URL_BD, USER_BD, PASSWORD_BD);
            
            
            String sql = "INSERT INTO productos (nombre, precio, stock) VALUES (?, ?, ?)";
            
           
            ps = conn.prepareStatement(sql);
            
           
            ps.setString(1, nombre);
            ps.setDouble(2, precio);
            ps.setInt(3, stock);
            
          
            int filasAfectadas = ps.executeUpdate();
            
            if (filasAfectadas > 0) {
                mensaje = "✅ Producto **" + nombre + "** registrado exitosamente.";
            } else {
                mensaje = "❌ El producto no pudo ser registrado.";
            }
            
        } catch (Exception e) {
            mensaje = "❌ Error de Conexión o SQL: " + e.getMessage();
        } finally {
           
            try {
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (SQLException ex) {
               
            }
        }
    %>
    
    <h2><%= mensaje %></h2>
    <p><a href="index.html">Volver al Formulario</a></p>
    <p><a href="lista.jsp">Ver Lista de Productos</a></p>
</body>
</html>
