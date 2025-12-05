<%-- nuevoContenido.jsp --%>
<%@ page import="java.sql.*" %>
<%@ include file="conexion.jsp" %>
<%
    String usuarioSession = (String) session.getAttribute("usuario");
    if (usuarioSession == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String mensaje = "";

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String nombre = request.getParameter("nombre");
        String descripcion = request.getParameter("descripcion");
        String tipo = request.getParameter("tipo");
        String imagen = request.getParameter("imagen");

        try {
            String sql = "INSERT INTO tcontenidos (nombre, descripcion, tipo, imagen) VALUES (?,?,?,?)";
            PreparedStatement ps = cn.prepareStatement(sql);
            ps.setString(1, nombre);
            ps.setString(2, descripcion);
            ps.setString(3, tipo);
            ps.setString(4, imagen);
            ps.executeUpdate();
            ps.close();
            mensaje = "Contenido guardado correctamente.";
        } catch (Exception e) {
            mensaje = "Error al guardar: " + e.getMessage();
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Nuevo Contenido - IA Generativa</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4">
    <a href="dashboard.jsp" class="btn btn-secondary mb-3">&larr; Volver al dashboard</a>

    <h2>Alta de nuevo contenido</h2>

    <% if (!mensaje.equals("")) { %>
        <div class="alert alert-info mt-3"><%= mensaje %></div>
    <% } %>

    <form method="post" class="mt-3">
        <div class="mb-3">
            <label class="form-label">Nombre / Título *</label>
            <input type="text" name="nombre" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Descripción *</label>
            <textarea name="descripcion" class="form-control" rows="4" required></textarea>
        </div>
        <div class="mb-3">
            <label class="form-label">Tipo *</label>
            <select name="tipo" class="form-select" required>
                <option value="CURSO">Curso</option>
                <option value="TIP">Tip</option>
                <option value="CONSEJO">Consejo</option>
            </select>
        </div>
        <div class="mb-3">
            <label class="form-label">Nombre de la imagen *</label>
            <input type="text" name="imagen" class="form-control"
                   placeholder="ej: curso1.jpeg" required>
            <small class="text-muted">
                La imagen debe estar en la carpeta <strong>img/</strong> del proyecto.
            </small>
        </div>
        <button type="submit" class="btn btn-success">Guardar</button>
    </form>
</div>
</body>
</html>
