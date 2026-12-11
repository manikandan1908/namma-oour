import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'messages_screen.dart';
import 'profile_screen.dart';
import 'workers_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _selectedLocation = 'All Locations';

  void _updateLocation(String location) {
    setState(() => _selectedLocation = location);
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeFeedView(
        selectedLocation: _selectedLocation,
        onLocationChanged: _updateLocation,
        onOpenWorkers: () => setState(() => _selectedIndex = 3),
      ),
      const ProfileScreen(),
      const MessagesScreen(),
      WorkersScreen(
        selectedLocation: _selectedLocation,
        onLocationChanged: _updateLocation,
      ),
    ];

    return Scaffold(
      body: screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          selectedItemColor: const Color(0xFF1955D1),
          unselectedItemColor: const Color(0xFF64748B),
          showSelectedLabels: true,
          showUnselectedLabels: true,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(FontAwesomeIcons.house),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(FontAwesomeIcons.user),
              label: 'Profile',
            ),
            BottomNavigationBarItem(
              icon: Icon(FontAwesomeIcons.message),
              label: 'Messages',
            ),
            BottomNavigationBarItem(
              icon: Icon(FontAwesomeIcons.briefcase),
              label: 'Job',
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF1955D1),
        shape: const CircleBorder(),
        child: const Icon(FontAwesomeIcons.plus, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}

class HomeFeedView extends StatelessWidget {
  final String selectedLocation;
  final ValueChanged<String> onLocationChanged;
  final VoidCallback onOpenWorkers;

  const HomeFeedView({
    super.key,
    required this.selectedLocation,
    required this.onLocationChanged,
    required this.onOpenWorkers,
  });

  @override
  Widget build(BuildContext context) {
    final bool showAll = selectedLocation == 'All Locations';
    return Scaffold(
      appBar: AppBar(
        title: RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
            children: [
              TextSpan(text: 'Namma '),
              TextSpan(text: 'Oour', style: TextStyle(color: Color(0xFFEF3D56))),
            ],
          ),
        ),
        actions: [
          InkWell(
            onTap: () => showLocationSelectorSheet(
              context,
              currentLocation: selectedLocation,
              onSelected: onLocationChanged,
            ),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFBFDBFE)),
              ),
              child: Row(
                children: [
                  const Icon(FontAwesomeIcons.locationDot, size: 12, color: Color(0xFF1955D1)),
                  const SizedBox(width: 4),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 105),
                    child: Text(
                      selectedLocation,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, color: Color(0xFF1955D1), fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            icon: const Icon(FontAwesomeIcons.magnifyingGlass, size: 18),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(FontAwesomeIcons.circleUser, size: 22),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen()));
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              InkWell(
                onTap: () => showLocationSelectorSheet(
                  context,
                  currentLocation: selectedLocation,
                  onSelected: onLocationChanged,
                ),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5FD),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFDBEAFE)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(FontAwesomeIcons.mapPin, size: 14, color: Color(0xFFEF3D56)),
                          const SizedBox(width: 6),
                          Text(
                            'Showing people in: $selectedLocation',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1E293B)),
                          ),
                        ],
                      ),
                      const Text(
                        'Change',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF1955D1)),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (showAll || selectedLocation == 'T. Nagar, Chennai') ...[
                _buildPostCard(
                  context,
                  user: 'Dinakaran Daily',
                  avatarText: 'D',
                  avatarColor: Colors.blue,
                  tag: 'Breaking News',
                  location: 'T. Nagar, Chennai',
                  time: '2h ago',
                  content: 'Tamil Nadu updates: Heavy rains expected in coastal districts tomorrow. Stay safe!',
                  imageUrl: 'https://images.unsplash.com/photo-1584483766114-2cea6facdf57?auto=format&fit=crop&q=80&w=400&h=200',
                ),
                const SizedBox(height: 16),
              ],
              if (showAll || selectedLocation == 'RS Puram, Coimbatore') ...[
                _buildPostCard(
                  context,
                  user: 'Sports Now',
                  avatarText: 'S',
                  avatarColor: Colors.green,
                  tag: 'Sports News',
                  location: 'RS Puram, Coimbatore',
                  time: '5h ago',
                  content: 'Thrilling match tonight! India secures a massive win in the T20 final match. 🏏🔥',
                  imageUrl: 'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?auto=format&fit=crop&q=80&w=400&h=200',
                ),
                const SizedBox(height: 16),
              ],
              if (showAll || selectedLocation == 'Adyar, Chennai') ...[
                _buildSuggestionCard(
                  context,
                  user: 'Suresh Velan',
                  avatarText: 'S',
                  avatarColor: Colors.orange,
                  mutuals: '5 mutual friends • Adyar, Chennai',
                ),
                const SizedBox(height: 16),
              ],
              Card(
                elevation: 0,
                color: const Color(0xFFEFF6FF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: Color(0xFFBFDBFE)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Need an Electrician or Plumber?',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'View rated local workers & book instantly.',
                              style: TextStyle(fontSize: 12, color: Color(0xFF475569)),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: onOpenWorkers,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1955D1),
                          foregroundColor: Colors.white,
                          shape: const StadiumBorder(),
                        ),
                        child: const Text('Explore'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 100), // Space for bottom nav
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPostCard(BuildContext context, {
    required String user,
    required String avatarText,
    required Color avatarColor,
    required String tag,
    required String location,
    required String time,
    required String content,
    String? imageUrl,
  }) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: avatarColor.withOpacity(0.1),
              child: Text(avatarText, style: TextStyle(color: avatarColor, fontWeight: FontWeight.bold)),
            ),
            title: Row(
              children: [
                Flexible(child: Text(user, style: const TextStyle(fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(FontAwesomeIcons.locationDot, size: 10, color: Color(0xFF1955D1)),
                      const SizedBox(width: 3),
                      Text(location, style: const TextStyle(fontSize: 10, color: Color(0xFF1955D1), fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              ],
            ),
            subtitle: Text('$time • $tag', style: const TextStyle(fontSize: 12)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(content),
          ),
          if (imageUrl != null) ...[
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              child: Image.network(
                imageUrl,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ],
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(FontAwesomeIcons.thumbsUp, size: 16, color: Color(0xFF64748B)),
                  label: const Text('Like', style: TextStyle(color: Color(0xFF64748B))),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(FontAwesomeIcons.comment, size: 16, color: Color(0xFF64748B)),
                  label: const Text('Comment', style: TextStyle(color: Color(0xFF64748B))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionCard(BuildContext context, {
    required String user,
    required String avatarText,
    required Color avatarColor,
    required String mutuals,
  }) {
    return Card(
      elevation: 0,
      color: const Color(0xFFF1F5FD),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: avatarColor.withOpacity(0.1),
              child: Text(avatarText, style: TextStyle(color: avatarColor, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(user, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(mutuals, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1955D1),
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 20),
              ),
              child: const Text('Link', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
