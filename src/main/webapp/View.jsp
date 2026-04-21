<%--
  @author Cesar Marquez
  @since April 26, 2026
--%>
<%@ page import="com.example.backend.programLogic" %>
<%@ page import="entity.Userlist" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%
  //calling my java code AKA backend
   programLogic programLogic = new programLogic();
   List<Userlist> showList = programLogic.view();
%>
<html>
<head>
  <title>Module 6 Assignment</title>
  <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
<h1><%= "View Page" %></h1>
</h1>
<a href="index.jsp"> Back to Menu</a>

<h3><%= "To do list" %></h3>


<table class ="modifyTable">
  <tr>
    <th>ID</th>
    <th>Item</th>
  </tr>

  <% for(Userlist data : showList) { %>
    <tr>
      <td>
        <%= data.getId() %>
      </td>
      <td>
        <%= data.getItem() %>
      </td>
    </tr>
  <% } %>

</table>

</body>
</html>