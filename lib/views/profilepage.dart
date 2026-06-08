import 'package:api/views/imagfullpage.dart';
import 'package:flutter/material.dart';
import 'package:api/models/post.dart';

class ProfilePage extends StatelessWidget {
  final Results person;

  const ProfilePage({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    final imageUrl = person.profilePath;

    return Scaffold(
      appBar: AppBar(title: Text(person.name ?? 'Profile')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (imageUrl != null)
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FullImagePage(imageUrl: imageUrl),
                    ),
                  );
                },
                child: Hero(
                  tag: person.id ?? 0,
                  child: Image.network(
                    imageUrl,
                    width: double.infinity,
                    height: 400,
                    fit: BoxFit.cover,
                  ),
                ),
              )
            else
              Container(
                width: double.infinity,
                height: 400,
                color: Colors.grey[300],
                child: const Icon(
                  Icons.image_not_supported,
                  size: 80,
                  color: Colors.grey,
                ),
              ),

            const SizedBox(height: 20),

            Text(
              person.name ?? '',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              person.knownForDepartment ?? '',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              'Popularity: ${person.popularity ?? 0}',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
