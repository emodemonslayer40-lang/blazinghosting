import 'package:flutter/material.dart';

void main() {
  runApp(const BlazingHostingApp());
}

const _background = Color(0xFF0B0F14);
const _surface = Color(0xFF131A22);
const _surfaceRaised = Color(0xFF19222D);
const _accent = Color(0xFF69E69A);
const _muted = Color(0xFF8B98A7);

class BlazingHostingApp extends StatelessWidget {
  const BlazingHostingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blazing Hosting',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _background,
        colorScheme: const ColorScheme.dark(
          primary: _accent,
          surface: _surface,
          onSurface: Colors.white,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HostingDashboard(),
    );
  }
}

class GameServer {
  GameServer({
    required this.name,
    required this.edition,
    required this.address,
    required this.players,
    required this.capacity,
    required this.memory,
    required this.status,
  });

  final String name;
  final String edition;
  final String address;
  final int players;
  final int capacity;
  final String memory;
  bool status;
}

class HostingDashboard extends StatefulWidget {
  const HostingDashboard({super.key});

  @override
  State<HostingDashboard> createState() => _HostingDashboardState();
}

class _HostingDashboardState extends State<HostingDashboard> {
  int _selectedTab = 0;
  bool _showAdmin = true;
  final List<GameServer> _servers = [
    GameServer(
      name: 'Emerald SMP',
      edition: 'Java Edition',
      address: 'emerald.blazing.host',
      players: 12,
      capacity: 40,
      memory: '4 GB',
      status: true,
    ),
    GameServer(
      name: 'Bedrock Buddies',
      edition: 'Bedrock Edition',
      address: 'bedrock.blazing.host',
      players: 6,
      capacity: 20,
      memory: '2 GB',
      status: true,
    ),
    GameServer(
      name: 'Creative Realm',
      edition: 'Java Edition',
      address: 'creative.blazing.host',
      players: 0,
      capacity: 30,
      memory: '3 GB',
      status: false,
    ),
  ];

  int get _onlinePlayers =>
      _servers.fold(0, (total, server) => total + server.players);

