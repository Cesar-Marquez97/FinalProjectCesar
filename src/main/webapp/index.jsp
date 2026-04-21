<%--
  @author Cesar Marquez
  @since April 26, 2026
--%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Module 6 Assignment</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
<h1><%= "To do List Web UI" %>
</h1>
<h1><%= "Menu" %></h1>
<h3><%= "Please Select Action: " %></h3>
<%
    String userChoice = request.getParameter("userAction");

    if (userChoice != null) {

        if (userChoice.equals("add"))
        {
            response.sendRedirect("Adding.jsp");

        }
        else if (userChoice.equals("delete"))
        {
            response.sendRedirect("Deleting.jsp");

        }
        else if (userChoice.equals("view"))
        {
            response.sendRedirect("View.jsp");

        }
    }

%>

<form onsubmit="post">
    <table>
        <tbody>
        <tr>
            <td>
                <input type="radio" name="userAction" value="add" checked/>Add to-do item<br>
                <input type="radio" name="userAction" value="delete"/>Delete to-do item<br>
                <input type="radio" name="userAction" value="view"/>View to-do item<br>
            </td>
        </tr>
        </tbody>
    </table>
    <br>
    <input type="submit" value="Submit" name="submit">
</form>

</body>
</html>