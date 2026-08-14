<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">

        <!-- Brand -->
        <a class="navbar-brand" href="index.jsp">
            <i class="fa-solid fa-note-sticky"></i> NoteTaker
        </a>

        <!-- Toggler for mobile -->
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarNav" aria-controls="navbarNav"
                aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Nav links -->
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="nav-link" href="index.jsp">
                        <i class="fa-solid fa-house"></i> Home
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="add_notes.jsp">
                        <i class="fa-solid fa-plus"></i> Add Notes
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="all_notes.jsp">
                        <i class="fa-solid fa-book"></i> View Notes
                    </a>
                </li>
            </ul>
        </div>

    </div>
</nav>