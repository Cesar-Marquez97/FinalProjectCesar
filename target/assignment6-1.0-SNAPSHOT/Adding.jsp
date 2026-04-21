<%--
  @author Cesar Marquez
  @since April 26, 2026
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.backend.programLogic" %>
<%
  //calling my java code AKA backend
  programLogic programLogic = new programLogic();
  String submit = request.getParameter("submit");
  String sucess = "";
  String color = "";

  if(submit != null){

    String userInput = request.getParameter("addingItem");

    if(userInput == null || userInput.isEmpty())
    {
      color = "red";
      sucess = "Fail to be added";

    }
    else{

      programLogic.add(userInput);
      color = "green";
      sucess = "Successfully added";

    }
  }

%>
<html>
<head>
  <title>Add Page test 1</title>
  <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
<h1><%= "Adding page" %></h1>

<a href="index.jsp"> Back to Menu</a>

<h3><%= "Please add item to the list:" %></h3>
<form name ="addForm"  method="post">
  <table>
    <tbody>
    <tr>
      <label>
        <textarea rows="5" cols="50" name="addingItem" placeholder="Enter your to do item..."></textarea>
      </label>
    </tr>
    </tbody>
  </table>
  <br>
  <input type="submit" value="Submit" name = "submit">
  <input type="reset" value="reset" name = "reset">
</form>

<p style ="color: <%= color%>;">
  <%= sucess %>
</p>

</body>
</html>