  int get _onlineServers => _servers.where((server) => server.status).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _selectedTab,
          children: [
            _buildOverview(),
            _buildServersPage(),
            _buildAdminPage(),
            _buildSettingsPage(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (index) =>
            setState(() => _selectedTab = index),
        backgroundColor: _surface,
        indicatorColor: _accent.withValues(alpha: 0.15),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.dns_outlined),
            selectedIcon: Icon(Icons.dns),
            label: 'Servers',
          ),
          NavigationDestination(
            icon: Icon(Icons.admin_panel_settings_outlined),
            selectedIcon: Icon(Icons.admin_panel_settings),
            label: 'Admin',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildOverview() {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _buildTopBar(),
              const SizedBox(height: 30),
              Text(
                _showAdmin ? 'Admin dashboard' : 'Your game servers',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.7,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Everything is running smoothly.',
                style: TextStyle(color: _muted, fontSize: 15),
              ),
              const SizedBox(height: 24),
              _buildPlanCard(),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: _buildMetricCard(
                      icon: Icons.dns_rounded,
                      title: 'SERVERS',
                      value: '${_servers.length}',
                      note: '$_onlineServers online',
                      color: _accent,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildMetricCard(
                      icon: Icons.people_alt_rounded,
                      title: 'PLAYERS',
                      value: '$_onlinePlayers',
                      note: 'across all servers',
                      color: const Color(0xFF8CA8FF),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              _buildSectionHeading(
                'Your servers',
                trailing: TextButton(
                  onPressed: () => setState(() => _selectedTab = 1),
                  child: const Text('View all'),
                ),
              ),
              const SizedBox(height: 12),
              ..._servers.take(2).map(_buildServerCard),
              const SizedBox(height: 10),
              _buildQuickActions(),
              const SizedBox(height: 22),
              _buildProviderNotice(),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: _accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.local_fire_department, color: _accent),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'BLAZING HOSTING',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
        ),
        IconButton(
          tooltip: 'Notifications',
          onPressed: () => _showMessage('You’re all caught up.'),
          icon: const Icon(Icons.notifications_none_rounded),
        ),
        PopupMenuButton<bool>(
          tooltip: 'Switch dashboard',
          initialValue: _showAdmin,
          onSelected: (value) => setState(() => _showAdmin = value),
          itemBuilder: (context) => const [
            PopupMenuItem(value: true, child: Text('Admin dashboard')),
            PopupMenuItem(value: false, child: Text('Player dashboard')),
          ],
          child: CircleAvatar(
            radius: 19,
            backgroundColor: _surfaceRaised,
            child: const Text(
              'A',
              style: TextStyle(color: _accent, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPlanCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF17382A), Color(0xFF14251F)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _accent.withValues(alpha: 0.17)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome, color: _accent, size: 19),
              const SizedBox(width: 8),
              const Text(
                'COMMUNITY PLAN',
                style: TextStyle(
                  color: _accent,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.3,
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _accent.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  'DEMO',
                  style: TextStyle(
                    color: _accent,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 17),
          const Text(
            'Your world, your rules.',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          const Text(
            'Manage your Minecraft servers in one place.',
            style: TextStyle(color: Color(0xFFB5C7BB), fontSize: 13),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Icon(Icons.check_circle, size: 16, color: _accent),
              const SizedBox(width: 7),
              const Text(
                'Community hosted',
                style: TextStyle(fontSize: 12, color: Color(0xFFD7E6DC)),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => _showMessage(
                  'Plan and hosting options will be available when your provider is connected.',
                ),
                style: TextButton.styleFrom(foregroundColor: _accent),
                child: const Text('Learn more'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCard({
    required IconData icon,
    required String title,
    required String value,
    required String note,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: Colors.white.withValues(alpha: 0.045)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 17, color: color),
              const SizedBox(width: 7),
              Text(
                title,
                style: const TextStyle(
                  color: _muted,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            value,
            style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 3),
          Text(note, style: const TextStyle(color: _muted, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _buildSectionHeading(String title, {Widget? trailing}) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        const Spacer(),
        if (trailing != null) trailing,
      ],
    );
  }

  Widget _buildServerCard(GameServer server) {
    final statusColor = server.status ? _accent : const Color(0xFF788491);
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: Colors.white.withValues(alpha: 0.045)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.cottage_rounded, color: statusColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      server.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      server.edition,
                      style: const TextStyle(color: _muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              _statusBadge(server.status),
            ],
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: Colors.white.withValues(alpha: 0.055)),
          const SizedBox(height: 13),
          Row(
            children: [
              const Icon(Icons.people_outline, size: 16, color: _muted),
              const SizedBox(width: 6),
              Text(
                '${server.players}/${server.capacity}',
                style: const TextStyle(color: _muted, fontSize: 12),
              ),
              const SizedBox(width: 15),
              const Icon(Icons.memory_rounded, size: 16, color: _muted),
              const SizedBox(width: 6),
              Text(
                server.memory,
                style: const TextStyle(color: _muted, fontSize: 12),
              ),
              const Spacer(),
              IconButton(
                tooltip: 'Server actions',
                visualDensity: VisualDensity.compact,
                onPressed: () => _serverActions(server),
                icon: const Icon(Icons.more_horiz, color: _muted),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(bool online) {
    final color = online ? _accent : const Color(0xFF9099A4);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            online ? 'Online' : 'Offline',
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _createServer,
            icon: const Icon(Icons.add, size: 18),
            label: const Text('New server'),
            style: OutlinedButton.styleFrom(
              foregroundColor: _accent,
              side: BorderSide(color: _accent.withValues(alpha: 0.4)),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => setState(() => _selectedTab = 2),
            icon: const Icon(Icons.admin_panel_settings_outlined, size: 18),
            label: const Text('Admin tools'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white70,
              side: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProviderNotice() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.link_rounded, color: Color(0xFF8CA8FF), size: 19),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Provider connection required',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServersPage() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
      children: [
        _buildPageTitle('Servers', 'Manage your Minecraft worlds'),
        const SizedBox(height: 20),
        ..._servers.map(_buildServerCard),
        const SizedBox(height: 5),
        _buildQuickActions(),
      ],
    );
  }

  Widget _buildAdminPage() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
      children: [
        _buildPageTitle('Admin console', 'Manage your hosting community'),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: _surface,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Platform overview',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 16),
              _adminRow(Icons.dns_outlined, 'Managed servers',
                  '${_servers.length}', _accent),
              _adminRow(Icons.power_settings_new, 'Servers online',
                  '$_onlineServers', const Color(0xFF8CA8FF)),
              _adminRow(Icons.people_alt_outlined, 'Active players',
                  '$_onlinePlayers', const Color(0xFFFFC66E)),
              _adminRow(Icons.cloud_outlined, 'Provider connection',
                  'Not connected', const Color(0xFFFF9E75)),
            ],
          ),
        ),
        const SizedBox(height: 15),
        _buildAdminAction(
          Icons.manage_accounts_outlined,
          'User management',
          'Review and manage hosting accounts',
          () => _showMessage('User management needs a connected provider.'),
        ),
        _buildAdminAction(
          Icons.tune_rounded,
          'Server allocations',
          'Configure limits and server resources',
          () => _showMessage('Allocations need a connected provider.'),
        ),
        _buildAdminAction(
          Icons.shield_outlined,
          'Admin access',
          'Role-based permissions and secure sign-in',
          () => _showMessage('Admin sign-in will be configured with the backend.'),
        ),
        const SizedBox(height: 10),
        _buildProviderNotice(),
      ],
    );
  }

  Widget _buildSettingsPage() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
      children: [
        _buildPageTitle('Settings', 'Account and app preferences'),
        const SizedBox(height: 20),
        _buildAdminAction(
          Icons.person_outline,
          'Account',
          'Admin account and profile details',
          () => _showMessage('Account sign-in will be added with the backend.'),
        ),
        _buildAdminAction(
          Icons.notifications_none,
          'Notifications',
          'Server alerts and player activity',
          () => _showMessage('Notification preferences are not configured yet.'),
        ),
        _buildAdminAction(
          Icons.link_outlined,
          'Pterodactyl panel',
          'Connect your hosting provider securely',
          () => _showMessage(
            'Connect through a backend service; never enter a panel API key in this demo.',
          ),
        ),
        _buildAdminAction(
          Icons.info_outline,
          'About Blazing Hosting',
          'App version 1.0.0',
          () => _showMessage('Blazing Hosting mobile app'),
        ),
      ],
    );
  }

  Widget _buildPageTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 27,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.6,
          ),
        ),
        const SizedBox(height: 6),
        Text(subtitle, style: const TextStyle(color: _muted, fontSize: 14)),
      ],
    );
  }

  Widget _adminRow(IconData icon, String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(label, style: const TextStyle(color: _muted)),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildAdminAction(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(17),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: _surfaceRaised,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: _accent, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: _muted, fontSize: 11),
        ),
        trailing: const Icon(Icons.chevron_right, color: _muted),
      ),
    );
  }

  void _serverActions(GameServer server) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _surface,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(
                server.status ? Icons.stop_circle_outlined : Icons.play_circle,
                color: server.status ? Colors.orangeAccent : _accent,
              ),
              title: Text(server.status ? 'Stop server' : 'Start server'),
              onTap: () {
                Navigator.pop(context);
                setState(() => server.status = !server.status);
                _showMessage(
                  '${server.name} ${server.status ? 'started' : 'stopped'} (demo)',
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.terminal_rounded),
              title: const Text('Open console'),
              onTap: () {
                Navigator.pop(context);
                _showMessage('Console access needs a connected provider.');
              },
            ),
            ListTile(
              leading: const Icon(Icons.copy_rounded),
              title: const Text('Copy server address'),
              onTap: () {
                Navigator.pop(context);
                _showMessage('Server address: ${server.address}');
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _createServer() async {
    final nameController = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _surface,
        title: const Text('Add a server'),
        content: TextField(
          controller: nameController,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(
            labelText: 'Server name',
            hintText: 'My Minecraft world',
          ),
          onSubmitted: (value) => Navigator.pop(context, value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(context, nameController.text.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    nameController.dispose();

    if (name == null || name.isEmpty) return;
    setState(() {
      _servers.add(
        GameServer(
          name: name,
          edition: 'Java Edition',
          address: 'pending.blazing.host',
          players: 0,
          capacity: 20,
          memory: '2 GB',
          status: false,
        ),
      );
    });
    _showMessage('$name added as a demo server.');
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: _surfaceRaised,
        ),
      );
  }
}
