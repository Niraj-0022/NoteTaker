<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>NoteTaker : Add Note</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome (for icons) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>

    <!-- Shared navbar -->
    <%@ include file="navbar.jsp" %>

    <div class="container">
        <h1 class="text-center mt-4">Please fill your note details</h1>

        <form action="SaveNoteServlet" method="post">

            <!-- Note title -->
            <div class="form-group mt-3">
                <label for="title">Note Title</label>
                <input type="text"
                       class="form-control"
                       id="title"
                       name="title"
                       placeholder="Enter title here"
                       required />
            </div>

            <!-- Note content -->
            <div class="form-group mt-3">
                <label for="content">Note Content</label>
                <textarea class="form-control"
                          id="content"
                          name="content"
                          rows="8"
                          placeholder="Enter your content here"
                          required></textarea>
            </div>

            <div class="container text-center mt-3">
                <button type="submit" class="btn btn-primary">Add Note</button>
            </div>

        </form>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>