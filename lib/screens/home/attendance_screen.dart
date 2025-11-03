import 'package:flutter/material.dart';
import '/models/attendance_model.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _opacityAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _getCardColor(String status, bool isCheckIn) {
    if (status == "Izin") return Colors.amber[600]!;
    if (status == "Late") return Colors.orange[700]!;
    return isCheckIn
        ? const Color(0xFF1E88E5)
        : const Color(0xFF263238);
  }

  IconData _getIcon(String status, bool isCheckIn) {
    if (status == "Izin") return Icons.airplane_ticket_rounded;
    if (status == "Late") return Icons.access_time_rounded;
    return isCheckIn ? Icons.login_rounded : Icons.logout_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F5F9),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return FadeTransition(
            opacity: _opacityAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: dummyAttendance.length,
                itemBuilder: (context, index) {
                  final attendance = dummyAttendance[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (index == 0 ||
                          dummyAttendance[index - 1].date != attendance.date)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            attendance.date,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                        ),

                      _AnimatedAttendanceCard(
                        delay: index * 200, // delay animasi antar card
                        title: "Check-in Time",
                        time: attendance.checkIn,
                        device: "iPhone X2",
                        owner: "Rusman’s iPhone",
                        isCheckIn: true,
                        status: attendance.status,
                        cardColor: _getCardColor(attendance.status, true),
                        icon: _getIcon(attendance.status, true),
                      ),
                      const SizedBox(height: 8),
                      _AnimatedAttendanceCard(
                        delay: index * 200 + 100,
                        title: "Check-out Time",
                        time: attendance.checkOut,
                        device: "iPhone X2",
                        owner: "Rusman’s iPhone",
                        isCheckIn: false,
                        status: attendance.status,
                        cardColor: _getCardColor(attendance.status, false),
                        icon: _getIcon(attendance.status, false),
                      ),
                      const SizedBox(height: 16),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AnimatedAttendanceCard extends StatefulWidget {
  final int delay;
  final String title;
  final String time;
  final String device;
  final String owner;
  final bool isCheckIn;
  final String status;
  final Color cardColor;
  final IconData icon;

  const _AnimatedAttendanceCard({
    required this.delay,
    required this.title,
    required this.time,
    required this.device,
    required this.owner,
    required this.isCheckIn,
    required this.status,
    required this.cardColor,
    required this.icon,
  });

  @override
  State<_AnimatedAttendanceCard> createState() =>
      _AnimatedAttendanceCardState();
}

class _AnimatedAttendanceCardState extends State<_AnimatedAttendanceCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fade = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));

    _slide = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: Container(
          decoration: BoxDecoration(
            color: widget.cardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(widget.icon, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.title,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 13)),
                    Text(widget.time,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.phone_iphone_rounded,
                            color: Colors.white70, size: 16),
                        const SizedBox(width: 6),
                        Text(widget.device,
                            style: const TextStyle(color: Colors.white)),
                        const SizedBox(width: 6),
                        const Icon(Icons.circle,
                            color: Colors.green, size: 8),
                      ],
                    ),
                    Text(
                      "${widget.owner} • Just Now",
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
