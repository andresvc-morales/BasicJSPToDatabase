<%-- 
    Document   : list
    Created on : Oct 7, 2025, 1:26:50 AM
    Author     : andres
--%>
<%@ page import="java.sql.*" %>
<%@ page import="pack.connection.app.ConnectionDatabase" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
          <style>
            table {
                font-family: arial, sans-serif;
                border-collapse: collapse;
                width: 100%;
            }

            td, th {
                border: 1px solid #dddddd;
                text-align: left;
                padding: 8px;
            }

            tr:nth-child(even) {
                background-color: #dddddd;
            }
        </style>
    </head>
    <body>
        <%
            ConnectionDatabase database = new ConnectionDatabase();
            ResultSet resultset = database.GetProducts();
        %>

        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Price</th>
                <th>Stock</th>
            </tr>
            <%while (resultset.next()) {%>
            <tr>
                <td><%=resultset.getInt("id")%></td>
                <td><%=resultset.getString("name")%></td>
                <td><%=resultset.getDouble("price")%></td>
                <td><%=resultset.getInt("stock")%></td>
            </tr>  
            <%}%>
        </table>
    </body>
</html>
