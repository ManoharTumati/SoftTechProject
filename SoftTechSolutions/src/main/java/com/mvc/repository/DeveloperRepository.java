package com.mvc.repository;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.mvc.model.Developer;
@Repository
public interface DeveloperRepository extends  JpaRepository<Developer, Integer> 
{
	
	public Optional<Developer> findByEmailAndPassword(String email, String password);
	
	public Optional<Developer> findByEmail(String email);
	
}