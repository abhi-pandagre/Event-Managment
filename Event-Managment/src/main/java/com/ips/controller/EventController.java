package com.ips.controller;

import java.io.File;
import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.ips.dao.EventDao;
import com.ips.dao.UserInfoDao;
import com.ips.pojo.Event;

@Controller
public class EventController {

    @Autowired
    private EventDao eventDao;
    
    @Autowired
    private UserInfoDao uDao;


    @GetMapping("/dashboard")
    public String adminDashboard(Model model) {
       int totalEvents = eventDao.getTotalEvents();
       int totalUsers = uDao.getTotalUsers();

        model.addAttribute("totalEvents", totalEvents);
        model.addAttribute("totalUsers", totalUsers);

        return "admin-home"; // JSP page name
    }

  
    @GetMapping("/logout")
    public String logoutpage()
    {
    	return "login";
    }
    
    @GetMapping("/back")
    public String back()
    {
    	return "admin-home";
    }


    // Dashboard / Manage Events
    @GetMapping("/manageevents")
    public String manageEvents(Model model, 
                               @RequestParam(value="search", required=false) String search) {
        List<Event> events;
        if(search != null && !search.isEmpty()) {
            events = eventDao.searchEvents(search); // DAO method to search by keyword
        } else {
            events = eventDao.getAllEvents();
        }
        model.addAttribute("allevents", events);
        model.addAttribute("searchKeyword", search!=null ? search : "");
        return "manageevents";
    }

	
    @PostMapping("/saveEvents")
    public String saveEvents(Event e, @RequestParam("b1") String op, RedirectAttributes ra) {
        String msg = "";

        if(op.equals("Add Event")) {
            if(eventDao.addEvent(e))
                msg = "Event Added Successfully";
            else
                msg = "Event Could Not Be Added";
        }
        if(op.equals("Update Event")) {
            if(eventDao.updateEvent(e))
                msg = "Event Updated Successfully";
            else
                msg = "Event Could Not Be Updated";
        }
        if(op.equals("Delete Event")) {
            if(eventDao.deleteEvent(e))
                msg = "Event Deleted Successfully";
            else
                msg = "Event Could Not Be Deleted";
        }

        // redirect with message
        ra.addFlashAttribute("msg", msg);
        return "redirect:/manageevents";
    }
    

}