import 'package:flutter/material.dart';

class LiveClassTest2 extends StatefulWidget {
  const LiveClassTest2({Key? key}) : super(key: key);

  @override
  LiveClassTest2State createState() => LiveClassTest2State();
}

class LiveClassTest2State extends State<LiveClassTest2> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  /// Pre-loaded contact list
  final List<Map<String, String>> contacts = [
    {'name': 'Ashadujjaman', 'phone': '01835612169'},
    {'name': 'Hanif', 'phone': '01792412921'},
    {'name': 'Abu Hanif', 'phone': '01951021020'},
    {'name': 'Jamal', 'phone': '01844141512'},
    {'name': 'Pappu', 'phone': '01910254421'},
    {'name': 'Sapan', 'phone': '01645103421'},
    {'name': 'Bablu', 'phone': '01771216169'},
  ];

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Contact List',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        backgroundColor: Colors.blueGrey,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            const SizedBox(height: 25),

            /// Name Input
            TextField(
              controller: nameController,
              keyboardType: TextInputType.text,
              cursorColor: Colors.blueGrey,
              decoration: InputDecoration(
                hintText: 'Enter your Name',
                labelText: 'Name',
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.all(20),
              ),
            ),
            const SizedBox(height: 20),

            /// Phone Input
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              cursorColor: Colors.blueGrey,
              decoration: InputDecoration(
                hintText: 'Enter your number',
                labelText: 'Number',
                prefixIcon: const Icon(Icons.phone),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.all(20),
              ),
            ),
            const SizedBox(height: 20),

            /// Add Button
            SizedBox(
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                ),
                onPressed: (){},
                child: const Text('Add'),
              ),
            ),
            const SizedBox(height: 20),

            /// Contact List
            Expanded(
              child: ListView.separated(
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  final contact = contacts[index];
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 3, horizontal: 0), // space কম
                    child: ListTile(
                      leading: const Icon(Icons.person, color: Colors.brown),
                      title: Text(
                        contact['name'] ?? '',
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(contact['phone'] ?? ''),
                      trailing: IconButton(
                        icon: const Icon(Icons.call, color: Colors.blue),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Call now')),
                          );
                        },
                      ),
                    ),
                  );

                },
                separatorBuilder: (context, index) => const Divider(
                    thickness: 1,
                  height: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
