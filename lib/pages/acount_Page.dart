import 'package:flutter/material.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, 
      appBar: AppBar(
        title: const Text("Профил"),
        centerTitle: true,
        backgroundColor: Colors.white, 
        foregroundColor: Colors.black, 
        elevation: 0,
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const CircleAvatar(
              backgroundImage: AssetImage("assets/images/Image (1).png"),
              radius: 28,
            ),
            title: const Text("Саид"),
            subtitle: const Text("+992 8300017627"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          const Divider(),

          ListTile(
            title: const Text("Суроға"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          SwitchListTile(
            title: const Text("Огоҳинома"),
            value: _notifications,
            onChanged: (val) {
              setState(() => _notifications = val);
            },
            activeColor: Colors.green,
          ),
          ListTile(
            title: const Text("Забон"),
            trailing: const Text("TJ"),
            onTap: () {},
          ),
          ListTile(
            title: const Text("Сабт ба қабул"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          ListTile(
            title: const Text("Амалиёти пардохт"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          ListTile(
            title: const Text("Суғуртаи тиббӣ"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          ListTile(
            title: const Text("Пайгирии фармоиш"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          ListTile(
            title: const Text("Кумак"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            title: const Text("Баромадан", style: TextStyle(color: Colors.red)),
            trailing: const Icon(Icons.logout, color: Colors.red),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
