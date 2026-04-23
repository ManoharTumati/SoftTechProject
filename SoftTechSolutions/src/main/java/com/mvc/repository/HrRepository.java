package com.mvc.repository;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.mvc.model.Hr;
@Repository
public interface HrRepository extends  JpaRepository<Hr, Integer> {
	
	public Optional<Hr> findByEmailAndPassword(String email, String password);
	
	public Optional<Hr> findByEmail(String email);
	

}