<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Update User</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>
<div class="container">
    <h1>Update User</h1>
    <p class="note">NOTE: You can't update the email address.</p>

    <form action="userAdmin" method="post" class="form-box">
        <input type="hidden" name="action" value="update_user">   
        <input type="hidden" name="email" value="${user.email}">     

        <div class="form-group">
            <label>Email:</label>
            <input type="email" value="${user.email}" readonly>
        </div>

        <div class="form-group">
            <label>First Name:</label>
            <input type="text" name="firstName" value="${user.firstName}" required>
        </div>

        <div class="form-group">
            <label>Last Name:</label>
            <input type="text" name="lastName" value="${user.lastName}" required>
        </div>

        <div class="form-actions">
            <input type="submit" value="Update" class="btn">
            <a href="userAdmin?action=display_users" class="btn btn-secondary">Cancel</a>
        </div>
    </form>
</div>
</body>
</html>
