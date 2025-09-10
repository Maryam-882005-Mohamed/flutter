import 'doctor.dart';
import 'patient.dart';
import 'appointment.dart';
class Hospital{
  List<Doctor> doctors = [];
  List<Patient> patients = [];
  List<Appointment> appointments = [];
  void addDoctor(Doctor doctor) {
    doctors.add(doctor);
  }
  void addPatient(Patient patient) {
    patients.add(patient);
  }
  void addAppointment(Appointment appointment) {
    appointments.add(appointment);
  }
  void ShowAllAppointments(){
    appointments.forEach((appointment) {
      appointment.displayAppointmentInfo();
      print("-----------------");
    });
  }

}