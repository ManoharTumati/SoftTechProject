<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>SoftTech Solutions</title>
    <style>
		*{
		    margin:0;
		    padding:0;
		    box-sizing:border-box;
		    font-family:'Segoe UI',sans-serif;
		}

		body{
		    background-image: linear-gradient(120deg, #89f7fe, #66a6ff);
		    background-size:cover;
		    background-position:center;
		    background-repeat:no-repeat;
		    min-height:100vh;
		    padding-top:150px;
		    transition:all 0.5s ease-in-out;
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
		    background:rgba(0,0,0,0.35);
		    backdrop-filter:blur(10px);
		    z-index:1000;
		    transition:0.3s;
		}

		.welcome-bar:hover{
		    color:#ffe082;
			color:rgb(0, 255, 64);
		    letter-spacing:2px;
		}

		/* Navbar */
		nav{
		    position:fixed;
		    top:65px;
		    width:100%;
		    display:flex;
		    justify-content:center;
		    gap:30px;
		    padding:15px 0;
		    background:rgba(0,0,0,0.3);
		    backdrop-filter:blur(8px);
		}

		nav a{
		    color:white;
		    text-decoration:none;
		    font-weight:600;
		    font-size:18px;
		    padding:8px 16px;
		    border-radius:20px;
		    transition:all 0.3s ease;
		}

		nav a:hover{
		    background:linear-gradient(45deg,#43cea2,#185a9d);
		    transform:translateY(-2px);
		    box-shadow:0 4px 12px rgba(0,0,0,0.25);
		}

		/* Form */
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
		    border: 1px solid #bbb;
		    border-radius: 6px;
		    transition:0.3s;
		}

		input:focus,
		select:focus,
		textarea:focus{
		    border-color:#5f9cff;
		    box-shadow:0 0 5px rgba(95,156,255,0.4);
		    outline:none;
		}

		.gender,
		.category {
		    display: flex;
		    justify-content: space-evenly;
		}

		.gender label,
		.category label {
		    font-weight: normal;
		}

		/* Button */
		button {
		    margin-top: 20px;
		    padding: 12px;
		    background: linear-gradient(45deg,#667eea,#43cea2);
		    color: white;
		    border: none;
		    border-radius: 25px;
		    font-size: 16px;
		    cursor: pointer;
		    transition:all 0.3s ease;
		}

		button:hover {
		    transform:translateY(-2px);
		    box-shadow:0 6px 14px rgba(0,0,0,0.25);
		}

		/* Content */
		.home-content {
		    text-align: center;
		    font-size: 24px;
		    font-weight: bold;
		    color: #2f3e46;
		}

		/* Container */
		.container{
		    max-width:700px;
		    margin:40px auto;
		    background:rgba(255,255,255,0.8);
		    padding:30px;
		    border-radius:18px;
		    border:1px solid rgba(255,255,255,0.5);
		    backdrop-filter:blur(6px);
		    box-shadow:0 8px 25px rgba(0,0,0,0.15);
		    animation:fadeIn 0.6s ease;
		}

		/* Table */
		table{
		    width:100%;
		    border-collapse:collapse;
		    margin-top:20px;
		    border-radius:10px;
		    overflow:hidden;
		}

		/* Header */
		th{
		    background:linear-gradient(45deg,#36d1dc,#5b86e5);
		    color:white;
		    padding:12px;
		    font-size:15px;
		}

		/* Cells */
		td{
		    padding:12px;
		    text-align:center;
		    background:rgba(255,255,255,0.9);
		    transition:0.25s;
		}

		/* Row Hover */
		tr:hover td{
		    background:#eef6ff;
		}

		/* Links */
		td a{
		    text-decoration:none;
		    font-weight:bold;
		    padding:6px 12px;
		    border-radius:12px;
		    transition:0.3s;
		}

		/* Edit */
		td a[href*="edit"]{
		    background:#2ecc71;
		    color:white;
		}

		td a[href*="edit"]:hover{
		    background:#1e8449;
		}

		/* Delete */
		td a[href*="delete"]{
		    background:#ff6b6b;
		    color:white;
		}

		td a[href*="delete"]:hover{
		    background:#c0392b;
		}

		/* Animation */
		@keyframes fadeIn{
		    from{
		        opacity:0;
		        transform:translateY(15px);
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
		        gap:15px;
		    }
		}

    </style>
</head>

<body>
	<div class="welcome-bar" >
	        <h3>Welcome To SoftTech Solutions...</h3>
	    </div>

	<nav>
	        <a href="index.jsp">Home</a>
	        <a href="HrRegister.jsp">HR Registration</a>
	        <a href="HrLogin.jsp">HR Login</a> 

	        <a href="aboutus.jsp">About Us</a> 
	        <a href="contactus.jsp">Contact Us</a>
	    </nav>

    <div id="home" class="container">
		<form action = 'saveHr'>
            <h1 style="text-align: center;">HR Registration Page</h1>
            
            <% if(request.getAttribute("status") != null){ %>
            		<h1 style="text-align: center;"><%=request.getAttribute("status")%> </h1>
            <%} %>
            <label for="name">Name</label>
            <input type="text" name="name" required />

            <label for="email">Email</label>
            <input type="text" name="email" required />

            <label for="password">Password</label>
            <input type="password" name="password" required />

            <label for="age">Enter Age</label>
            <input type="text" name="age" required />


			<label>Gender</label>
            <div class="gender">
                <label><input type="radio" name="gender" value="male" required /> Male</label>
                <label><input type="radio" name="gender" value="female" required /> Female</label>
                <label><input type="radio" name="gender" value="others" required /> Other</label>
            </div>

            <label for="mobile">Mobile</label>
            <input type="text" name="mobile" pattern="[0-9]{10}" required />


            <label for="department">Department</label>
            <input type="text" name="department" required />
			
			<label for="salary">Salary</label>
			<input type="number" name="salary" required />
            

            <label for="address">Address</label>
            <textarea name="address" rows="3" required></textarea>

            <button type="submit">Register</button>
        </form>
    </div>

    

</body>

</html>