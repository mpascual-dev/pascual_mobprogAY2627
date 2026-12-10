import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _selectedTab = 0;
  bool _isFollowing = false;
  int _likes = 100;

  final String _profileName = 'Mherylle Ann Pascual';

  final List<String> _photos = const [
    'assets/images/post_image.png',
    'assets/images/canada.png',
    'assets/images/profile_mherylle.png',
    'assets/images/profile_iris.png',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 175,
            child: Image.asset(
              'assets/images/canada.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: AppColors.darkPrimary,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Transform.translate(
                  offset: const Offset(0, -42),
                  child: CircleAvatar(
                    radius: 55,
                    backgroundColor: AppColors.white,
                    child: const CircleAvatar(
                      radius: 51,
                      backgroundImage:
                          AssetImage('assets/images/profile_mherylle.png'),
                    ),
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -30),
                  child: Column(
                    children: [
                      Text(
                        _profileName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '1,250 Followers  ·  350 Following',
                        style: TextStyle(color: AppColors.grey),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                setState(() => _isFollowing = !_isFollowing);
                              },
                              icon: Icon(
                                _isFollowing ? Icons.check : Icons.person_add,
                              ),
                              label: Text(
                                _isFollowing ? 'Following' : 'Follow',
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.facebookBlue,
                                foregroundColor: AppColors.white,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.message_outlined),
                              label: const Text('Message'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.facebookBlue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Row(
            children: [
              _tabButton('Posts', 0),
              _tabButton('About', 1),
              _tabButton('Photos', 2),
            ],
          ),
          const Divider(height: 1),
          if (_selectedTab == 0) _buildPosts(),
          if (_selectedTab == 1) _buildAbout(),
          if (_selectedTab == 2) _buildPhotos(),
        ],
      ),
    );
  }

  Widget _tabButton(String label, int index) {
    final selected = _selectedTab == index;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: selected
                    ? AppColors.facebookBlue
                    : Colors.transparent,
                width: 3,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? AppColors.facebookBlue : AppColors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPosts() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: NewsFeedCard(
        authorName: 'Mherylle Pascual',
        date: 'December 10, 2026',
        text: 'Enjoying the little moments and making new memories.',
        likes: _likes,
        profileImage: 'assets/images/profile_mherylle.png',
        imageAsset: 'assets/images/post_image.png',
        onLike: () => setState(() => _likes++),
      ),
    );
  }

  Widget _buildAbout() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'About',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _aboutRow(Icons.school, 'Studied at National University Manila'),
          _aboutRow(
            Icons.menu_book,
            'Bachelor of Science in Information Technology',
          ),
          _aboutRow(Icons.work_outline, 'Student'),
          _aboutRow(Icons.location_on_outlined, 'Philippines'),
        ],
      ),
    );
  }

  Widget _aboutRow(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: AppColors.grey),
          const SizedBox(width: 12),
          Expanded(child: Text(label)),
        ],
      ),
    );
  }

  Widget _buildPhotos() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _photos.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
        ),
        itemBuilder: (context, index) {
          return Image.asset(
            _photos[index],
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: AppColors.lightGrey,
              child: const Icon(Icons.image_not_supported_outlined),
            ),
          );
        },
      ),
    );
  }
}
