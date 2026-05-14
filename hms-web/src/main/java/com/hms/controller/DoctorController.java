package com.hms.controller;

import com.hms.dto.Doctor;
import com.hms.service.HospitalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/doctors")
public class DoctorController {

    @Autowired
    private HospitalService service;

    @GetMapping
    public String listDoctors(Model model) {
        List<Doctor> doctors = service.viewDoctors();
        model.addAttribute("doctors", doctors);
        model.addAttribute("section", "doctors");
        return "doctors";
    }

    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("doctor", new Doctor());
        model.addAttribute("section", "doctors");
        return "doctor-form";
    }

    @PostMapping("/add")
    public String addDoctor(@ModelAttribute Doctor doctor, RedirectAttributes ra) {
        try {
            service.addDoctor(doctor);
            ra.addFlashAttribute("success", "Dr. " + doctor.getName() + " added successfully!");
        } catch (Exception e) {
            ra.addFlashAttribute("error", "Failed to add doctor: " + e.getMessage());
        }
        return "redirect:/doctors";
    }

    @GetMapping("/search")
    public String searchForm(@RequestParam(required = false) Integer id, Model model) {
        model.addAttribute("section", "doctors");
        if (id != null) {
            Doctor d = service.searchDoctor(id);
            if (d != null) model.addAttribute("doctor", d);
            else model.addAttribute("notFound", "No doctor found with ID: " + id);
        }
        return "doctor-search";
    }

    @PostMapping("/delete/{id}")
    public String deleteDoctor(@PathVariable int id, RedirectAttributes ra) {
        try {
            service.deleteDoctor(id);
            ra.addFlashAttribute("success", "Doctor deleted successfully.");
        } catch (Exception e) {
            ra.addFlashAttribute("error", "Could not delete doctor: " + e.getMessage());
        }
        return "redirect:/doctors";
    }
}
