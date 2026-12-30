
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Login Page | Student Portal</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

<style>
    body {
        background: linear-gradient(135deg, #f5f7fa, #e8eef7);
        min-height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
        font-family: 'Poppins', sans-serif;
        padding: 20px;
    }

    .login-container {
        width: 100%;
        max-width: 400px;
        background-color: #ffffff;
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        padding: 40px 35px;
    }

    .login-title {
        text-align: center;
        font-weight: 600;
        font-size: 1.8rem;
        color: #333333;
        margin-bottom: 25px;
    }

    .form-label {
        font-weight: 500;
        color: #444;
    }

    .form-control {
        border-radius: 8px;
        border: 1px solid #ccc;
        padding: 10px 12px;
    }

    .form-control:focus {
        border-color: #007bff;
        box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.15);
    }

    .btn-primary {
        width: 100%;
        border-radius: 8px;
        background-color: #007bff;
        border: none;
        font-weight: 500;
        padding: 10px;
        transition: 0.3s ease;
    }

    .btn-primary:hover {
        background-color: #0056d2;
    }

    .links {
        text-align: center;
        margin-top: 15px;
        font-size: 0.9rem;
    }

    .links a {
        color: #007bff;
        text-decoration: none;
        margin: 0 5px;
    }

    .links a:hover {
        text-decoration: underline;
    }

    .alert {
        padding: 8px;
        font-size: 0.9rem;
        text-align: center;
    }

    @media (max-width: 480px) {
        .login-container {
            padding: 30px 22px;
        }

        .login-title {
            font-size: 1.5rem;
        }
    }
</style>
</head>

<body>

<div class="login-container">

    <div class="login-title">User Login</div>

    <!-- Success Message -->
    <% if (request.getAttribute("success") != null) { %>
        <div class="alert alert-success" role="alert">
            <%= org.apache.taglibs.standard.functions.Functions.escapeXml(
                String.valueOf(request.getAttribute("success"))) %>
        </div>
    <% } %>

    <!-- Error Message -->
    <% if (request.getAttribute("error") != null) { %>
        <div class="alert alert-danger" role="alert">
            <%= org.apache.taglibs.standard.functions.Functions.escapeXml(
                String.valueOf(request.getAttribute("error"))) %>
        </div>
    <% } %>

    <!-- Login Form -->
    <form action="login" method="post">

        <div class="mb-3">
            <label for="exampleInputEmail1" class="form-label">
                Email address
            </label>

            <input
                name="email"
                type="email"
                class="form-control"
                id="exampleInputEmail1"
                autocomplete="username"
                required
            >

            <div class="form-text">
                We'll never share your email with anyone else.
            </div>
        </div>

        <div class="mb-3">
            <label for="exampleInputPassword1" class="form-label">
                Password
            </label>

            <input
                name="password"
                type="password"
                class="form-control"
                id="exampleInputPassword1"
                autocomplete="current-password"
                required
            >
        </div>

        <button type="submit" class="btn btn-primary">
            Login
        </button>

        <div class="links">
            <a href="signup.jsp">Create Account</a>
            |
            <a href="forgotpassword.jsp">Forgot Password?</a>
        </div>

    </form>

</div>

</body>
</html>
