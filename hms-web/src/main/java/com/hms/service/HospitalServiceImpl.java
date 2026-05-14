package com.hms.service;

import com.hms.dao.HospitalDao;
import com.hms.dto.Appointment;
import com.hms.dto.Doctor;
import com.hms.dto.Patient;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class HospitalServiceImpl implements HospitalService {

    @Autowired
    private HospitalDao dao;

    @Override public void addPatient(Patient p)           { dao.addPatient(p); }
    @Override public List<Patient> viewPatients()         { return dao.viewPatients(); }
    @Override public Patient searchPatient(int id)        { return dao.searchPatient(id); }
    @Override public void deletePatient(int id)           { dao.deletePatient(id); }

    @Override public void addDoctor(Doctor d)             { dao.addDoctor(d); }
    @Override public List<Doctor> viewDoctors()           { return dao.viewDoctors(); }
    @Override public Doctor searchDoctor(int id)          { return dao.searchDoctor(id); }
    @Override public void deleteDoctor(int id)            { dao.deleteDoctor(id); }

    @Override public String bookAppointment(int pId, int dId) { return dao.bookAppointment(pId, dId); }
    @Override public String cancelAppointment(int apId)       { return dao.cancelAppointment(apId); }
    @Override public List<Appointment> viewAppointments()     { return dao.viewAppointments(); }
    @Override public List<Appointment> viewAppointmentsByPatient(int pId) {
        return dao.viewAppointmentsByPatient(pId);
    }
}
