package com.mvc.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mvc.model.Hr;
import com.mvc.repository.HrRepository;

import jakarta.servlet.http.HttpSession;

@Controller
public class HrController 
{

	private HrRepository repository;

	public HrController(HrRepository repository) 
	{		
		this.repository = repository;
	}
	
	@RequestMapping("/saveHr")
	public ModelAndView saveHR(@ModelAttribute Hr obj)
	{
		Hr hr =repository.save(obj);
		ModelAndView mv= new ModelAndView("HrRegister.jsp");
		if(hr!=null)
		{
			mv.addObject("status", "HR Registered Successfully...");
		}
		else
		{
			mv.addObject("status", "Error in adding HR...");
		}
		return mv;
	}
	
	@RequestMapping("/loginHr")
	public ModelAndView checkLogin(@RequestParam String email, @RequestParam String password, HttpSession session)
	{
		ModelAndView mv;
			Hr obj = repository.findByEmailAndPassword(email, password).orElse(new Hr());
			if(obj.getId() != 0)
			{
				mv = new ModelAndView("HR.jsp");
				session.setAttribute("email", email);
				session.setAttribute("id", obj.getId());
			
			}else {
			
				mv = new ModelAndView("HrLogin.jsp");
				mv.addObject("status","Invalid HR..");
			}
		
		return mv;	
	}
	
	
	@RequestMapping("/viewHRs")
	public ModelAndView getAllHRs() {
		List<Hr> hrList = repository.findAll();
		ModelAndView mv = new ModelAndView("viewHRs.jsp");
		mv.addObject("empList", hrList);
		return mv;		
	}
 
	@RequestMapping("/findHr")
	public ModelAndView searchManager(@RequestParam String email) {
		Hr obj = repository.findByEmail(email).orElse(new Hr());
		ModelAndView mv;
		if(obj.getId() !=0) {
			mv = new ModelAndView("viewHR.jsp");
			mv.addObject("hr",obj);	
		}else {
			mv = new ModelAndView("searchHR.jsp");
			mv.addObject("status", "HR Not Found......");
		}
		
		return mv;
	}



	@RequestMapping("/editHr")
	public ModelAndView updateHr(@ModelAttribute Hr hr) {
		Hr obj = repository.findById(hr.getId()).get();
		hr.setPassword(obj.getPassword());
		repository.save(hr);
		 ModelAndView mv = new  ModelAndView("viewHRs");
		 return mv;	
	}
	@RequestMapping("/deleteHR")
	public ModelAndView deleteHr(@RequestParam int id) {
		repository.deleteById(id);
		ModelAndView mv = new ModelAndView("viewHRs");
		return mv;
			
	}
	
	@RequestMapping("/hrProfile")
	public ModelAndView viewProfile(HttpSession session)
	{
		int id=(Integer)session.getAttribute("id");
		Hr obj1 = repository.findById(id).orElse(new Hr());
		//String email= (String)session.getAttribute("email");
		//Employee obj2 = repository.findByEmail(email).orElse(new Employee());
		ModelAndView mv =  new ModelAndView("HrProfile.jsp");
		mv.addObject("employee",obj1);	
		
		return mv;
		
		
	}
	
}