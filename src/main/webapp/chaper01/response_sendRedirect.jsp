<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.net.URLEncoder" %>
<%
    request.setCharacterEncoding("UTF-8");
    String username = request.getParameter("username");

    if (username == null || username.trim().isEmpty()) {
        response.sendRedirect("03_Page_Control.jsp");
        return;
    }

    String encoded = URLEncoder.encode(username, "UTF-8");
    response.sendRedirect("forward_action.jsp?username=" + encoded);
%>