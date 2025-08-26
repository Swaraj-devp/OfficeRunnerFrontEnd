<%@ tag language="java" pageEncoding="UTF-8" %>
<%@ attribute name="value" required="true" type="java.time.LocalDate" %>
<%@ attribute name="pattern" required="true" type="java.lang.String" %>

<%
    java.time.format.DateTimeFormatter formatter = java.time.format.DateTimeFormatter.ofPattern(pattern);
    out.print(value.format(formatter));
%>
