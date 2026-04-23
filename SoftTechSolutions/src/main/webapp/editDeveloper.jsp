<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Modify Developer</title>
    <style>
						  *{
			margin:0;
			padding:0;
			box-sizing:border-box;
			font-family:'Segoe UI',sans-serif;
			}
			
			body
			{
			background-image : url(https://images.unsplash.com/photo-1522202176988-66273c2fd55f);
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
			
			form {
            display: flex;
            flex-direction: column;
            }

            label {
              margin-top: 12px;
              font-weight: bold;
            }

	        input,
	        select,
	        textarea {
	            padding: 10px;
	            margin-top: 5px;
	            border: 1px solid #aaa;
	            border-radius: 5px;
	        }
	
	        .gender {
	            display: flex;
	            justify-content: space-evenly;
	            
	        }
	
	        .gender label {
	            font-weight: normal;
	        }
	
	
	        .category {
	            display: flex;
	            justify-content: space-evenly;
	            
	        }
	
	        .category label {
	            font-weight: normal;
	        }
	
	        button {
	            margin-top: 20px;
	            padding: 12px;
	            background-color: lightblue;
	            color: white;
	            border: none;
	            border-radius: 25px;
	            font-size: 16px;
	            cursor: pointer;
	            transition: background-color 0.3s ease;
	        }
	
	        button:hover {
	            background-color: #005f9e;
	        }
	
	        .home-content {
	            text-align: center;
	            font-size: 24px;
	            font-weight: bold;
	            color: darkslategray;
	        }
			
			
			
			/* Container */
			
			.container{
			max-width:700px;
			margin:40px auto;
			background:rgba(255,255,255,0.75);
			padding:30px;
			border-radius:20px;
			border:1px solid rgba(255,255,255,0.4);
			backdrop-filter:blur(-7px);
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
        
        <form action = 'editDev'>
            <h1 style="text-align: center;">Edit Developer Here</h1>
            
            <% if(request.getAttribute("status") != null){ %>
            		<h1 style="text-align: center;"><%=request.getAttribute("status")%> </h1>
            <%} %>
			
			<label for="id">Id</label>
            <input type="text" name="id" value = '<%=request.getParameter("id") %>' readonly/>
						
            <label for="name">Name</label>
            <input type="text" name="name" value = '<%=request.getParameter("name") %>' required />

            <label for="email">Email</label>
            <input type="text" name="email" value = '<%=request.getParameter("email") %>' readonly/>

            <label for="age">Enter Age</label>
            <input type="text" name="age" value = '<%=request.getParameter("age") %>' required />


			<label>Gender</label>
            <div class="gender">
                <label><input type="radio" name="gender" value="male" required /> Male</label>
                <label><input type="radio" name="gender" value="female" required /> Female</label>
                <label><input type="radio" name="gender" value="others" required /> Others</label>
            </div>

            <label for="mobile">Mobile</label>
            <input type="text" name="mobile" value = '<%=request.getParameter("mobile") %>' pattern="[0-9]{10}" required />


            <label for="department">Department</label>
            <input type="text" name="department" value = '<%=request.getParameter("department") %>' required />

			<label for="salary">Salary</label>
			<input type="number" name="salary" value = '<%=request.getParameter("salary") %>' required />

			
            <label for="address">Address</label>
            <textarea name="address" rows="3" required> <%=request.getParameter("address") %> </textarea>

            <button type="submit">Update</button>
        </form>
        
    </div>

</body>

</html>