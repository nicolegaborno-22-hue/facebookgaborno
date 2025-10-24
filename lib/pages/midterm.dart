import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: const [
          Icon(Icons.more_vert),
          SizedBox(width: 10),
          Icon(Icons.search),
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text('Today', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const NotificationTile(
              avatar: 'assets/profile/prof1.jpg',
              title: 'Learn how Meta will use your info in new ways to personalize your experiences.',
              subtitle: '16h',
            ),
            const NotificationTile(
              avatar: 'assets/profile/prof2.jpg',
              title: '5 Unknown Facts recently shared 1 post.',
              subtitle: '20h',
            ),
            const NotificationTile(
              avatar: 'assets/profile/prof3.jpg',
              title: 'Fandango posted a new reel: "Diego Luna, Jennifer Lopez, and Tonatiuh star in #KissOfTheSpiderWoman."',
              subtitle: '2h',
            ),

            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text('Earlier', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const NotificationTile(
              avatar: 'assets/profile/prof4.jpg',
              title: '9GAG posted a new reel: "White cat licks black cat."',
              subtitle: '1d',
            ),
            const NotificationTile(
              avatar: 'assets/profile/prof5.jpg',
              title: 'All Def Music posted a new reel: "#JimJones, #Fabolous & #Maino discuss being called an #OldYN."',
              subtitle: '2d',
            ),
            const NotificationTile(
              avatar: 'assets/myday/myday5.jpg',
              title: 'LADbible posted a new reel: "Cat saves baby from a wild leopard 🐱🐆."',
              subtitle: '2d',
            ),

            const SizedBox(height: 10),
            Center(
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('See previous notifications'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final String avatar;
  final String title;
  final String subtitle;

  const NotificationTile({
    super.key,
    required this.avatar,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(backgroundImage: AssetImage(avatar)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.more_vert),
    );
  }
}
