package com.hms.controller;

import com.hms.service.HospitalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    @Autowired
    private HospitalService service;

    @GetMapping("/")
    public String home(Model model) {
        model.addAttribute("section", "home");
        try {
            model.addAttribute("patientCount",     service.viewPatients().size());
            model.addAttribute("doctorCount",      service.viewDoctors().size());
            model.addAttribute("appointmentCount", service.viewAppointments().size());
        } catch (Exception ignored) { /* DB not configured yet */ }
        return "index";
    }
}
