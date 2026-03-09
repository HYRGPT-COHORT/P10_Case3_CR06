package com.deloitte.flight.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpSession;

import com.deloitte.flight.model.User;
import com.deloitte.flight.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;

@Controller
public class AuthController {

//	@RequestMapping("/user")
//
//
//	public class UserController {
//		
//		@GetMapping("/showIndex")
//		public ModelAndView showIndex() {
//			
//			ModelAndView mv = new ModelAndView();
//			mv.setViewName("index");
//			
//			return mv;
//		}
    @Autowired
    private UserService userService;

    @GetMapping("/login")
    public String showLogin() {
        return "login";
    }

    @PostMapping("/loginProc")
    public String processLogin(@RequestParam("username") String username,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        User user = userService.login(username, password);

        if (user != null) {
            session.setAttribute("userId", user.getId());
            session.setAttribute("userEmail", user.getEmail());
            session.setAttribute("userRole", user.getRole());
            session.setAttribute("userName", user.getName());
            
            if ("ADMIN".equals(user.getRole())) {
                return "redirect:/admin/dashboard";
            } else {
                return "redirect:/user/dashboard";
            }
        } else {
            model.addAttribute("error", "Invalid credentials. Please try again.");
            return "login";
        }
    }

    @GetMapping("/signup")
    public String showSignup() {
        return "signup";
    }

    @PostMapping("/signupProc")
    public String processSignup(@RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam("phone") String phone,
            Model model) {
        
        try {
            User newUser = new User();
            newUser.setName(name);
            newUser.setEmail(email);
            newUser.setPassword(password);
            newUser.setPhone(phone);
            newUser.setRole("USER"); // Default role
            
            userService.registerUser(newUser);

            model.addAttribute("success", "Account created successfully! You can now log in.");
            return "login"; // Redirect to login page after successful signup
        } catch (Exception e) {
            model.addAttribute("error", "Failed to create account. Email might already be registered.");
            return "signup";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
	}
