package models;


import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name="residents")
public class Resident {
	
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private int id;
	
	@Column(nullable = false, unique=true,length=25)
	private String Username;
	
	@Column(nullable = false, length=8)
	private String password;
	
	@Column(unique = true, length=100)
	private String email;
	
	@Column(name="full_name",length=100)
	private String fullname;
	
	@Column(nullable = false, length=20)
	private String role;
	
	@Column(length = 10)
	private String phone;
	
	@Column(name="created_at",nullable=false,updatable = false, insertable = false,
			columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP")
	private LocalDateTime CreatedAt;
	
	@Column(name="updated_at",nullable=false,updatable = false,insertable = false,
			columnDefinition = "TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP")
	private LocalDateTime UpdatedAt;
	
	
	public Resident() {
		
	}


	public Resident(int id, String username, String password, String email, String fullname, String role, String phone,
			LocalDateTime createdAt, LocalDateTime updatedAt) {
		super();
		this.id = id;
		Username = username;
		this.password = password;
		this.email = email;
		this.fullname = fullname;
		this.role = role;
		this.phone = phone;
		CreatedAt = createdAt;
		UpdatedAt = updatedAt;
	}


	public Resident(String username, String password, String email, String fullname, String role, String phone,
			LocalDateTime createdAt, LocalDateTime updatedAt) {
		super();
		Username = username;
		this.password = password;
		this.email = email;
		this.fullname = fullname;
		this.role = role;
		this.phone = phone;
		CreatedAt = createdAt;
		UpdatedAt = updatedAt;
	}
	


	public Resident(String username, String password, String email, String fullname, String role, String phone) {
		super();
		Username = username;
		this.password = password;
		this.email = email;
		this.fullname = fullname;
		this.role = role;
		this.phone = phone;
	}


	public int getId() {
		return id;
	}


	public void setId(int id) {
		this.id = id;
	}


	public String getUsername() {
		return Username;
	}


	public void setUsername(String username) {
		this.Username = username;
	}


	public String getPassword() {
		return password;
	}


	public void setPassword(String password) {
		this.password = password;
	}


	public String getEmail() {
		return email;
	}


	public void setEmail(String email) {
		this.email = email;
	}


	public String getFullname() {
		return fullname;
	}


	public void setFullname(String fullname) {
		this.fullname = fullname;
	}


	public String getRole() {
		return role;
	}


	public void setRole(String role) {
		this.role = role;
	}


	public String getPhone() {
		return phone;
	}


	public void setPhone(String phone) {
		this.phone = phone;
	}


	public LocalDateTime getCreatedAt() {
		return CreatedAt;
	}


	public void setCreatedAt(LocalDateTime createdAt) {
		CreatedAt = createdAt;
	}


	public LocalDateTime getUpdatedAt() {
		return UpdatedAt;
	}


	public void setUpdatedAt(LocalDateTime updatedAt) {
		UpdatedAt = updatedAt;
	}


	@Override
	public String toString() {
		return "Resident [id=" + id + ", Username=" + Username + ", password=" + password + ", email=" + email
				+ ", fullname=" + fullname + ", role=" + role + ", phone=" + phone + ", CreatedAt=" + CreatedAt
				+ ", UpdatedAt=" + UpdatedAt + "]";
	}
	
	

}
