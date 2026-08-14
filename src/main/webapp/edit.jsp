<%@page import="com.entities.Note"%>
<%@page import="helper.FactoryProvider"%>
<%@page import="org.hibernate.Session"%>
<%@page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Note</title>

<!-- Bootstrap CSS -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

</head>
<body>

<%@include file="navbar.jsp"%>

<div class="container">

    <h1 class="text-center mt-4">Edit Your Note</h1>

    <%
        int noteId = Integer.parseInt(request.getParameter("note_id"));

        Session s = FactoryProvider.getFactory().openSession();

        Note note = s.get(Note.class, noteId);
    %>

    <form action="${pageContext.request.contextPath}/UpdateServlet" method="post">

        <!-- Hidden field -->
        <input type="hidden" name="note_id" value="<%=note.getId()%>">

        <div class="mb-3">
            <label class="form-label"><b>Note Title</b></label>

            <input
                type="text"
                name="title"
                class="form-control"
                value="<%=note.getTitle()%>"
                required>
        </div>

        <div class="mb-3">
            <label class="form-label"><b>Note Content</b></label>

            <textarea
                name="content"
                rows="8"
                class="form-control"
                required><%=note.getContent()%></textarea>
        </div>

        <div class="text-center">

            <button type="submit" class="btn btn-success">
                Update Note
            </button>

            <a href="all_notes.jsp" class="btn btn-secondary">
                Cancel
            </a>

        </div>

    </form>

    <%
        s.close();
    %>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>