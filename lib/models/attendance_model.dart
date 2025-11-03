class Attendance {
  final String date;
  final String checkIn;
  final String checkOut;
  final String status;

  Attendance({
    required this.date,
    required this.checkIn,
    required this.checkOut,
    required this.status,
  });
}

List<Attendance> dummyAttendance = [
  Attendance(date: "2025-10-15", checkIn: "08:05", checkOut: "17:00", status: "Present"),
  Attendance(date: "2025-10-16", checkIn: "08:45", checkOut: "17:00", status: "Late"),
  Attendance(date: "2025-10-17", checkIn: "-", checkOut: "-", status: "Absent"),
  Attendance(date: "2025-10-18", checkIn: "08:00", checkOut: "17:15", status: "Present"),
];
