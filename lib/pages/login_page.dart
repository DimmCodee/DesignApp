import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final Color goldColor = const Color(0xFF7E62F6); // Warna ungu

  // Variabel untuk animasi fade-in
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    // Jalankan animasi setelah delay 200 ms
    Future.delayed(Duration(milliseconds: 200), () {
      setState(() {
        _opacity = 1.0;
      });
    });
  }

  Widget _buildHeader() {
    return AnimatedOpacity(
      duration: Duration(seconds: 1),
      opacity: _opacity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipOval(
            child: Image.asset(
              'assets/b.png', // Ganti sesuai nama file logo
              height: 100,
              width: 100,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Welcome To App Design',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: goldColor,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Login to continue',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: goldColor),
          ),
        ],
      ),
    );
  }

  Widget _buildEmailField() {
    return TextFormField(
      controller: _emailController,
      style: TextStyle(color: goldColor),
      decoration: InputDecoration(
        labelText: 'Email',
        labelStyle: TextStyle(color: goldColor),
        prefixIcon: Icon(Icons.email, color: goldColor),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: goldColor),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: goldColor, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        errorStyle: TextStyle(color: goldColor),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Email tidak boleh kosong';
        }
        // Validasi format email
        if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
          return 'Format email tidak valid';
        }
        return null;
      },
    );
  }

  Widget _buildPasswordField() {
    return TextFormField(
      controller: _passwordController,
      obscureText: true,
      style: TextStyle(color: goldColor),
      decoration: InputDecoration(
        labelText: 'Password',
        labelStyle: TextStyle(color: goldColor),
        prefixIcon: Icon(Icons.lock, color: goldColor),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: goldColor),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: goldColor, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        errorStyle: TextStyle(color: goldColor),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Password tidak boleh kosong';
        }
        if (value.length < 6) {
          return 'Password minimal 6 karakter';
        }
        return null;
      },
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        if (_formKey.currentState!.validate()) {
         
          Navigator.pushNamed(context, '/');
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: goldColor,
        padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 15),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      child: const Text(
        'Login',
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }

  Widget _buildSignupLink(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.pushNamed(context, '/RegisterPage');
      },
      child: Text(
        "Don't have an account? Sign Up",
        style: TextStyle(color: goldColor, fontSize: 16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildHeader(),
                const SizedBox(height: 40),
                _buildEmailField(),
                const SizedBox(height: 20),
                _buildPasswordField(),
                const SizedBox(height: 30),
                _buildLoginButton(context),
                const SizedBox(height: 20),
                _buildSignupLink(context),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
