import 'package:api/models/post.dart';
import 'package:api/services/remote_services.dart';
import 'package:api/views/profilepage.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  List<Results>? posts;
  var isLoaded = false;

  @override
  void initState() {
    super.initState();

    //fetch data from api
    getData();
  }

  getData() async {
    posts = await RemoteServices().getPosts();
    setState(() {
      isLoaded = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Posts')),
      body: Visibility(
        ///if it is loaded
        visible: isLoaded,

        //if it is not loaded then
        replacement: const Center(child: CircularProgressIndicator()),
        child: posts == null || posts!.isEmpty
            ? const Center(child: Text('No actors found'))
            : ListView.builder(
                itemCount: posts?.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    child: ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProfilePage(person: posts![index]),
                          ),
                        );
                      },
                      leading: CircleAvatar(
                        backgroundColor: Colors.grey[300],
                        backgroundImage: posts![index].profilePath != null
                            ? NetworkImage(posts![index].profilePath!)
                            : null,
                        child: posts![index].profilePath == null
                            ? const Icon(Icons.person, color: Colors.grey)
                            : null,
                      ),
                      title: Text(posts![index].name ?? ''),
                      subtitle: Text(posts![index].knownForDepartment ?? ''),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
