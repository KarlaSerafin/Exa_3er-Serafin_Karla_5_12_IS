<%-- eliminarContenido.jsp --%>
<%@ page import="java.sql.*" %>
<%@ include file="conexion.jsp" %>

<%
    // Verificar que haya sesión de administrador
    String usuarioSession = (String) session.getAttribute("usuario");
    if (usuarioSession == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String idParam = request.getParameter("id");
    String mensaje = "";

    if (idParam != null) {
        try {
            int id = Integer.parseInt(idParam);

            String sql = "DELETE FROM tcontenidos WHERE id = ?";
            PreparedStatement ps = cn.prepareStatement(sql);
            ps.setInt(1, id);
            int filas = ps.executeUpdate();
            ps.close();
            cn.close();

            if (filas > 0) {
                mensaje = "Contenido eliminado correctamente.";
            } else {
                mensaje = "No se encontró el contenido a eliminar.";
            }

        } catch (Exception e) {
            mensaje = "Error al eliminar: " + e.getMessage();
        }
    } else {
        mensaje = "ID de contenido no especificado.";
    }
%>

<script>
    alert('<%= mensaje %>');
    window.location = 'listaContenidos.jsp';
</script>
