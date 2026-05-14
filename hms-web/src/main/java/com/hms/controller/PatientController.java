package com.hms.controller;

import com.hms.dto.Patient;
import com.hms.service.HospitalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/patients")
public class PatientController {

    @Autowired
    private HospitalService service;

    @GetMapping
    public String listPatients(Model model) {
        List<Patient> patients = service.viewPatients();
        model.addAttribute("patients", patients);
        model.addAttribute("section", "patients");
        return "patients";
    }

    @GetMapping("/add")
    public String addForm(Model model) {
        model.addAttribute("patient", new Patient());
        model.addAttribute("section", "patients");
        return "patient-form";
    }

    @PostMapping("/add")
    public String addPatient(@ModelAttribute Patient patient, RedirectAttributes ra) {
        try {
            service.addPatient(patient);
            ra.addFlashAttribute("success", "Patient \"" + patient.getName() + "\" added successfully!");
        } catch (Exception e) {
            ra.addFlashAttribute("error", "Failed to add patient: " + e.getMessage());
        }
        return "redirect:/patients";
    }

    @GetMapping("/search")
    public String searchForm(@RequestParam(required = false) Integer id, Model model) {
        model.addAttribute("section", "patients");
        if (id != null) {
            Patient p = service.searchPatient(id);
            if (p != null) model.addAttribute("patient", p);
            else model.addAttribute("notFound", "No patient found with ID: " + id);
        }
        return "patient-search";
    }

    @PostMapping("/delete/{id}")
    public String deletePatient(@PathVariable int id, RedirectAttributes ra) {
        try {
            service.deletePatient(id);
            ra.addFlashAttribute("success", "Patient deleted successfully.");
        } catch (Exception e) {
            ra.addFlashAttribute("error", "Could not delete patient: " + e.getMessage());
        }
        return "redirect:/patients";
    }
}
