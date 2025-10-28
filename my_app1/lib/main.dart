import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Login Navigation Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}


class _LoginPageState extends State<LoginPage> {
  final TextEditingController loginController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    loginController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _login() {
    String loginValue = loginController.text.trim();
    String passwordValue = passwordController.text.trim(); // you can use this for real auth later

    // ✅ Check if root (Admin)
    if (loginValue == 'root') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AdminLandingPage()),
      );
      return;
    }

    // ✅ Check if number (Student)
    if (RegExp(r'^[0-9]+$').hasMatch(loginValue)) {
      int number = int.parse(loginValue);
      if (number >= 2018000000 && number <= 2025999999) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const StudentLandingPage()),
        );
        return;
      } else {
        _showError('Student ID out of range ❌');
        return;
      }
    }

    // ✅ Check if alphabet (Staff)
    if (RegExp(r'^[a-zA-Z]+$').hasMatch(loginValue)) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const StaffLandingPage()),
      );
      return;
    }

    _showError('Invalid input ❌');
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.lock_outline, size: 100, color: Colors.blue),
                const SizedBox(height: 30),
                const Text(
                  "Login",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),

                TextFormField(
                  controller: loginController,
                  decoration: InputDecoration(
                    labelText: 'ID / Username',
                    prefixIcon: const Icon(Icons.person_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) =>
                      (value == null || value.isEmpty) ? 'Please enter ID or username' : null,
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (value) =>
                      (value == null || value.isEmpty) ? 'Please enter your password' : null,
                ),
                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _login();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Login',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//
// 🌟 Student Landing Page
//
class StudentLandingPage extends StatelessWidget {
  const StudentLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Landing Page')),
      body: const Center(
        child: Text(
          'Welcome Student 👨‍🎓',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

//
// 🌟 Staff Landing Page
//
class StaffLandingPage extends StatelessWidget {
  const StaffLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Staff Landing Page')),
      body: const Center(
        child: Text(
          'Welcome Staff 👩‍🏫',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

//
// 🌟 Admin Landing Page
//
class AdminLandingPage extends StatelessWidget {
  const AdminLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Landing Page')),
      body: const Center(
        child: Text(
          'Welcome Admin 👑',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
