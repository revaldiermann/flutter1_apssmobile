import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String nama = "Revaldi";
  String email = "revaldi@email.com";

  final TextEditingController namaController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  bool isEdit = false;
  bool isDarkMode = false;

  @override
  void initState() {
    super.initState();
    namaController.text = nama;
    emailController.text = email;
  }

  void simpanData() {
    setState(() {
      nama = namaController.text;
      email = emailController.text;
      isEdit = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 🎨 Dynamic Colors
    Color bgColor = isDarkMode ? const Color(0xFF121212) : const Color(0xFFE8F5E9);
    Color cardColor = isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;
    Color primaryColor = const Color(0xFF2E7D32);
    Color textColor = isDarkMode ? Colors.white : Colors.black;
    Color subText = isDarkMode ? Colors.grey[400]! : Colors.grey;

    return Scaffold(
      backgroundColor: bgColor,

      appBar: AppBar(
        backgroundColor: primaryColor,
        elevation: 0,
        title: const Text("Profil Saya"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              setState(() {
                isDarkMode = !isDarkMode;
              });
            },
          )
        ],
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            width: 400,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                )
              ],
            ),

            child: Column(
              children: [
                // Avatar
                CircleAvatar(
                  radius: 45,
                  backgroundColor: primaryColor,
                  child: const Icon(Icons.person, size: 45, color: Colors.white),
                ),

                const SizedBox(height: 15),

                // ================= VIEW =================
                if (!isEdit) ...[
                  Text(
                    nama,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    email,
                    style: TextStyle(color: subText),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        isEdit = true;
                      });
                    },
                    icon: const Icon(Icons.edit),
                    label: const Text("Edit Profil"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ],

                // ================= EDIT =================
                if (isEdit) ...[
                  const SizedBox(height: 10),

                  TextField(
                    controller: namaController,
                    style: TextStyle(color: textColor),
                    decoration: InputDecoration(
                      labelText: "Nama",
                      labelStyle: TextStyle(color: subText),
                      prefixIcon: const Icon(Icons.person),
                      filled: true,
                      fillColor: isDarkMode
                          ? const Color(0xFF2C2C2C)
                          : const Color(0xFFF1F8E9),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                    controller: emailController,
                    style: TextStyle(color: textColor),
                    decoration: InputDecoration(
                      labelText: "Email",
                      labelStyle: TextStyle(color: subText),
                      prefixIcon: const Icon(Icons.email),
                      filled: true,
                      fillColor: isDarkMode
                          ? const Color(0xFF2C2C2C)
                          : const Color(0xFFF1F8E9),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: simpanData,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text("Simpan"),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              isEdit = false;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text("Batal"),
                        ),
                      ),
                    ],
                  )
                ]
              ],
            ),
          ),
        ),
      ),
    );
  }
}
