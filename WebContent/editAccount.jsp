<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Account</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
    <h2>Edit ${accountType == 'doctor' ? 'Doctor' : 'Patient'} Account</h2>

    <form action="submitEditAccount.do" method="post">
        <input type="hidden" name="id" value="${account.id}">
        <input type="hidden" name="type" value="${accountType}">

        <div class="form-group">
            <label for="cin">CIN:</label>
            <input type="text" class="form-control" id="cin" name="cin" value="${account.cin}" required>
        </div>

        <div class="form-group">
            <label for="firstName">First Name:</label>
            <input type="text" class="form-control" id="firstName" name="firstName" value="${account.firstName}" required>
        </div>

        <div class="form-group">
            <label for="lastName">Last Name:</label>
            <input type="text" class="form-control" id="lastName" name="lastName" value="${account.lastName}" required>
        </div>

        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" class="form-control" id="email" name="email" value="${account.email}" required>
        </div>

        <div class="form-group">
            <label for="phoneNumber">Phone Number:</label>
            <input type="text" class="form-control" id="phoneNumber" name="phoneNumber" value="${account.phoneNumber}" required>
        </div>

        <!-- Password Field -->
        <div class="form-group">
            <label for="password">Password:</label>
            <input type="text" class="form-control" id="password" name="password" value="${account.password}" required>
        </div>

        <!-- Doctor Specific Field -->
        <c:if test="${accountType == 'doctor'}">
            <div class="form-group">
                <label for="idService">Service ID:</label>
                <input type="number" class="form-control" id="idService" name="idService" value="${account.serviceId}" required>
            </div>
        </c:if>

        <!-- Patient Specific Field -->
        <c:if test="${accountType == 'patient'}">
            <div class="form-group">
                <label for="dateOfBirth">Date of Birth:</label>
                <input type="date" class="form-control" id="dateOfBirth" name="dateOfBirth" value="${account.dateOfBirth}" required>
            </div>
        </c:if>

        <button type="submit" class="btn btn-primary">Save Changes</button>
        <a href="manageAccounts.do?type=${accountType}" class="btn btn-secondary">Cancel</a>
    </form>
</div>
</body>
</html>
