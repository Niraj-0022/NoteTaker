<%@page import="java.util.List"%>
<%@page import="org.hibernate.Session"%>
<%@page import="org.hibernate.query.Query"%>
<%@page import="com.entities.Note"%>
<%@page import="helper.FactoryProvider"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Notes</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

</head>
<body>

<%@include file="navbar.jsp"%>

<div class="container">

    <h1 class="text-center mt-3">All Notes</h1>

    <%
        Session s = FactoryProvider.getFactory().openSession();

        Query<Note> q = s.createQuery("from Note", Note.class);

        List<Note> list = q.list();

        for(Note note : list){
    %>

    <div class="card mt-3">

        <div class="card-body">

            <h3><%=note.getTitle()%></h3>

            <p><%=note.getContent()%></p>

            <p class="text-primary">
                <%=note.getAddedDate()%>
            </p>

            <a href="DeleteServlet?note_id=<%=note.getId()%>"
               class="btn btn-danger">
                Delete
            </a>

            <a href="edit.jsp?note_id=<%=note.getId()%>"
               class="btn btn-primary">
                Update
            </a>

        </div>

    </div>

    <%
        }
        s.close();
    %>

</div>

</body>
</html>