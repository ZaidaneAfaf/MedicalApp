<%@ page import="java.util.List" %>
<%@ page import="dao.ServiceDaoImpl" %>
<%@ page import="metier.entities.ServiceMedical" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Request Consultation</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
</head>
<body>
    <div class="container">
        <h2>Request a Consultation</h2>

        <form action="${pageContext.request.contextPath}/submitConsultationRequest" method="post">
            <div class="form-group">
                <label for="id_service">Select Service</label>
                <select id="id_service" name="id_service" class="form-control" required>
                    <%
                        // Fetch the available services from the database
                        ServiceDaoImpl serviceDao = new ServiceDaoImpl();
                        List<ServiceMedical> services = serviceDao.getAllServices();

                        // Loop through each service and create an option in the dropdown
                        for (ServiceMedical service : services) {
                    %>
                    <option value="<%= service.getId() %>"><%= service.getNomService() %></option>
                    <%
                        }
                    %>
                </select>
            </div>

            <div class="form-group">
    <label for="mutuelle">Do you have mutual insurance?</label>
    <select id="mutuelle" name="mutuelle" class="form-control" required>
        <option value="1">Yes</option>
        <option value="0">No</option>
    </select>
</div>


            <button type="submit" class="btn btn-primary">Submit Request</button>
        </form>
    </div>
    <div class="text-center">
            <a href="${pageContext.request.contextPath}/patientHome.jsp" class="btn btn-primary">Back to Home</a>
        </div>
</body>
</html>
