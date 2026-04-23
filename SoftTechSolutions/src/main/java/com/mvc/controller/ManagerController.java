package com.mvc.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mvc.model.Manager;
import com.mvc.repository.ManagerRepository;

import jakarta.servlet.http.HttpSession;

@Controller
public class ManagerController 
{

	private ManagerRepository repository;

	public ManagerController(ManagerRepository repository) 
	{		
		this.repository = repository;
	}
	
	@RequestMapping("/saveManager")
	public ModelAndView saveManager(@ModelAttribute Manager obj)
	{
		Manager manager =repository.save(obj);
		ModelAndView mv= new ModelAndView("ManagerRegister.jsp");
		if(manager!=null)  
		{
			mv.addObject("status", "Manager Registered Successfully...");
		}
		else
		{
			mv.addObject("status", "Error in adding Manager...");
		}
		return mv;
	}
	
	@RequestMapping("/loginCeo")
	public ModelAndView checkCEO(@RequestParam String email, @RequestParam String password, HttpSession session)
	{
		ModelAndView mv;
		if(email.equals("ceo@softtech.com") && password.equals("ceo@123."))
		{
			mv = new ModelAndView("CEO.jsp");
			session.setAttribute("email", email);
		}
		else
		{
			mv = new ModelAndView("ceoLogin.jsp");
			mv.addObject("status","Invalid Credentials..");
		}
		return mv;
	}
	
	
	@RequestMapping("/loginManager")
	public ModelAndView checkLogin(@RequestParam String email, @RequestParam String password, HttpSession session)
	{
		ModelAndView mv;
		
			Manager obj = repository.findByEmailAndPassword(email, password).orElse(new Manager());
			if(obj.getId() != 0)
			{
				mv = new ModelAndView("Manager.jsp");
				session.setAttribute("email", email);
				session.setAttribute("id", obj.getId());
			
			}else {
			
				mv = new ModelAndView("ManagerLogin.jsp");
				mv.addObject("status","Invalid Credentials..");
			}

		return mv;	
	}
	
	@RequestMapping("/findManagers")
	public ModelAndView getAllManagers() {
		List<Manager> managerList = repository.findAll();
		ModelAndView mv = new ModelAndView("viewManagers.jsp");
		mv.addObject("empList", managerList);
		return mv;		
	}
 
	@RequestMapping("findManager")
	public ModelAndView searchManager(@RequestParam String email) {
		Manager obj = repository.findByEmail(email).orElse(new Manager());
		ModelAndView mv;
		if(obj.getId() !=0) {
			mv = new ModelAndView("viewManager.jsp");
			mv.addObject("employee",obj);	
		}else {
			mv = new ModelAndView("searchManager.jsp");
			mv.addObject("status", "Manager Not Found......");
		}
		
		return mv;
	}
	@RequestMapping("/updateManager")
	public ModelAndView modifyManager(@ModelAttribute Manager manager) {
		Manager obj = repository.findById(manager.getId()).get();
		manager.setPassword(obj.getPassword());
		repository.save(manager);
		 ModelAndView mv = new  ModelAndView("findManagers");
		 return mv;	
	}
	@RequestMapping("/deleteManager")
	public ModelAndView deleteManager(@RequestParam int id) {
		repository.deleteById(id);
		ModelAndView mv = new ModelAndView("findManagers");
		return mv;
			
	}
	
	@RequestMapping("/managerProfile")
	public ModelAndView viewProfile(HttpSession session)
	{
		int id=(Integer)session.getAttribute("id");
		Manager obj1 = repository.findById(id).orElse(new Manager());
		//String email= (String)session.getAttribute("email");
		//Employee obj2 = repository.findByEmail(email).orElse(new Employee());
		ModelAndView mv =  new ModelAndView("ManagerProfile.jsp");
		mv.addObject("employee",obj1);	
		
		return mv;
		
		
	}
	@RequestMapping("/logout")
	public ModelAndView logout(HttpSession session) {
		session.invalidate();
		ModelAndView mv = new ModelAndView("index.jsp");
		return mv;
	}
}