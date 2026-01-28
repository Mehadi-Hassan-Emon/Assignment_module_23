import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
class StudentTask extends StatelessWidget {
  const StudentTask({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       title: Text('StudentTask List'),
       backgroundColor: Colors.teal,
       foregroundColor: Colors.white,
       centerTitle: true,
     ),
      body: StreamBuilder<QuerySnapshot>(
        stream:FirebaseFirestore.instance.collection('students').snapshots() ,
        builder: (context, Snapshot) {
          if(Snapshot.connectionState == ConnectionState.waiting){
            return Center(child: CircularProgressIndicator(),);
          }
          final student = Snapshot.data!.docs;
          return ListView.builder(
            itemCount: 3,
              itemBuilder: (context,index){
                final doc = student [index];
                final data =doc.data() as Map<String,dynamic>;
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  elevation: 4,
                  child: ListTile(
                    leading:  CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage(
                        data['imageurl'] ?? 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTF5-3YjBcXTqKUlOAeUUtuOLKgQSma2wGG1g&s',
                      ),
                    ),
                    title:  Text(
                      "Name : ${data['name']?.toString() ?? 'No name'}",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle:  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Roll : ${data['roll']?.toString() ?? 'No roll'}",
                          style: TextStyle(fontSize: 18),
                        ),
                        Text("Course : ${data['course']?.toString() ?? 'No course'}",
                        style: TextStyle(fontSize: 18),
                        )
                      ],
                    ),
                  ),
                );
              }
          );
        }
      ),
    );
  }
}
