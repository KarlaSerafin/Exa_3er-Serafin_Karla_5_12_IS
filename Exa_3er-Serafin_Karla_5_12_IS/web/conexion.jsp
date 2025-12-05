<%-- 
    Document   : conexion
    Created on : 26/11/2025, 12:29:19 PM
    Author     : karly
--%>

<%@ page import="java.sql.*" %>
<%
    Connection cn = null;
    try {
        Class.forName("com.mysql.jdbc.Driver");
        cn = DriverManager.getConnection("jdbc:mysql://localhost:3306/bd_ia_generativa", "root", ""); // ajusta usuario/contraseña
    } catch (Exception e) {
        out.println("Error en la conexión: " + e.getMessage());
    }
%>
