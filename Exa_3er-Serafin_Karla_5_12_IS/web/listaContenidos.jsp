<%-- listaContenidos.jsp --%>
<%@ page import="java.sql.*" %>
<%@ include file="conexion.jsp" %>
<%
    String usuarioSession = (String) session.getAttribute("usuario");
    if (usuarioSession == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Lista de Contenidos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4">
    <a href="dashboard.jsp" class="btn btn-secondary mb-3">&larr; Volver al dashboard</a>
    <h2>Listado de contenidos</h2>

    <table class="table table-striped table-bordered mt-3">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Tipo</th>
                <th>Imagen</th>
                <th>Acciones</th>  <!-- nueva columna -->
            </tr>
        </thead>
        <tbody>
        <%
            Statement st = cn.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM tcontenidos ORDER BY id DESC");
            while (rs.next()) {
                int idContenido = rs.getInt("id");
        %>
            <tr>
                <td><%= idContenido %></td>
                <td><%= rs.getString("nombre") %></td>
                <td><%= rs.getString("tipo") %></td>
                <td><%= rs.getString("imagen") %></td>
                <td>
                    <a href="eliminarContenido.jsp?id=<%= idContenido %>" 
                       class="btn btn-danger btn-sm"
                       onclick="return confirm('¿Seguro que deseas eliminar este contenido?');">
                        Eliminar
                    </a>
                </td>
            </tr>
        <%
            }
            rs.close();
            st.close();
            cn.close();
        %>
        </tbody>
    </table>
</div>
</body>
</html>
