<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>

		<%
		String user_id=request.getParameter("user_id");
		String email_id=request.getParameter("email_id");
		String password=request.getParameter("password");
		try
		{
            
		oracle.jdbc.driver.OracleDriver d=new oracle.jdbc.driver.OracleDriver();
		DriverManager.registerDriver(d);
		Connection con=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","praveen","4189");
			Statement statement = con.createStatement();
			String command = "insert into project(user_id,email_id,password)values('"+user_id+"','"+email_id+"','"+password+"')";
               			statement.executeUpdate(command);
			//out.println("Data is successfully inserted!");
		
		
		}
		catch(Exception e)
		{
		System.out.print(e);
		e.printStackTrace();
		}
		%>
		<!DOCTYPE html>
<html>
<head>
  <title>Sign up Page</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background-image: url("https://res.cloudinary.com/dirp0dvkg/image/upload/v1685203833/soc%20project/hermes-rivera-OX_en7CXMj4-unsplash_clbsen.jpg");
      background-size: cover;
      background-position: center;
      background-repeat: no-repeat;
    }
    
    .container {
      width: 300px;
      margin: 0 auto;
      margin-top: 100px;
      background-color: rgba(255, 255, 255, 0.8);
      padding: 20px;
      border-radius: 5px;
    }
    
    .form-group {
      margin-bottom: 15px;
    }
    
    .form-group label {
      display: block;
      margin-bottom: 5px;
    }
    
    .form-group input {
      width: 100%;
      padding: 5px;
    }
    
    .form-group input[type="submit"] {
      background-color: #4CAF50;
      color: white;
      cursor: pointer;
    }
  </style>
</head>
<body>
  <form method="post" action="datainsert.jsp">
  <div class="container">
    <form action="login.php" method="POST">
      <h1 style="color: blue;"><b>Your details are successfully Stored<br>
	    Click below to go for log in</b></h1>
      <button><a href="log in.html">Sign me up</button></a>
    </form>
  </div>
  </form>
</body>
</html>

    