<%-- 
    Document   : register
    Created on : Oct 6, 2025, 2:56:03?PM
    Author     : andres
--%>

<%@ page import="java.sql.*" %>
<%@ page import="pack.connection.app.ConnectionDatabase" %>

<%
    String productName = request.getParameter("productName");
    Double productPrice = Double.parseDouble(request.getParameter("productPrice"));
    Integer productStock = Integer.parseInt(request.getParameter("productStock"));
    
    ConnectionDatabase database = new ConnectionDatabase();
    
    database.insertProduct(productName,productPrice, productStock);
    
    RequestDispatcher rd = request.getRequestDispatcher("list.jsp");
    rd.forward(request, response);
%>
    