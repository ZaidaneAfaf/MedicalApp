package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class ConsultationRequestDaoImpl {
    private Connection connection;

    public ConsultationRequestDaoImpl() {
        this.connection = SingletonConnection.getConnection();
    }

    // Method to add a new consultation request
    

}
