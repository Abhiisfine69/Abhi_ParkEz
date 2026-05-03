<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register - ParkEZz</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/register.css">
</head>
<body>

<div class="register-wrapper">
    <div class="register-box">
        <div class="register-header">
            <div class="header-text">
                <h2>Register Your Vehicle</h2>
                <p class="register-sub">Personal and vehicle Information</p>
            </div>
           
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="error-msg">${error}</div>
        <% } %>

        <form action="${pageContext.request.contextPath}/user/register" method="post">
            <div class="register-panels">
                <div class="panel">
                    <h3>Personal Info</h3>
                    <div class="input-group">
                        <label>Full Name</label>
                        <input type="text" name="fullName" placeholder="Full Name" required/>
                    </div>
                    <div class="input-group">
                        <label>Student ID</label>
                        <input type="text" name="id" placeholder="Student ID" required/>
                    </div>
                    <div class="input-group">
                        <label>Phone</label>
                        <input type="text" name="phone" placeholder="Phone Number" required/>
                    </div>
                    <div class="input-group">
                        <label>User Type</label>
                        <select name="userType">
                            <option value="Student">Student</option>
                            <option value="Staff">Staff</option>
                        </select>
                    </div>
                </div>

                <div class="panel">
                    <h3>Vehicle Info</h3>
                    <div class="input-group">
                        <label>Vehicle Number</label>
                        <input type="text" name="vehicleNo" placeholder="e.g. BA1PA1234" required/>
                    </div>
                    <div class="input-group">
                        <label>Model</label>
                        <input type="text" name="model" placeholder="e.g. Honda Dio" required/>
                    </div>
                    <div class="input-group">
                        <label>Color</label>
                        <input type="text" name="color" placeholder="e.g. Red" required/>
                    </div>
                    <div class="input-group">
                        <label>Vehicle Type</label>
                        <select name="vehicleType">
                            <option value="Motorcycle">Motorcycle</option>
                            <option value="Car">Car</option>
                        </select>
                    </div>
                </div>
            </div>

            <div class="form-footer">
                <button type="submit" class="btn-green">Register</button>
                <a href="${pageContext.request.contextPath}/index.jsp" class="btn-back">Cancel</a>
            </div>
        </form>
    </div>
</div>

</body>
</html>