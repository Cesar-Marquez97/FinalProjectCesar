<%--
  @author Cesar Marquez
  @since April 26, 2026
--%>
<%@ page import="com.example.backend.programLogic" %>
<%@ page import="entity.Userlist" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%

  //calling my java code AKA backend
  programLogic programLogic = new programLogic();

  //calling the view method to display the to do list data
  List<Userlist> showList = programLogic.view();

  String submit = request.getParameter("submit");
  String sucess = "";
  String color = "";

  if(submit!= null){

    String userInput = request.getParameter("deletingItem");

    if(userInput == null || userInput.isEmpty())
    {
      color = "red";
      sucess = "Fail to delete";
    }
    else{

      int userId = Integer.parseInt(request.getParameter("deletingItem"));
      programLogic.delete(userId);

      color = "green";
      sucess = "Successfully deleted";
      showList = programLogic.view();

    }

  }

%>

<html>
<head>
  <title>Delete Page</title>
  <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
<h1><%= "Delete page" %></h1>

<a href="index.jsp"> Back to Menu</a>

<h3><%= "Please select which item do you want to delete:" %></h3>

<form name ="deleteForm"  method="post">

  <select name="deletingItem">

    <% for(Userlist data : showList) { %>
    <tr>
      <td>
        <option value="<%=data.getId()%>"><%=data.getItem()%></option>
      </td>
    </tr>
    <% } %>


  </select>
  <input type="submit" value="Delete" name = "submit">
</form>

<p style ="color: <%= color%>;">
  <%= sucess %>
</p>

</body>
</html>
