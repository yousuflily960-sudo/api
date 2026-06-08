import 'package:api/models/post.dart';

class RemoteServices {
  Future<List<Results>?> getPosts() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    return _getMockData();
  }

  List<Results> _getMockData() {
    return [
      Results(
        id: 1,
        name: 'Tom Cruise',
        popularity: 95.5,
        knownForDepartment: 'Acting',
        profilePath: 'https://i.pravatar.cc/150?img=1',
      ),
      Results(
        id: 2,
        name: 'Emma Stone',
        popularity: 88.3,
        knownForDepartment: 'Acting',
        profilePath: 'https://i.pravatar.cc/150?img=2',
      ),
      Results(
        id: 3,
        name: 'Ryan Gosling',
        popularity: 92.1,
        knownForDepartment: 'Acting',
        profilePath: 'https://i.pravatar.cc/150?img=3',
      ),
      Results(
        id: 4,
        name: 'Scarlett Johansson',
        popularity: 91.7,
        knownForDepartment: 'Acting',
        profilePath: 'https://i.pravatar.cc/150?img=4',
      ),
      Results(
        id: 5,
        name: 'Leonardo DiCaprio',
        popularity: 94.2,
        knownForDepartment: 'Acting',
        profilePath: 'https://i.pravatar.cc/150?img=5',
      ),
      Results(
        id: 6,
        name: 'Meryl Streep',
        popularity: 87.9,
        knownForDepartment: 'Acting',
        profilePath: 'https://i.pravatar.cc/150?img=6',
      ),
      Results(
        id: 7,
        name: 'Angelina Jolie',
        popularity: 86.5,
        knownForDepartment: 'Acting',
        profilePath: 'https://i.pravatar.cc/150?img=7',
      ),
      Results(
        id: 8,
        name: 'Brad Pitt',
        popularity: 93.4,
        knownForDepartment: 'Acting',
        profilePath: 'https://i.pravatar.cc/150?img=8',
      ),
    ];
  }
}
