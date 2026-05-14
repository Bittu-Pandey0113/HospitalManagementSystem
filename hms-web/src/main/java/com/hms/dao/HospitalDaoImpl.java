package com.hms.dao;

import com.hms.dto.Appointment;
import com.hms.dto.Doctor;
import com.hms.dto.Patient;
import com.hms.util.JPAUtil;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.EntityTransaction;
import java.util.List;

@Repository
public class HospitalDaoImpl implements HospitalDao {

    /* ─────────── PATIENT ─────────── */

    @Override
    public void addPatient(Patient p) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction et = em.getTransaction();
        try {
            et.begin();
            em.persist(p);
            et.commit();
        } catch (Exception e) {
            if (et.isActive()) et.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    @Override
    public List<Patient> viewPatients() {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.createQuery("from Patient", Patient.class).getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public Patient searchPatient(int id) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.find(Patient.class, id);
        } finally {
            em.close();
        }
    }

    @Override
    public void deletePatient(int id) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction et = em.getTransaction();
        try {
            Patient p = em.find(Patient.class, id);
            if (p == null) throw new RuntimeException("Patient not found with id: " + id);
            et.begin();
            em.remove(p);
            et.commit();
        } catch (Exception e) {
            if (et.isActive()) et.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    /* ─────────── DOCTOR ─────────── */

    @Override
    public void addDoctor(Doctor d) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction et = em.getTransaction();
        try {
            et.begin();
            em.persist(d);
            et.commit();
        } catch (Exception e) {
            if (et.isActive()) et.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    @Override
    public List<Doctor> viewDoctors() {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.createQuery("from Doctor", Doctor.class).getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public Doctor searchDoctor(int id) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.find(Doctor.class, id);
        } finally {
            em.close();
        }
    }

    @Override
    public void deleteDoctor(int id) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction et = em.getTransaction();
        try {
            Doctor d = em.find(Doctor.class, id);
            if (d == null) throw new RuntimeException("Doctor not found with id: " + id);
            et.begin();
            em.remove(d);
            et.commit();
        } catch (Exception e) {
            if (et.isActive()) et.rollback();
            throw e;
        } finally {
            em.close();
        }
    }

    /* ─────────── APPOINTMENT ─────────── */

    @Override
    public String bookAppointment(int patientId, int doctorId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction et = em.getTransaction();
        try {
            Patient p = em.find(Patient.class, patientId);
            Doctor  d = em.find(Doctor.class, doctorId);

            if (p == null) return "ERROR: Patient not found";
            if (d == null) return "ERROR: Doctor not found";
            if (!d.isAvailable()) return "ERROR: Doctor is not available (fully booked)";

            List<Appointment> existing = em.createQuery(
                    "select a from Appointment a where a.patient.id=:pid and a.doctor.id=:did and a.status='BOOKED'",
                    Appointment.class)
                    .setParameter("pid", patientId)
                    .setParameter("did", doctorId)
                    .getResultList();

            if (!existing.isEmpty()) return "ERROR: Appointment already booked with this doctor";

            int token = d.getCurrentToken() + 1;
            d.setCurrentToken(token);
            if (token >= 3) d.setAvailable(false);

            Appointment ap = new Appointment();
            ap.setPatient(p);
            ap.setDoctor(d);
            ap.setTokenNumber(token);
            ap.setStatus("BOOKED");

            et.begin();
            em.persist(ap);
            em.merge(d);
            et.commit();

            return "SUCCESS: Appointment booked! Token Number: " + token;
        } catch (Exception e) {
            if (et.isActive()) et.rollback();
            return "ERROR: " + e.getMessage();
        } finally {
            em.close();
        }
    }

    @Override
    public String cancelAppointment(int appointmentId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        EntityTransaction et = em.getTransaction();
        try {
            Appointment ap = em.find(Appointment.class, appointmentId);
            if (ap == null) return "ERROR: Appointment not found";
            if ("CANCELLED".equals(ap.getStatus())) return "ERROR: Appointment already cancelled";

            Doctor d = ap.getDoctor();
            int cancelledToken = ap.getTokenNumber();

            et.begin();

            // Shift tokens down for remaining booked appointments
            List<Appointment> list = em.createQuery(
                    "select a from Appointment a where a.doctor.id=:did and a.status='BOOKED'",
                    Appointment.class)
                    .setParameter("did", d.getId())
                    .getResultList();

            for (Appointment a : list) {
                if (a.getTokenNumber() > cancelledToken) {
                    a.setTokenNumber(a.getTokenNumber() - 1);
                    em.merge(a);
                }
            }

            d.setCurrentToken(Math.max(0, d.getCurrentToken() - 1));
            d.setAvailable(true);

            ap.setStatus("CANCELLED");
            ap.setDoctor(null);
            ap.setPatient(null);
            ap.setTokenNumber(0);

            em.merge(d);
            em.merge(ap);
            et.commit();

            return "SUCCESS: Appointment cancelled successfully";
        } catch (Exception e) {
            if (et.isActive()) et.rollback();
            return "ERROR: " + e.getMessage();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Appointment> viewAppointments() {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.createQuery("select a from Appointment a", Appointment.class).getResultList();
        } finally {
            em.close();
        }
    }

    @Override
    public List<Appointment> viewAppointmentsByPatient(int patientId) {
        EntityManager em = JPAUtil.getEntityManagerFactory().createEntityManager();
        try {
            return em.createQuery(
                    "select a from Appointment a where a.patient.id=:pid",
                    Appointment.class)
                    .setParameter("pid", patientId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}
