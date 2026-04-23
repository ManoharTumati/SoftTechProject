package com.mvc.repository;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.mvc.model.Manager;
@Repository
public interface ManagerRepository extends  JpaRepository<Manager, Integer> {
	
	public Optional<Manager> findByEmailAndPassword(String email, String password);
	
	public Optional<Manager> findByEmail(String email);
	

}