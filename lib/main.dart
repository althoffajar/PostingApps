import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// --- GLOBAL DATA (Visible to all classes in this file) ---
class UserAccount {
  final String email;
  final String password;
  UserAccount(this.email, this.password);
}

// This list acts as our temporary database
List<UserAccount> mockDatabase = [
  UserAccount("admin@test.com", "password123"), // Default user
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // See Note 1
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage()//const BonusCounterPage(title: 'Flutter Demo Home Page'),
    );
  }
}

// --- LOGIN PAGE ---
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      // Check if user exists in our mock list
      bool isAuthenticated = mockDatabase.any((user) =>
          user.email == _emailController.text &&
          user.password == _passwordController.text);

      if (isAuthenticated) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Account not found or wrong password")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Spacer(),
              const Text("Welcome", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: "Email", border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Enter email" : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Enter password" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _handleLogin, child: const Text("Login")),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/register'),
                child: const Text("Don't have an account? Register here"),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

// --- REGISTER PAGE ---
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _handleRegister() {
    if (_formKey.currentState!.validate()) {
      // Add new user to our mock database
      setState(() {
        mockDatabase.add(UserAccount(_emailController.text, _passwordController.text));
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Account created! Please login.")),
      );
      
      // Go back to login page
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Account")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text("Sign Up", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: "New Email", border: OutlineInputBorder()),
                validator: (v) => v!.contains('@') ? null : "Enter a valid email",
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: "New Password", border: OutlineInputBorder()),
                validator: (v) => v!.length < 6 ? "Must be 6+ characters" : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: _handleRegister, child: const Text("Register")),
            ],
          ),
        ),
      ),
    );
  }
}

// --- HOME PAGE ---
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("You are logged in!"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushReplacementNamed(context, '/'),
              child: const Text("Logout"),
            )
          ],
        ),
      ),
    );
  }
}
class BonusCounterPage extends StatefulWidget {
  const BonusCounterPage({super.key, required this.title});
  //See Note 2
  final String title;

  @override
  State<BonusCounterPage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<BonusCounterPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      //See Note 3
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    //See Note 4
    return Scaffold(
      appBar: AppBar(
        //see Note 4.1
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        //see Note 4.2
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // See Note 4.3
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
