import 'package:flutter/material.dart';
import '../pages/user/user_management.dart'; // Importa la nueva pantalla

class CustomDrawer extends StatelessWidget {
  final String username;
  final Function(int) onItemSelected;
  final VoidCallback onLogout;
  final int currentIndex;

  const CustomDrawer({
    super.key,
    required this.username,
    required this.onItemSelected,
    required this.onLogout,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _buildHeader(context),
          _buildMenuItems(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return DrawerHeader(
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).primaryColor,
            Theme.of(context).primaryColor.withOpacity(0.8),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              size: 40,
              color: Colors.blue,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            username,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'usuario@demo.com',
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItems(BuildContext context) {
    return Column(
      children: [
        _buildListTile(
          context,
          Icons.home,
          'Inicio',
          0,
          currentIndex == 0,
        ),
        _buildListTile(
          context,
          Icons.person,
          'Mi Perfil',
          3,
          currentIndex == 3,
        ),
        _buildListTile(
          context,
          Icons.settings,
          'Configuración',
          1,
          currentIndex == 1,
        ),
        const Divider(),
        // Nueva opción de gestión de usuarios
        ListTile(
          leading: Icon(Icons.people, color: Colors.grey[700]),
          title: const Text('Gestión de Usuarios'),
          onTap: () {
            Navigator.pop(context);
            Navigator.push(context, MaterialPageRoute(builder: (context) => const UserManagementScreen()));
          },
        ),
        // Pantallas que NO están en el BottomNavigationBar - usar Navigator.push
        ListTile(
          leading: Icon(Icons.notifications, color: Colors.grey[700]),
          title: const Text('Notificaciones'),
          onTap: () {
            Navigator.pop(context); // Cierra el drawer
            // Navigator.push(context, MaterialPageRoute(builder: (context) => NotificationsScreen()));
            _showComingSoonSnackbar(context, 'Notificaciones');
          },
        ),
        ListTile(
          leading: Icon(Icons.help, color: Colors.grey[700]),
          title: const Text('Ayuda'),
          onTap: () {
            Navigator.pop(context);
            // Navigator.push(context, MaterialPageRoute(builder: (context) => HelpScreen()));
            _showComingSoonSnackbar(context, 'Ayuda');
          },
        ),
        ListTile(
          leading: Icon(Icons.info, color: Colors.grey[700]),
          title: const Text('Acerca de'),
          onTap: () {
            Navigator.pop(context);
            // Navigator.push(context, MaterialPageRoute(builder: (context) => AboutScreen()));
            _showComingSoonSnackbar(context, 'Acerca de');
          },
        ),
        _buildListTile(
          context,
          Icons.shopping_cart,
          'Productos',
          2,
          currentIndex == 2,
        ),
        const Divider(),
        _buildLogoutTile(context),
      ],
    );
  }

  Widget _buildListTile(
    BuildContext context,
    IconData icon,
    String title,
    int index,
    bool isSelected,
  ) {
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Theme.of(context).primaryColor : Colors.grey[700]
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          color: isSelected ? Theme.of(context).primaryColor : Colors.black87,
        ),
      ),
      trailing: isSelected
        ? Icon(
            Icons.arrow_right,
            color: Theme.of(context).primaryColor,
            size: 20,
          )
          : null,
      onTap: () => onItemSelected(index),
      selected: isSelected,
      selectedTileColor: Theme.of(context).primaryColor.withOpacity(0.1),
    );
  }

  Widget _buildLogoutTile(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.logout, color: Colors.red),
      title: const Text(
        'Cerrar Sesión',
        style: TextStyle(color: Colors.red),
      ),
      onTap: () {
        Navigator.pop(context);
        onLogout();
      },
    );
  }

  // Función auxiliar para mostrar mensaje de "próximamente"
  void _showComingSoonSnackbar(BuildContext context, String featureName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$featureName - Próximamente'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}