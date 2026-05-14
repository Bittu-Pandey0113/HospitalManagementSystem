package com.hms.controller;

import com.hms.dto.Appointment;
import com.hms.dto.Doctor;
import com.hms.dto.Patient;
import com.hms.service.HospitalService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

@Controller
@RequestMapping("/appointments")
public class AppointmentController {

    @Autowired
    private HospitalService service;

    @GetMapping
    public String listAppointments(Model model) {
        List<Appointment> appointments = service.viewAppointments();
        model.addAttribute("appointments", appointments);
        model.addAttribute("section", "appointments");
        return "appointments";
    }

    @GetMapping("/book")
    public String bookForm(Model model) {
        List<Patient> patients = service.viewPatients();
        List<Doctor>  doctors  = service.viewDoctors();
        model.addAttribute("patients", patients);
        model.addAttribute("doctors", doctors);
        model.addAttribute("section", "appointments");
        return "appointment-form";
    }

    @PostMapping("/book")
    public String bookAppointment(@RequestParam int patientId,
                                  @RequestParam int doctorId,
                                  RedirectAttributes ra) {
        String result = service.bookAppointment(patientId, doctorId);
        if (result.startsWith("SUCCESS")) {
            ra.addFlashAttribute("success", result.replace("SUCCESS: ", ""));
        } else {
            ra.addFlashAttribute("error", result.replace("ERROR: ", ""));
        }
        return "redirect:/appointments";
    }

    @PostMapping("/cancel/{id}")
    public String cancelAppointment(@PathVariable int id, RedirectAttributes ra) {
        String result = service.cancelAppointment(id);
        if (result.startsWith("SUCCESS")) {
            ra.addFlashAttribute("success", result.replace("SUCCESS: ", ""));
        } else {
            ra.addFlashAttribute("error", result.replace("ERROR: ", ""));
        }
        return "redirect:/appointments";
    }

    @GetMapping("/by-patient")
    public String byPatient(@RequestParam(required = false) Integer patientId, Model model) {
        model.addAttribute("section", "appointments");
        List<Patient> patients = service.viewPatients();
        model.addAttribute("patients", patients);
        if (patientId != null) {
            List<Appointment> list = service.viewAppointmentsByPatient(patientId);
            model.addAttribute("appointments", list);
            model.addAttribute("selectedPatientId", patientId);
        }
        return "appointments-by-patient";
    }
}
