package com.hms.dao;

import com.hms.dto.Appointment;
import com.hms.dto.Doctor;
import com.hms.dto.Patient;

import java.util.List;

public interface HospitalDao {

    // Patient
    void addPatient(Patient p);
    List<Patient> viewPatients();
    Patient searchPatient(int id);
    void deletePatient(int id);

    // Doctor
    void addDoctor(Doctor d);
    List<Doctor> viewDoctors();
    Doctor searchDoctor(int id);
    void deleteDoctor(int id);

    // Appointment
    String bookAppointment(int patientId, int doctorId);
    String cancelAppointment(int appointmentId);
    List<Appointment> viewAppointments();
    List<Appointment> viewAppointmentsByPatient(int patientId);
}
