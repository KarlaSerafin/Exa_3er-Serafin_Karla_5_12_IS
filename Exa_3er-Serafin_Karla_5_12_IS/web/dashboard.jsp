<%-- dashboard.jsp --%>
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
    <title>Dashboard - IA Generativa</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/estilos.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark" style="background-color:#7A0026;">
  <div class="container">
    <a class="navbar-brand" href="dashboard.jsp">IA Generativa UDL</a>
    <div class="d-flex">
      <span class="navbar-text text-white me-3">
        Admin: <%= usuarioSession %>
      </span>
      <a href="logout.jsp" class="btn btn-outline-light btn-sm">Salir</a>
    </div>
  </div>
</nav>

<div class="container py-4">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2>Dashboard</h2>
        <div>
            <a href="nuevoContenido.jsp" class="btn btn-success">Nuevo contenido</a>
            <a href="listaContenidos.jsp" class="btn btn-secondary">Ver lista</a>
        </div>
    </div>

    <h4>Catálogo de contenidos</h4>
    <div class="row g-4">
        <%
            String sql = "SELECT * FROM tcontenidos ORDER BY fecha_registro DESC";
            Statement st = cn.createStatement();
            ResultSet rs = st.executeQuery(sql);
            while (rs.next()) {
        %>
        <div class="col-md-4 col-sm-6">
            <div class="card shadow-sm h-100 producto">
                <img src="img/<%= rs.getString("imagen") %>" class="card-img-top img-fluid"
                     alt="<%= rs.getString("nombre") %>">
                <div class="card-body">
                    <h5 class="card-title text-center"><%= rs.getString("nombre") %></h5>
                    <p class="card-text text-muted">
                        <%= rs.getString("descripcion") %>
                    </p>
                    <p class="text-center">
                        <span class="badge bg-info"><%= rs.getString("tipo") %></span>
                    </p>
                </div>
            </div>
        </div>
        <%
            }
            rs.close();
            st.close();
            cn.close();
        %>
    </div>
</div>

</body>
</html>
