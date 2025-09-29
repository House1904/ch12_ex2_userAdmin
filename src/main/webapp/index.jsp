<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>User Management</title>
    <link rel="stylesheet" href="styles/main.css" type="text/css"/>
</head>
<body>
<div class="container">
    <h1>Users Table</h1>

    <table>
      <thead>
        <tr>
          <th>First Name</th>
          <th>Last Name</th>
          <th>Email</th>
          <th colspan="2">Actions</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach var="user" items="${users}">
          <tr>
            <td class="highlight">${user.firstName}</td>
            <td>${user.lastName}</td>
            <td>${user.email}</td>
            <td>
              <a class="action-link" href="userAdmin?action=display_user&amp;email=${user.email}">
                Update
              </a>
            </td>
            <td>
              <a class="action-link" href="userAdmin?action=delete_user&amp;email=${user.email}">
                Delete
              </a>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>

    <div class="refresh">
        <a class="btn" href="userAdmin?action=display_users">Refresh</a>
    </div>
</div>
</body>
</html>
