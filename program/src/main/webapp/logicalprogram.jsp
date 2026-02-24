<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <style>
body{
    margin:0;
    padding:0;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #4e73df, #1cc88a);
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.container{
    background:white;
    padding:40px;
    border-radius:12px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
    text-align:center;
    width:320px;
}

h2{
    margin-bottom:20px;
    color:#333;
}

input[type="number"]{
    width:90%;
    padding:10px;
    margin:10px 0;
    border-radius:6px;
    border:1px solid #ccc;
    font-size:16px;
}

input[type="submit"]{
    width:100%;
    padding:10px;
    border:none;
    border-radius:6px;
    background:#4e73df;
    color:white;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

input[type="submit"]:hover{
    background:#2e59d9;
}

.result{
    margin-top:15px;
    font-size:18px;
    font-weight:bold;
    color:#1cc88a;
}
</style>

</head>
<body>

<div class="container">
    
<form name = "logicalprogram.jsp" method="get">
Enter Data : <input type="number" name="n1"/>
<br> 
<input type="submit" value="Square"/>
</form>
</html>

<%
try
{
	int a = Integer.parseInt(request.getParameter("n1"));
	out.print(a*a);
}
catch(Exception e)
{
	out.print(e);
}
%>