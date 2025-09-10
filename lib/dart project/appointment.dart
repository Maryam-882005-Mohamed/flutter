import 'doctor.dart';
import 'patient.dart';
class Appointment{
  late String date;
  late String time;
  late Doctor doctor;
  late Patient patient;
  void displayAppointmentInfo(){
    print("Date: $date");
    print("Time: $time");
    print("Doctor: ${doctor.name}");
    print("Patient: ${patient.name}");
  }
}