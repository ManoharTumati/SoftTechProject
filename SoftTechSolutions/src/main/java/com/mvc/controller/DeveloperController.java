package com.mvc.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mvc.model.Developer;
import com.mvc.repository.DeveloperRepository;

import jakarta.servlet.http.HttpSession;

@Controller
public class DeveloperController 
{

	private DeveloperRepository repository;

	public DeveloperController(DeveloperRepository repository) 
	{		
		this.repository = repository;
	}
	
	@RequestMapping("/saveDev")
	public ModelAndView saveEmployee(@ModelAttribute Developer obj)
	{
		Developer emp =repository.save(obj);
		ModelAndView mv= new ModelAndView("developerRegister.jsp");
		if(emp!=null)
		{
			mv.addObject("status", "Developer Registered Successfully...");
		}
		else
		{
			mv.addObject("status", "Error in adding Developer..");
		}
		return mv;
	}
	
	@RequestMapping("/loginDev")
	public ModelAndView checkLogin(@RequestParam String email, @RequestParam String password, HttpSession session)
	{
		ModelAndView mv;
			Developer obj = repository.findByEmailAndPassword(email, password).orElse(new Developer());
			if(obj.getId() != 0)
			{
				mv = new ModelAndView("developer.jsp");
				session.setAttribute("email", email);
				session.setAttribute("id", obj.getId());
			
			}else {
			
				mv = new ModelAndView("developerLogin.jsp");
				mv.addObject("status","Invalid Developer");
			}
		
		return mv;	
	}
	
@RequestMapping("/findAll")
public ModelAndView getAllDevelopers() {
	List<Developer> empList = repository.findAll();
	ModelAndView mv = new ModelAndView("viewDevelopers.jsp");
	mv.addObject("empList", empList);
	return mv;
		
}

	@RequestMapping("findDev")
	public ModelAndView searchDeveloper(@RequestParam String email) {
		Developer obj = repository.findByEmail(email).orElse(new Developer());
		ModelAndView mv;
		if(obj.getId() !=0) {
			mv = new ModelAndView("viewDeveloper.jsp");
			mv.addObject("employee",obj);	
		}else {
			mv = new ModelAndView("searchDeveloper.jsp");
			mv.addObject("status", "Developer Not Found......");
		}
		
		return mv;
	}
	@RequestMapping("/editDev")
	public ModelAndView updateDeveloper(@ModelAttribute Developer employee) {
		Developer obj = repository.findById(employee.getId()).get();
		employee.setPassword(obj.getPassword());
		repository.save(employee);
		 ModelAndView mv = new  ModelAndView("findAll");
		 return mv;	
	}
	@RequestMapping("/delete")
	public ModelAndView deleteDeveloper(@RequestParam int id) {
		repository.deleteById(id);
		ModelAndView mv = new ModelAndView("findAll");
		return mv;
			
	}
	
	@RequestMapping("/viewDev")
	public ModelAndView viewProfile(HttpSession session)
	{
		int id=(Integer)session.getAttribute("id");
		Developer obj1 = repository.findById(id).orElse(new Developer());
		//String email= (String)session.getAttribute("email");
		//Employee obj2 = repository.findByEmail(email).orElse(new Employee());
		ModelAndView mv =  new ModelAndView("developerProfile.jsp");
		mv.addObject("employee",obj1);	
		
		return mv;
		
	}
	
}