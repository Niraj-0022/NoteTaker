<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>NoteTaker : Home</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome (for icons) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>

    <!-- Shared navbar -->
    <%@ include file="navbar.jsp" %>

    <div class="container">
        <div class="row">
            <div class="col-12 text-center">
                <img class="img-fluid mt-4"
			     src="${pageContext.request.contextPath}/img/notes.png"
			     alt="NoteTaker logo"
			     style="max-width:250px;">

                <h1 class="mt-3">Start Taking Your Notes</h1>
                <p class="text-muted">Save your important notes at one place. Add, view, edit and delete them anytime.</p>

                <a href="add_notes.jsp" class="btn btn-primary mt-2">
                    <i class="fa-solid fa-plus"></i> Start Here
                </a>
            </div>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>