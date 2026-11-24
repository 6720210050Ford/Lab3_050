import 'package:material_ui/material_ui.dart';

import 'participation_model.dart';

class MyParticipationsScreen extends StatelessWidget {
  const MyParticipationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Participations'),
        backgroundColor: const Color.fromARGB(255, 4, 219, 40),
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeaderSection(),
          _buildListSection(),
        ],
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      color: Colors.blue.shade50,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ชื่อผู้ใช้: worrapon 6720210050',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'กิจกรรมที่ลงทะเบียนทั้งหมด: '
            '${mockParticipations.length} รายการ',
            style: const TextStyle(fontSize: 16, color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }

  Widget _buildListSection() {
    return Expanded(
      child: ListView.builder(
        itemCount: mockParticipations.length,
        itemBuilder: (context, index) {
          final item = mockParticipations[index];
          var iconColor = Colors.grey;
          var statusIcon = Icons.help;
          var textColor = Colors.black;

          if (item.status == 'Approved') {
            iconColor = Colors.green;
            statusIcon = Icons.check_circle;
          } else if (item.status == 'Pending') {
            iconColor = Colors.orange;
            statusIcon = Icons.access_time_filled;
          } else if (item.status == 'Rejected') {
            iconColor = Colors.red;
            statusIcon = Icons.cancel;
            textColor = Colors.grey;
          }

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: Icon(statusIcon, color: iconColor, size: 40),
              title: Text(
                item.activityName,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                'วันที่เข้าร่วม: ${item.participantDate}\n'
                'สถานะ: ${item.status}',
              ),
              isThreeLine: true,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${item.activityName}\nรายละเอียด: ${item.description}',
                    ),
                    duration: const Duration(seconds: 3),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
