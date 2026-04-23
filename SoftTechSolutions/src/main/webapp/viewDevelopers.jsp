<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SoftTech Developers</title>
    <style>
              
					  *{
			margin:0;
			padding:0;
			box-sizing:border-box;
			font-family:'Segoe UI',sans-serif;
			}
			
			body{
				background-image: url(https://images.unsplash.com/photo-1543269865-cbf427effbad);
			background-size:cover;
			background-position:center;
			background-repeat:no-repeat;
			min-height:100vh;
			padding-top:150px;
			transition:background-image 0.6s ease-in-out;
			}
			
			/* Welcome Bar */
			.welcome-bar{
			position:fixed;
			top:0;
			width:100%;
			text-align:center;
			padding:15px 0;
			font-size:26px;
			font-weight:bold;
			color:white;
			letter-spacing:1px;
			background:rgba(0,0,0,0.4);
			backdrop-filter:blur(8px);
			z-index:1000;
			transition:0.3s;
			}
			
			.welcome-bar:hover{
			color:#ffd700;
			transform:scale(1.03);
			}
			
			/* Navbar */
			
			nav{
			position:fixed;
			top:65px;
			width:100%;
			display:flex;
			justify-content:center;
			gap:40px;
			padding:15px 0;
			background:rgba(0,0,0,0.4);
			backdrop-filter:blur(6px);
			}
			
			nav a{
			color:white;
			text-decoration:none;
			font-weight:600;
			font-size:18px;
			padding:8px 14px;
			border-radius:20px;
			transition:all 0.3s ease;
			}
			
			nav a:hover{
			background:#00aaff;
			color:white;
			transform:translateY(-3px);
			box-shadow:0 4px 10px rgba(0,0,0,0.3);
			}
			
			/* Container */
			
			.container{
			max-width:1100px;
			margin:40px auto;
			background:rgba(255,255,255,0.75);
			padding:30px;
			border-radius:20px;
			border:1px solid rgba(255,255,255,0.4);
			backdrop-filter:blur(-10px);
			box-shadow:0 8px 30px rgba(0,0,0,0.2);
			animation:fadeIn 0.8s ease;
			}
			
			/* Table Styling */
			
			table{
			width:100%;
			border-collapse:collapse;
			margin-top:20px;
			border-radius:10px;
			overflow:hidden;
			}
			
			/* Table Header */
			
			th{
			background:linear-gradient(45deg,#0077b6,#00b4d8);
			color:white;
			padding:12px;
			font-size:15px;
			letter-spacing:0.5px;
			}
			
			/* Table Cells */
			
			td{
			padding:12px;
			text-align:center;
			background:rgba(255,255,255,0.85);
			transition:0.3s;
			}
			
			/* Row Hover Effect */
			
			tr:hover td{
			background:#e6f7ff;
			transform:scale(1.01);
			}
			
			/* Links inside table */
			
			td a{
			text-decoration:none;
			font-weight:bold;
			padding:6px 12px;
			border-radius:15px;
			transition:0.3s;
			}
			
			/* Edit Button */
			
			td a[href*="edit"]{
			background:#4CAF50;
			color:white;
			}
			
			td a[href*="edit"]:hover{
			background:#2e7d32;
			transform:scale(1.1);
			}
			
			/* Delete Button */
			
			td a[href*="delete"]{
			background:#e63946;
			color:white;
			}
			
			td a[href*="delete"]:hover{
			background:#b71c1c;
			transform:scale(1.1);
			}
			
			/* Animation */
			
			@keyframes fadeIn{
			from{
			opacity:0;
			transform:translateY(20px);
			}
			to{
			opacity:1;
			transform:translateY(0);
			}
			}
			
			/* Responsive */
			
			@media(max-width:900px){
			
			table{
			font-size:13px;
			}
			
			nav{
			gap:20px;
			}
			
			}

        
    </style>
</head>

<body>
	
	<% 
			String email = (String)session.getAttribute("email");
			if(email == null){
				response.sendRedirect("login.jsp");
			}
		%>
    <div class="welcome-bar" >
        <h3>Welcome to SoftTech Solutions..</h3>
    </div>

    <nav>
		<a href="Manager.jsp">Home</a>
        <a href="findAll">View Developers</a>
        <a href="searchDeveloper.jsp">Search Developer</a>
        <a href="managerProfile">View Profile</a>
        <a href="logout">Logout</a>
    </nav>

    <div id="home" class="container">
        <h2>Developers List </h2>
        <table border='1'>
        		  <tr>
					
        		  	<th>Id</th>
        		  	<th>Email</th>
        		  	<th>Name</th>
        		  	<th>Age</th>
        		  	<th>Gender</th>
        		  	<th>Mobile</th>
        		  	<th>Department</th>
        		  	<th>Salary</th>
        		  	<th>Address</th>
        		  	<th>Edit</th>
        		  	<th>Delete</th>
        		  </tr>	
        		  <c:forEach items="${empList}" var="student">
        		  		<tr>
							
        		  			<td>${student.id}</td>
        		  			<td>${student.email}</td>
        		  			<td>${student.name}</td>
        		  			<td>${student.age}</td>
        		  			<td>${student.gender}</td>
        		  			<td>${student.mobile}</td>
        		  			<td>${student.department}</td>
        		  			<td>${student.salary}</td>
        		  			<td>${student.address}</td>
        		  			<td>
        		  				<a href = 'editDeveloper.jsp?id=${student.id}&email=${student.email}&name=${student.name}&age=${student.age}&mobile=${student.mobile}&department=${student.department}&salary=${student.salary}&address=${student.address}'>Edit</a>
        		  			</td>
        		  			<td>
        		  				<a href = 'delete?id=${student.id}'>Delete</a>
        		  			</td>
        		  		</tr>
        		  </c:forEach>																														
        </table>
    </div>
    


</body>

</html>