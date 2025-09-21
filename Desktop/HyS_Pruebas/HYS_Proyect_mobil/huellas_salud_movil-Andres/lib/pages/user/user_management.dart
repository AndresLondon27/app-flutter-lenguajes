import 'package:flutter/material.dart';
import '../../models/users.dart';
import '../../services/users_services.dart';
import '../../widgets/appbar.dart';

class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  int _currentFilter = 0; // 0: Usuarios, 1: Estado, 2: Rol
  String _searchQuery = '';
  final UserService _userService = UserService();
  List<User> _users = [];
  List<User> _displayedUsers = [];
  bool _isLoading = true;

  // Roles disponibles - DEBEN coincidir con los roles que vienen de la API
  final List<String> _roles = ['Administrador', 'Veterinario', 'Usuario', 'CLIENTE'];
  final List<String> _statuses = ['Activo', 'Inactivo'];

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    try {
      final users = await _userService.fetchUsers(limit: 50, offset: 0);
      setState(() {
        _users = users;
        _displayedUsers = users;
        _isLoading = false;
        
        // Verificar y agregar roles únicos que vienen de la API
        final uniqueRoles = _users.map((user) => user.role).toSet();
        for (final role in uniqueRoles) {
          if (!_roles.contains(role)) {
            _roles.add(role);
          }
        }
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al cargar usuarios: $e')),
      );
    }
  }

  void _changeUserRole(int index, String newRole) {
    final userToUpdate = _filteredUsers[index];
    
    setState(() {
      _displayedUsers = _displayedUsers.map((user) {
        if (user.documentNumber == userToUpdate.documentNumber) {
          return User(
            name: user.name,
            lastName: user.lastName,
            role: newRole,
            documentNumber: user.documentNumber,
          );
        }
        return user;
      }).toList();

      _users = _users.map((user) {
        if (user.documentNumber == userToUpdate.documentNumber) {
          return User(
            name: user.name,
            lastName: user.lastName,
            role: newRole,
            documentNumber: user.documentNumber,
          );
        }
        return user;
      }).toList();
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Rol de ${userToUpdate.name} actualizado a $newRole')),
    );
  }

  void _changeUserStatus(int index, String newStatus) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Estado de ${_filteredUsers[index].name} actualizado a $newStatus')),
    );
  }

  List<User> get _filteredUsers {
    if (_searchQuery.isEmpty) {
      return _displayedUsers;
    }
    return _displayedUsers.where((user) =>
      user.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
      user.lastName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
      user.role.toLowerCase().contains(_searchQuery.toLowerCase()) ||
      user.documentNumber.toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Gestión de Usuarios',
        showBackButton: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Barra de búsqueda
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Buscar usuarios...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                  ),
                ),
               
                // Botones de filtro
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    FilterButton(
                      text: 'USUARIOS',
                      isActive: _currentFilter == 0,
                      onTap: () => setState(() => _currentFilter = 0),
                    ),
                    FilterButton(
                      text: 'ESTADO',
                      isActive: _currentFilter == 1,
                      onTap: () => setState(() => _currentFilter = 1),
                    ),
                    FilterButton(
                      text: 'ROL',
                      isActive: _currentFilter == 2,
                      onTap: () => setState(() => _currentFilter = 2),
                    ),
                  ],
                ),
               
                const SizedBox(height: 16),
               
                // Encabezados de la tabla
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          'Usuarios',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Estado',
                          style: TextStyle(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Rol',
                          style: TextStyle(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
               
                const Divider(thickness: 1.5),
               
                // Lista de usuarios
                Expanded(
                  child: _filteredUsers.isEmpty
                      ? const Center(
                          child: Text('No se encontraron usuarios'),
                        )
                      : ListView.builder(
                          itemCount: _filteredUsers.length,
                          itemBuilder: (context, index) {
                            final user = _filteredUsers[index];
                            return UserListItem(
                              user: user,
                              onRoleChanged: (newRole) => _changeUserRole(index, newRole),
                              onStatusChanged: (newStatus) => _changeUserStatus(index, newStatus),
                              roles: _roles,
                              statuses: _statuses,
                              showRoleOptions: _currentFilter == 2,
                              showStatusOptions: _currentFilter == 1,
                            );
                          },
                        ),
                ),
               
                // Navegación de páginas
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (int i = 1; i <= 3; i++)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: Container(
                            width: 30,
                            height: 30,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: i == 1 ? Theme.of(context).primaryColor : Colors.transparent,
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Text(
                              i.toString(),
                              style: TextStyle(
                                color: i == 1 ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(width: 8),
                      const Text('...'),
                      const SizedBox(width: 8),
                      for (int i = 67; i <= 68; i++)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: Container(
                            width: 30,
                            height: 30,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(color: Colors.grey),
                            ),
                            child: Text(i.toString()),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class FilterButton extends StatelessWidget {
  final String text;
  final bool isActive;
  final VoidCallback onTap;

  const FilterButton({
    super.key,
    required this.text,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Theme.of(context).primaryColor : Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class UserListItem extends StatelessWidget {
  final User user;
  final Function(String) onRoleChanged;
  final Function(String) onStatusChanged;
  final List<String> roles;
  final List<String> statuses;
  final bool showRoleOptions;
  final bool showStatusOptions;

  const UserListItem({
    super.key,
    required this.user,
    required this.onRoleChanged,
    required this.onStatusChanged,
    required this.roles,
    required this.statuses,
    required this.showRoleOptions,
    required this.showStatusOptions,
  });

  @override
  Widget build(BuildContext context) {
    // Asegurarse de que el rol del usuario existe en la lista de roles
    final currentRole = roles.contains(user.role) ? user.role : roles.first;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${user.name} ${user.lastName}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user.documentNumber,
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: showStatusOptions
                    ? DropdownButton<String>(
                        value: 'Activo',
                        onChanged: (newStatus) {
                          if (newStatus != null) {
                            onStatusChanged(newStatus);
                          }
                        },
                        items: statuses.map((status) {
                          return DropdownMenuItem<String>(
                            value: status,
                            child: Center(child: Text(status)),
                          );
                        }).toList(),
                        underline: Container(),
                        isExpanded: true,
                      )
                    : const Text(
                        'Activo',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
              Expanded(
                child: showRoleOptions
                    ? DropdownButton<String>(
                        value: currentRole,
                        onChanged: (newRole) {
                          if (newRole != null) {
                            onRoleChanged(newRole);
                          }
                        },
                        items: roles.map((role) {
                          return DropdownMenuItem<String>(
                            value: role,
                            child: Center(child: Text(role)),
                          );
                        }).toList(),
                        underline: Container(),
                        isExpanded: true,
                      )
                    : Text(
                        user.role,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: user.role == 'Administrador' 
                            ? Colors.red 
                            : user.role == 'Veterinario'
                              ? Colors.blue
                              : Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ],
          ),
          const Divider(),
        ],
      ),
    );
  }
}