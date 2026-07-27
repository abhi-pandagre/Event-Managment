
package com.ips.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class UserHomeController {
	@GetMapping("/buy-tickets")
    public String showBuyTicketPage() {
        return "buy-tickets"; 
    }

    @PostMapping("/buy-tickets")
    public String submitBuyTicketForm(@RequestParam String name,
                                      @RequestParam String email,
                                      @RequestParam String subject,
                                      @RequestParam String message,
                                      RedirectAttributes redirectAttributes) {
        
        redirectAttributes.addFlashAttribute("msg", "Your ticket has been booked successfully.");
        return "redirect:/buy-tickets";
    }
    
    

        @GetMapping("/speaker")
        public String showSpeakerPage() {
            return "speaker"; // speaker.jsp in /WEB-INF/views/
        }
        
        @GetMapping("/schedule")
        public String showSchedulePage() {
            return "schedule"; // speaker.jsp in /WEB-INF/views/
        }
   
        @GetMapping("/about")
        public String showAboutPage() {
            return "about"; // speaker.jsp in /WEB-INF/views/
        }

}

