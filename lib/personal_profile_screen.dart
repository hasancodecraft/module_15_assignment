import 'package:flutter/material.dart';

class PersonalProfileScreen extends StatefulWidget {
  const PersonalProfileScreen({super.key});

  @override
  State<PersonalProfileScreen> createState() =>
      _PersonalProfileScreenState();
}

class _PersonalProfileScreenState extends State<PersonalProfileScreen> {
  final String name = 'Md Hasan';
  final String studentId = 'DIU-02422200051';
  final String profession = 'Flutter Developer';
  final String email = 'hasanbdxxx@gmail.com';
  final String phone = '+880 1700 000000';
  final String bio =
      'Curious by nature, creative at heart, and always inspired by the possibilities behind a simple idea.';

  bool isFollowing = false;

  void followProfile() {
    setState(() {
      isFollowing = !isFollowing;
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFollowing
              ? 'You are now following $name'
              : 'You unfollowed $name',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void showProfileDetails() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(
                Icons.person_outline,
                color: Color(0xff0B82F1),
              ),
              SizedBox(width: 8),
              Text('Profile Details'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              profileDetail('Name', name),
              profileDetail('Student ID', studentId),
              profileDetail('Profession', profession),
              profileDetail('Email', email),
              profileDetail('Phone', phone),
              profileDetail('Bio', bio),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget profileDetail(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            color: Color(0xff30343B),
            fontSize: 14,
            height: 1.35,
          ),
          children: [
            TextSpan(
              text: '$title: ',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }

  void showInterestMessage(String interest) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$interest is one of my interests'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 520,
                  ),
                  child: Column(
                    children: [
                      profileCard(),
                      const SizedBox(height: 14),
                      interestsTitle(),
                      const SizedBox(height: 12),
                      interestsSection(constraints.maxWidth),
                      const SizedBox(height: 18),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget profileCard() {
    return Card(
      color: Colors.white,
      elevation: 1.5,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          22,
          24,
          22,
          20,
        ),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 62,
              backgroundImage: AssetImage(
                'assets/images/profile_photo.png',
              ),
            ),
            const SizedBox(height: 14),
            Text(
              name,
              style: const TextStyle(
                color: Color(0xff30343B),
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              profession,
              style: const TextStyle(
                color: Color(0xff9A9DA3),
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              bio,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xff4F555C),
                fontSize: 14,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 18),
            const Divider(
              height: 1,
              color: Color(0xffECECEC),
            ),
            const SizedBox(height: 14),
            contactRow(Icons.email, email),
            const SizedBox(height: 10),
            contactRow(Icons.phone, phone),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: ElevatedButton(
                      onPressed: followProfile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xff0B82F1),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(6),
                        ),
                      ),
                      child: Text(
                        isFollowing ? 'Following' : 'Follow',
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: OutlinedButton(
                      onPressed: showProfileDetails,
                      style: OutlinedButton.styleFrom(
                        foregroundColor:
                            const Color(0xff3D4248),
                        side: const BorderSide(
                          color: Color(0xffD5D5D5),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(6),
                        ),
                      ),
                      child: const Text(
                        'View Profile',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget contactRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: const Color(0xff394047),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xff5A5F65),
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  Widget interestsTitle() {
    return const Row(
      children: [
        Expanded(
          child: Divider(
            color: Color(0xffD7D7D7),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 12,
          ),
          child: Text(
            'Interests',
            style: TextStyle(
              color: Color(0xff3F444A),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: Color(0xffD7D7D7),
          ),
        ),
      ],
    );
  }

  Widget interestsSection(double availableWidth) {
    if (availableWidth < 350) {
      return Column(
        children: [
          InterestCard(
            imagePath: 'assets/images/traveling.png',
            title: 'Traveling',
            description:
                'Exploring new places and learning about different cultures.',
            onPressed: () {
              showInterestMessage('Traveling');
            },
          ),
          const SizedBox(height: 12),
          InterestCard(
            imagePath: 'assets/images/gaming.png',
            title: 'Gaming',
            description:
                'Enjoying strategy and adventure games in free time.',
            onPressed: () {
              showInterestMessage('Gaming');
            },
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: InterestCard(
            imagePath: 'assets/images/traveling.png',
            title: 'Traveling',
            description:
                'Exploring new places and learning about different cultures.',
            onPressed: () {
              showInterestMessage('Traveling');
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: InterestCard(
            imagePath: 'assets/images/gaming.png',
            title: 'Gaming',
            description:
                'Enjoying strategy and adventure games in free time.',
            onPressed: () {
              showInterestMessage('Gaming');
            },
          ),
        ),
      ],
    );
  }
}

class InterestCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;
  final VoidCallback onPressed;

  const InterestCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: AspectRatio(
                aspectRatio: 1.9,
                child: Image.asset(
                  imagePath,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 9),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xff3F444A),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xff777C82),
                fontSize: 12,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 36,
              child: TextButton(
                onPressed: onPressed,
                style: TextButton.styleFrom(
                  foregroundColor:
                      const Color(0xff0B82F1),
                  backgroundColor:
                      const Color(0xffF5F5F5),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(5),
                  ),
                ),
                child: const Text(
                  'View More',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}