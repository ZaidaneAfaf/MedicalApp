package metier.entities;

import java.sql.Timestamp;

public class ConsultationRequest {
    private int id; // Unique identifier for each consultation request
    private String patientName;
    private String serviceName;
    private Timestamp dateRequest;
    private String status;
    private boolean mutuelle;

    // Getters and setters for the ID field
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    // Getters and setters for other fields
    public String getPatientName() {
        return patientName;
    }

    public void setPatientName(String patientName) {
        this.patientName = patientName;
    }

    public String getServiceName() {
        return serviceName;
    }

    public void setServiceName(String serviceName) {
        this.serviceName = serviceName;
    }

    public Timestamp getDateRequest() {
        return dateRequest;
    }

    public void setDateRequest(Timestamp dateRequest) {
        this.dateRequest = dateRequest;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public boolean isMutuelle() {
        return mutuelle;
    }

    public void setMutuelle(boolean mutuelle) {
        this.mutuelle = mutuelle;
    }
}
