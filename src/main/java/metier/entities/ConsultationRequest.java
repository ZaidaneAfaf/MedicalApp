package metier.entities;

import java.sql.Timestamp;
import java.time.LocalDateTime;

public class ConsultationRequest {
    private int id; // Unique identifier for each consultation request
    private String patientName;
    
    private String serviceName;
    private LocalDateTime dateDemande;
    private String statusPayment;
    public String getStatusPayment() {
		return statusPayment;
	}
	public void setStatusPayment(String statusPayment) {
		this.statusPayment = statusPayment;
	}

	private Timestamp dateRequest;
    private LocalDateTime dateeRequest;
    private double price;
    public double getPrice() {
        return price;
    }
    public void setPrice(double price) {
        this.price = price;
    }

	private String rendezVous;
    public String getRendezVous() {
		return rendezVous;
	}
	public void setRendezVous(String rendezVous) {
		this.rendezVous = rendezVous;
	}
	public LocalDateTime getDateeRequest() {
		return dateeRequest;
	}
	public void setDateeRequest(LocalDateTime dateeRequest) {
		this.dateeRequest = dateeRequest;
	}

	private int patientId;
    
	 private int serviceId1; // Added field to store the service ID

    
    public void setDateRequest(LocalDateTime localDateTime) {
        this.dateRequest = Timestamp.valueOf(localDateTime);
    }

	private String status;
    private boolean mutuelle;

    // Getters and setters for the ID field
    public int getId() {
        return id;
    }
    public int getServiceId() {
        return serviceId1;
    }
    public void setServiceId(int serviceId) {
        this.serviceId1 = serviceId;
    }
    public int getPatientId() {
        return patientId;
    }

    public Timestamp getDateRequest() {
		return dateRequest;
	}
	public void setDateRequest(Timestamp dateRequest) {
		this.dateRequest = dateRequest;
	}
	public int getServiceId1() {
		return serviceId1;
	}
	public void setServiceId1(int serviceId1) {
		this.serviceId1 = serviceId1;
	}
	public void setPatientId(int patientId) {
        this.patientId = patientId;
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
	public LocalDateTime getDateDemande() {
		return dateDemande;
	}
	public void setDateDemande(LocalDateTime dateDemande) {
		this.dateDemande = dateDemande;
	}
	
	
	
	
}