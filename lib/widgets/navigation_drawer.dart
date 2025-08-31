import 'package:flutter/material.dart';


class CustomNavigationDrawer extends StatelessWidget {
  final Function(int) onScreenSelected;
  final Function(BuildContext) showAboutDialog;


  const CustomNavigationDrawer({
    super.key,
    required this.onScreenSelected,
    required this.showAboutDialog,
  });


  @override
  Widget build(BuildContext context) {
    return NavigationDrawer(
      children: [
        DrawerHeader(
          decoration: BoxDecoration(
            color: Colors.blue[800],
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Icon(
                  Icons.code,
                  color: Colors.blue,
                  size: 30,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Menú Principal',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        ListTile(
          leading: const Icon(Icons.list, color: Colors.blue),
          title: const Text('Vista de Lista'),
          onTap: () {
            onScreenSelected(0);
            Navigator.pop(context);
          },
        ),
        ListTile(
          leading: const Icon(Icons.view_module, color: Colors.green),
          title: const Text('Vista de Tarjetas'),
          onTap: () {
            onScreenSelected(1);
            Navigator.pop(context);
          },
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.info, color: Colors.grey),
          title: const Text('Acerca de'),
          onTap: () {
            Navigator.pop(context);
            showAboutDialog(context);
          },
        ),
      ],
    );
  }
}