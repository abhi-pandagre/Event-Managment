 package com.ips.controller;


import java.io.File;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.ips.daoimpl.EventDaoImpl;
import com.ips.daoimpl.UserInfoDaoImpl;
import com.ips.pojo.Event;
import com.ips.pojo.UserInfo;

@Controller
public class LoginController {

	@Autowired
	private UserInfoDaoImpl daoimpl;
	@Autowired
	private EventDaoImpl edaoImpl;
	
	
	
	//landing page
	@RequestMapping("/")
	public String indexPage()
	{
		return "landing";
	}
	/*@RequestMapping("/login")
	public String indexPage1()
	{
		return "home";
	}
	*/

	
	@GetMapping("/login")
	public String loginPage()
	{
		return "login";
	}
	
	@GetMapping("/admin-home")
	public String adminDashboard(HttpSession session) {
	    if (session == null || !"admin".equalsIgnoreCase((String)session.getAttribute("role"))) 
	        return "login";
	    
	    return "admin-home"; // JSP page
	}
	
	@GetMapping("/user-home")
	public String userDashboard(HttpSession session, Model m) {
	    if (session == null || !"user".equalsIgnoreCase((String)session.getAttribute("role"))) 
	        return "login"; // prevent unauthorized access
	    else
	    	 return "user-home"; //jsp page
	    
	}
	
	
	
	@RequestMapping(value = "/checkUser",method = RequestMethod.POST)
	public String checkUserCredential(UserInfo u,Model m,
			HttpServletRequest request)
	{
		UserInfo user = daoimpl.checkUserCredential(u);
		System.out.print(user);
		if(user!=null)
		{
			HttpSession session = request.getSession(false);
			if(session!=null)
			{
				session.invalidate();
			}
			session = request.getSession(true);
			
			//save info in session
			session.setAttribute("username", user.getUsername());
			session.setAttribute("role", user.getRoles());
			//m.addAttribute("msg","Welcome To IPS Academy");
			
			//request based on role
			if("admin".equalsIgnoreCase(user.getRoles()))
			{
				List<Event>lst = edaoImpl.getAllEvents();		
				session.setAttribute("allevents", lst);
			return "admin-home"; //admin dashboard
			}
			else {
				List<Event> events = edaoImpl.getAllEvents();
		        System.out.println("Fetched events: " + (events != null ? events.size() : "null")); // Debug
		        m.addAttribute("events", events);
				return "user-home"; //user dashboard
			}
		}
		else
		{
			m.addAttribute("msg","Invalid User Credential");
			return "login";
		}
		
	}
	

	
	@GetMapping("/reg")
	public String regPage()
	{
		return "reg";
	}
	@PostMapping("/addNewUser")
	public String addNewUser(@RequestParam("username")String user,
			@RequestParam("password")String pass,
			Model m)throws Exception
	{
		UserInfo u = new UserInfo();
		u.setUsername(user);
		u.setPassword(pass);
		
		//Force role to "user",do not let user choose it
		u.setRoles("user");
		if(daoimpl.addNewUser(u))
		{
			m.addAttribute("msg","User Register Successfylly, Can Login Here");
			return "login";
		}
		else
		{
			m.addAttribute("msg","User Could Not Be Register/ Already Exists");
			return "reg";
		}
	}
}





