<%@ page import="java.sql.*, java.util.*" %>
<%@ include file="Connection.jsp" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Profile</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
    href="https://fonts.googleapis.com/css2?family=Josefin+Sans:ital,wght@0,100..700;1,100..700&family=Major+Mono+Display&display=swap"
    rel="stylesheet">

<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
    rel="stylesheet"
    integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
    crossorigin="anonymous">
<style>
body {
    background: url("./gallery/1.jpg") no-repeat center center fixed;
    background-size: cover;
    font-family: "Josefin Sans", sans-serif;
    font-optical-sizing: auto;
    font-weight: normal;
    font-style: normal;
    margin: 0;
    padding-top: 56px;
}

.container {
    margin-top: 20px;
}

.profile-container {
    background-color: rgba(255, 255, 255, 0.8);
    border-radius: 10px;
    padding: 20px;
    margin: auto;
    max-width: 800px;
    text-align: center;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.5);
}

.profile-heading {
    font-size: 24px;
    font-weight: bold;
    margin-bottom: 20px;
}

.profile-content {
    font-size: 18px;
    margin-bottom: 20px;
}

.navbar {
    background-color: #e3f2fd;
}

.table-container {
    margin-top: 20px;
}

.table-container table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

.table-container th, .table-container td {
    padding: 12px;
    text-align: center;
    border: 1px solid #ddd;
}

.user-image {
    width: 100px;
    height: 100px;
    border-radius: 50%;
    object-fit: cover;
}
</style>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
	<header>
		<h1>Laboratory Management System</h1>
	</header>
<nav>
    <ul class="nav nav-tabs fixed-top" style="background-color: #e3f2fd;">
        <li class="nav-item"><a class="nav-link" href="./userhome.jsp">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="results.jsp">Results</a></li>
        <li class="nav-item"><a class="nav-link" href="test.jsp">Tests</a></li>
        <li class="nav-item"><a class="nav-link" href="profile.jsp">Profile</a></li>
        <li class="nav-item"><a class="nav-link" href="logout.jsp">Logout</a></li>
    </ul>
</nav>
    <div class="container-fluid">
        <div class="profile-container ">
            <div class="profile-heading">User Profile</div>
            <div class="table-container">
                <table class="table table-striped table-bordered">
                    <thead class="table-dark">
                        <tr>
                            <th>User Name</th>
                            <th>Email</th>
                            <th>Phone</th>
                            <th>Gender</th>
                            <th>Date of Birth</th>
                            <th>Profile Image</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            String email = (String) session.getAttribute("email");
                        ;
                            PreparedStatement pstmt = null;
                            ResultSet rs = null;

                            try {
                             
                              

                                // Query to retrieve user data
                                String sql = "SELECT user_name, email, phone, gender, dob, u_image FROM user WHERE email = ?";
                                pstmt = con.prepareStatement(sql);
                                pstmt.setString(1, email);
                                rs = pstmt.executeQuery();

                                if (rs.next()) {
                        %>
                        <tr>
                            <td><%= rs.getString("user_name") %></td>
                            <td><%= rs.getString("email") %></td>
                            <td><%= rs.getString("phone") %></td>
                            <td><%= rs.getString("gender") %></td>
                            <td><%= rs.getString("dob") %></td>
                            <td><img src="./gallery/<%= rs.getString("u_image") %>" alt="Profile Image" class="user-image"></td>
                        </tr>
                        
                
                        <% 
                        
                        
                                } else {
                        %>
                        <tr>
                            <td colspan="6">No user data found.</td>
                        </tr>
                        <% 
                                }
                            } catch (SQLException e) {
                                e.printStackTrace();
                        %>
                        <tr>
                            <td colspan="6">Error retrieving user data.</td>
                        </tr>
                        <% 
                            } finally {
                                // Close resources
                                if (rs != null) try { rs.close(); } catch (SQLException e) { /* ignored */ }
                                if (pstmt != null) try { pstmt.close(); } catch (SQLException e) { /* ignored */ }
                               
                            }
                        %>
                    </tbody>
                </table>
            </div>
               <div class="table-container">
                 <table class="table table-striped table-bordered">
                    <thead class="table-dark">
                        <tr>
                            <th>Sample ID</th>
                          	<th>Test type</th>
                        </tr>
                    </thead>
                         <tbody>
                        <% 
                        PreparedStatement pstmt1 = null;
                            ResultSet rs1 = null;

                            try {
                             
                              

                                // Query to retrieve user data
                                String sql = "SELECT sample_id,test_type from sample where email= ?";
                                pstmt1 = con.prepareStatement(sql);
                                pstmt1.setString(1, email);
                                rs1 = pstmt1.executeQuery();

                                while (rs1.next()) {
                        %>
                        <tr>
                            <td><%= rs1.getString("sample_id") %></td>
                            
                            <td><%= rs1.getString("test_type") %></td>
                        </tr>
                         <% 
                                }
                            } catch (SQLException e) {
                                e.printStackTrace();
                        %>
                        <tr>
                            <td colspan="6">Error retrieving user data.</td>
                        </tr>
                        <% 
                            } finally {
                                // Close resources
                                if (rs1 != null) try { rs1.close(); } catch (SQLException e) { /* ignored */ }
                                if (pstmt1 != null) try { pstmt1.close(); } catch (SQLException e) { /* ignored */ }
                                if (con != null) try { con.close(); } catch (SQLException e) { /* ignored */ }
                            }
                        %>
                        </tbody>
                        </table>
                        </div>
            
        </div>
    </div>

    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
        crossorigin="anonymous"></script>
    <script
        src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"
        integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r"
        crossorigin="anonymous"></script>
    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js"
        integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy"
        crossorigin="anonymous"></script>
</body>
</html>
