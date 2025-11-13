// JDBC Mock Example for Online Compiler
public class Main {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/testdb";
        String username = "root";
        String password = "your_password";

        try {
            // Simulate loading JDBC driver
            System.out.println("Loading JDBC driver...");
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Simulate connection
            System.out.println("Connecting to database...");
            System.out.println("URL: " + url);
            System.out.println("Username: " + username);
            
            // --- FIX ---
            // We "use" the password variable here to resolve the warning.
            // Printing asterisks based on its length is safer than printing the password.
            if (password != null) {
                System.out.println("Password: " + "*".repeat(password.length()));
            }
            // --- END FIX ---
            
            // Simulated success message
            System.out.println(" Connected to MySQL database successfully!");
            
            // Simulate closing connection
            System.out.println("Closing connection...");
            System.out.println(" Connection closed.");
            
        } catch (ClassNotFoundException e) {
            System.out.println(" JDBC Driver not found.");
        } catch (Exception e) {
            System.out.println(" An unexpected error occurred: " + e.getMessage());
        }
    }
}
