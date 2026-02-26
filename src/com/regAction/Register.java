package com.regAction;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

/**
 * Servlet implementation class Register
 */

@WebServlet("/register")
@MultipartConfig
public class Register extends HttpServlet {
    private static final long serialVersionUID = 1L;

    /**
     * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String dob = request.getParameter("dob");
        String gender = request.getParameter("gender");
        String email = request.getParameter("email");
        String phone = request.getParameter("number");
        String staffType = request.getParameter("staff_type");
        Part profilePicture = request.getPart("profile_picture");
        String imageFileName = Paths.get(profilePicture.getSubmittedFileName()).getFileName().toString();

        // Destination directory for storing images
        String uploadPath = "C:\\Users\\91800\\eclipse-workspace\\lab\\WebContent\\gallery\\";
        // Save the image file to the server
        try (InputStream input = profilePicture.getInputStream();
             FileOutputStream output = new FileOutputStream(new File(uploadPath + imageFileName))) {
            byte[] buffer = new byte[1024];
            int bytesRead;
            while ((bytesRead = input.read(buffer)) != -1) {
                output.write(buffer, 0, bytesRead);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("signup.jsp?error=Failed to upload image");
            return;
        }

        // Database connection and query execution
        Connection con = null;
        PreparedStatement ps = null;

        try {
            String url = "jdbc:mysql://localhost:3306/lab";
            String user = "root";
            String pass = "root";
            Class.forName("com.mysql.jdbc.Driver");

            con = DriverManager.getConnection(url, user, pass);

            String insertQuery;
            if (staffType == null || staffType.isEmpty()) {
                // Insert into user table
                insertQuery = "INSERT INTO user (user_name, email, password, phone, gender, dob, u_image) VALUES (?, ?, ?, ?, ?, ?, ?)";
                ps = con.prepareStatement(insertQuery);
                ps.setString(1, username);
                ps.setString(2, email);
                ps.setString(3, password);
                ps.setString(4, phone);
                ps.setString(5, gender);
                ps.setString(6, dob);
                ps.setString(7, imageFileName);
            } else {
                // Insert into staff table
                insertQuery = "INSERT INTO staff (staff_name, email, password, phone, gender, dob, s_image, staff_type) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
                ps = con.prepareStatement(insertQuery);
                ps.setString(1, username);
                ps.setString(2, email);
                ps.setString(3, password);
                ps.setString(4, phone);
                ps.setString(5, gender);
                ps.setString(6, dob);
                ps.setString(7, imageFileName);
                ps.setString(8, staffType);
            }

            // Execute the insert statement
            int rowsAffected = ps.executeUpdate();
            if (rowsAffected > 0) {
                request.setAttribute("successMessage", "Registration successful!");
            } else {
                request.setAttribute("errorMessage", "Failed to register user/staff.");
            }
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        } finally {
            // Close resources
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
