<%@ page import="java.util.*"%>
<%@ page import="java.sql.*"%>
<%@ include file="Connection.jsp"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Payment Page</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            color: black;
            background-image: url('../gallery/2.jpg');
            background-size: cover;
            background-repeat: no-repeat;
        }
        .container {
            max-width: 400px;
            margin: 50px auto;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            background-color: rgba(255, 255, 255, 0.8); /* Added background color with opacity */
        }
        input[type="text"], input[type="number"], input[type="month"] {
            width: 100%;
            padding: 10px;
            margin: 5px 0;
            border: 1px solid #ccc;
            border-radius: 3px;
        }
        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            margin: 8px 0;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            width: 100%;
        }
        button:hover {
            opacity: 0.8;
        }
        .error {
            color: red;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Payment Details</h2>
    
    <%-- Retrieve and display the sample ID --%>
    <p>Your Sample ID: <%= request.getParameter("sampleId") %></p>
    
    <form id="paymentForm" method="post" action="./processTest.jsp" onsubmit="return validateForm()">
        <label for="cardNumber">Card Number:</label>
        <input type="number" id="cardNumber" name="cardNumber" placeholder="Enter card number" required><br>
		<input type = "text" name="test_type" value="<%= request.getParameter("test_type") %>" hidden>
		<input type = "text" name="sample_id" value="<%= request.getParameter("sampleId") %>" hidden>
        <label for="cvv">CVV:</label>
        <input type="number" id="cvv" name="cvv" placeholder="Enter CVV" required><br>
        
        <label for="expiryDate">Expiry Date:</label>
        <input type="month" id="expiryDate" name="expiryDate" required><br>
        
        <button type="submit">Pay Now</button>
    </form>
    
    <a class="btn btn-primary" href="./userhome.jsp">Home</a>
</div>

<script>
function validateForm() {
    var cardNumber = document.getElementById("cardNumber").value;
    var cvv = document.getElementById("cvv").value;
    var expiryDate = new Date(document.getElementById("expiryDate").value);

    if (!/^\d{12}$/.test(cardNumber)) {
        alert("Card number must be 12 digits.");
        return false;
    }

    if (!/^\d{3}$/.test(cvv)) {
        alert("CVV must be 3 digits.");
        return false;
    }

    var currentDate = new Date();
    if (expiryDate <= currentDate) {
        alert("Expiry date must be in the future.");
        return false;
    }

    return true;
}
</script>

</body>
</html>
