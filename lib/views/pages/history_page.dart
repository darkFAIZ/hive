import 'package:flutter/material.dart';
import 'package:hive/data/report_item.dart';

class HistoryPage extends StatelessWidget {
  HistoryPage({super.key});  

  final List<ReportItem> reports = [
    ReportItem(title: 'Infrastructure', date: '07 Aug 2025', location: 'Jl. Arjuna, Palmerah, West Jakarta City, 11480, Indonesia', time: '09:14 AM', status: 'Resolved'),
    ReportItem(title: 'Criminalities', date: '01 Aug 2025', location: 'Jl. Kebon Jeruk Raya, West Jakarta City, 11530, Indonesia', time: '11:32 PM', status: 'In Review'),
    ReportItem(title: 'Harassment', date: '28 Jul 2025', location: 'Jl. Puri Kencana, Kembangan, West Jakarta City, 11610, Indonesia', time: '03:55 PM', status: 'Resolved'),
    ReportItem(title: 'Demonstration', date: '20 Jul 2025', location: 'Jl. S. Parman, Slipi, West Jakarta City, 11410, Indonesia', time: '01:20 PM', status: 'Resolved'),
    ReportItem(title: 'Criminalities', date: '14 Jul 2025', location: 'Jl. Daan Mogot, Cengkareng, West Jakarta City, 11730, Indonesia', time: '08:47 PM', status: 'In Review'),
    ReportItem(title: 'Infrastructure', date: '05 Jul 2025', location: 'Jl. Raya Pos, Kali Deres, West Jakarta City, 11840, Indonesia', time: '10:05 AM', status: 'Pending'),
    ReportItem(title: 'Harassment', date: '28 Jun 2025', location: 'Jl. Grogol Petamburan, West Jakarta City, 11450, Indonesia', time: '06:30 PM', status: 'Resolved'),
    ReportItem(title: 'Demonstration', date: '15 Jun 2025', location: 'Jl. Tomang Raya, Tomang, West Jakarta City, 11440, Indonesia', time: '02:00 PM', status: 'Resolved')
  ];

  Color getStatusColor(String status) {
    switch (status) {
      case 'Resolved': return Colors.blue;
      case 'In Review': return Colors.orange.shade800;
      case 'Pending': return Colors.deepOrange;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: reports.length,
              itemBuilder: (context, index) {
                return exampleCard(reports[index].title, reports[index].date, reports[index].location, reports[index].time, reports[index].status);
            },)
          ),
        ],
      ),
    );
  }

  Widget exampleCard(String title, String date, String location, String time, String status) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.blue)),
              Text(date, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 16, color: Colors.orange),
              const SizedBox(width: 4),
              Expanded(child: Text(location, style: const TextStyle(fontSize: 12, color: Colors.orange))),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.access_time, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(time, style: const TextStyle(color: Colors.grey)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: getStatusColor(status), borderRadius: BorderRadius.circular(12)),
                child: Text(status, style: const TextStyle(color: Colors.white, fontSize: 12)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget placeHolderCard() {
    return Container(
      height: 70,
      margin: EdgeInsets.only(bottom: 12.0),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 255, 183, 145),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
