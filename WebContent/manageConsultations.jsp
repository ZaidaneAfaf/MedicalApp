<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Consultations</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
    <h2 class="text-center">Manage Consultations</h2>

    <!-- Filter Dropdown -->
    <div class="text-right mb-3">
        <form action="manageConsultations.do" method="get" class="form-inline">
            <label for="statusFilter" class="mr-2">Filter by Status:</label>
            <select name="status" id="statusFilter" class="form-control" onchange="this.form.submit()">
                <option value="">All</option>
                <option value="N/A" ${statusFilter == 'N/A' ? 'selected' : ''}>N/A</option>
                <option value="Validé" ${statusFilter == 'Validé' ? 'selected' : ''}>Valid</option>
                <option value="Non Validé" ${statusFilter == 'Non Validé' ? 'selected' : ''}>Non Validé</option>
            </select>
        </form>
    </div>

    <!-- Consultation Table -->
    <table class="table table-bordered table-hover">
        <thead class="thead-dark">
            <tr>
                <th>Patient Name</th>
                <th>Service Name</th>
                <th>Date Requested</th>
                <th>Status</th>
                <th>Mutuelle</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="request" items="${consultationRequests}">
                <tr>
                    <td>${request.patientName}</td>
                    <td>${request.serviceName}</td>
                    <td>${request.dateRequest}</td>
                    <td>${request.status}</td>
                    <td>${request.mutuelle ? 'Yes' : 'No'}</td>
                    <td>
                        <a href="updateConsultationStatus.do?id=${request.id}&status=Validé" class="btn btn-success btn-sm">Validate</a>
                        <a href="viewConsultationDetails.do?id=${request.id}" class="btn btn-info btn-sm">View Details</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>
<div class="text-center">
            <a href="${pageContext.request.contextPath}/adminHome.jsp" class="btn btn-primary">Back to Home</a>
        </div>
</body>
</html>
