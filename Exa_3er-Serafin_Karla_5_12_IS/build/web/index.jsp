<%-- index.jsp --%>
<%@ page import="java.sql.*" %>
<%@ include file="conexion.jsp" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Inicio - IA Generativa UDL</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="css/estilos.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand" href="index.jsp">IA Generativa UDL</a>
    <div class="d-flex">
      <a href="login.jsp" class="btn btn-outline-light btn-sm">Acceso administrador</a>
    </div>
  </div>
</nav>

<div class="container py-5">
    <div class="text-center mb-4">
        <h1 class="mb-3">Plataforma de Inteligencia Artificial Generativa</h1>
        <p class="lead">
            Espacio para aprender sobre IA generativa, sus ventajas, riesgos y uso responsable.
        </p>
    </div>

    <h3 class="mb-3 text-center">Últimos cursos y contenidos</h3>

    <div class="row g-4">
        <%
            String sqlIndex = "SELECT * FROM tcontenidos ORDER BY fecha_registro DESC";
            Statement stIndex = cn.createStatement();
            ResultSet rsIndex = stIndex.executeQuery(sqlIndex);
            while (rsIndex.next()) {
        %>
        <div class="col-md-4 col-sm-6">
            <div class="card shadow-sm h-100 producto">
                <img src="img/<%= rsIndex.getString("imagen") %>" class="card-img-top img-fluid"
                     alt="<%= rsIndex.getString("nombre") %>">
                <div class="card-body">
                    <h5 class="card-title text-center"><%= rsIndex.getString("nombre") %></h5>
                    <p class="card-text text-muted">
                        <%= rsIndex.getString("descripcion") %>
                    </p>
                    <p class="text-center">
                        <span class="badge bg-info"><%= rsIndex.getString("tipo") %></span>
                    </p>
                </div>
            </div>
        </div>
        <%
            }
            rsIndex.close();
            stIndex.close();
            cn.close();
        %>
    </div>
</div>

</body>
</html>
