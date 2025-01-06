package metier.entities;

import java.sql.Date;

public class MedicalRecord {
    private int id;
    private int patientId;
    private int doctorId;
    private int serviceId;
    private String serviceName;
    private byte[] image; // Ajout du champ image
    private String sexe;  // Ajout du champ sexe
    public String getServiceName() {
		return serviceName;
	}

	public void setServiceName(String serviceName) {
		this.serviceName = serviceName;
	}

	private String patientName;
    public String getPatientName() {
		return patientName;
	}

	public void setPatientName(String patientName) {
		this.patientName = patientName;
	}

	private String traitements;
    private String remarques;
    private String antecedentsMedicaux;

    // Default constructor
    public MedicalRecord() {
    }

    // Constructor with all fields
    public MedicalRecord(int id, int patientId, int doctorId, int serviceId, String traitements, String remarques, String antecedentsMedicaux) {
        this.id = id;
        this.patientId = patientId;
        this.doctorId = doctorId;
        this.serviceId = serviceId;
        this.traitements = traitements;
        this.remarques = remarques;
        this.antecedentsMedicaux = antecedentsMedicaux;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getPatientId() {
        return patientId;
    }

    public void setPatientId(int patientId) {
        this.patientId = patientId;
    }

    public int getDoctorId() {
        return doctorId;
    }

    public void setDoctorId(int doctorId) {
        this.doctorId = doctorId;
    }

    public int getServiceId() {
        return serviceId;
    }

    public void setServiceId(int serviceId) {
        this.serviceId = serviceId;
    }

    public String getTraitements() {
        return traitements;
    }

    public void setTraitements(String traitements) {
        this.traitements = traitements;
    }

    public String getRemarques() {
        return remarques;
    }

    public void setRemarques(String remarques) {
        this.remarques = remarques;
    }

    public String getAntecedentsMedicaux() {
        return antecedentsMedicaux;
    }

    public void setAntecedentsMedicaux(String antecedentsMedicaux) {
        this.antecedentsMedicaux = antecedentsMedicaux;
    }

    @Override
    public String toString() {
        return "MedicalRecord{" +
                "id=" + id +
                ", patientId=" + patientId +
                ", doctorId=" + doctorId +
                ", serviceId=" + serviceId +
                ", traitements='" + traitements + '\'' +
                ", remarques='" + remarques + '\'' +
                ", antecedentsMedicaux='" + antecedentsMedicaux + '\'' +
                '}';
    }

	public void setMedicalHistory(String string) {
		// TODO Auto-generated method stub
		
	}

	public void setDate(Date date) {
		// TODO Auto-generated method stub
		
	}
    public byte[] getImage() {
        return image;
    }

    public void setImage(byte[] image) {
        this.image = image;
    }

    public String getSexe() {
        return sexe;
    }

    public void setSexe(String sexe) {
        this.sexe = sexe;
    }
}