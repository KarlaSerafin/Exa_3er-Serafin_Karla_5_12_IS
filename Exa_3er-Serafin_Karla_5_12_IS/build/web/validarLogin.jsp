<%-- validarLogin.jsp --%>
<%@ page import="java.sql.*" %>
<%@ include file="conexion.jsp" %>
<%
    String usuario = request.getParameter("usuario");
    String password = request.getParameter("password");

    boolean loginOk = false;

    try {
        String sql = "SELECT * FROM tusuarios WHERE usuario=? AND password=?";
        PreparedStatement ps = cn.prepareStatement(sql);
        ps.setString(1, usuario);
        ps.setString(2, password);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            loginOk = true;
            session.setAttribute("usuario", usuario);
        }

        rs.close();
        ps.close();
        cn.close();
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }

    if (loginOk) {
        response.sendRedirect("dashboard.jsp");
    } else {
%>
        <script>
            alert('Usuario o contraseña incorrectos');
            window.location = 'login.jsp';
        </script>
<%
    }
%>
