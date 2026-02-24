import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Game Explore UI',
      home: GameHomePage(),
    );
  }
}

class GameHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Top AppBar with tabs
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                TextButton(
                  onPressed: () {},
                  child: Text('For You', style: TextStyle(color: Colors.black)),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Top Charts',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text('Kids', style: TextStyle(color: Colors.black)),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text('Premium', style: TextStyle(color: Colors.black)),
                ),
              ],
            ),
            CircleAvatar(
              backgroundColor: Colors.grey[300],
              child: Icon(Icons.person, color: Colors.black),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Banner Image
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                image: DecorationImage(
                  image: AssetImage(
                    'images/pngt.jpg',
                  ), // replace with your image
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            SizedBox(height: 16),

            // Explore More Games Text
            // Align(
            //   alignment: Alignment.centerLeft,
            //   child: Text(
            //     'Explore more games',
            //     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            //   ),
            // ),
            SizedBox(height: 16),

            // Game Buttons
            Column(
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.flag),
                  label: Text(''),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black,
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.sports),
                  label: Text(''),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black,
                  ),
                ),
                SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.view_in_ar), // board icon placeholder
                  label: Text(''),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    backgroundColor: Colors.grey[300],
                    foregroundColor: Colors.black,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//////homecal///
import 'package:flutter/material.dart';

class TipCalculator extends StatefulWidget {
  const TipCalculator({super.key});

  @override
  State<TipCalculator> createState() => _TipCalculatorState();
}

class _TipCalculatorState extends State<TipCalculator> {
  int _tipPercentage = 0;
  int _noOfPerson = 1;
  double _billAmount = 0;
  double _serviceCharge = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        color: Colors.white,
        child: ListView(
          scrollDirection: Axis.vertical,
          padding: const EdgeInsets.all(10.0),
          children: [
            // Top Result Box
            // Container(
            //   margin: const EdgeInsets.only(top: 50.0),
            //   width: 100.0,
            //   height: 200.0,
            //   decoration: BoxDecoration(
            //     color: Colors.blue.shade400,
            //     borderRadius: BorderRadius.circular(20.5),
            //   ),
            //   child: Column(
            //     mainAxisAlignment: MainAxisAlignment.center,
            //     children: [
            //       const Text(
            //         "Payable Bill Amount",
            //         style: TextStyle(
            //           fontSize: 20.0,
            //           fontWeight: FontWeight.bold,
            //           color: Colors.white,
            //         ),
            //       ),
            //       Text(
            //         "${totalPerPerson(_noOfPerson, _billAmount)}",
            //         style: const TextStyle(
            //           fontSize: 20.0,
            //           fontWeight: FontWeight.bold,
            //           color: Colors.white,
            //         ),
            //       ),
            //     ],
            //   ),
            // ),

            // Input Section
            Container(
              padding: const EdgeInsets.all(20.0),
              margin: const EdgeInsets.all(15.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.0),
                gradient: LinearGradient(
                  colors: [Colors.blue.shade50, Colors.lightBlue.shade100],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: Colors.blue.shade300, width: 1.0),
              ),
              child: Column(
                children: [
                  // Bill Amount Input
                  TextField(
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    style: const TextStyle(color: Colors.blue, fontSize: 20.0),
                    decoration: const InputDecoration(
                      prefixIcon: Icon(
                        Icons.monetization_on_rounded,
                        color: Colors.blue,
                      ),
                      hintText: "Bill Amount",
                      border: InputBorder.none,
                    ),
                    onChanged: (String value) {
                      setState(() {
                        _billAmount = double.tryParse(value) ?? 0.0;
                      });
                    },
                  ),

                  // Number of Persons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Number of Person",
                        style: TextStyle(fontSize: 14.0, color: Colors.blue),
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              setState(() {
                                if (_noOfPerson > 1) _noOfPerson--;
                              });
                            },
                            child: _roundButton("-"),
                          ),
                          const SizedBox(width: 20),
                          Text(
                            "$_noOfPerson",
                            style: const TextStyle(
                              color: Colors.blue,
                              fontSize: 17.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 20),
                          InkWell(
                            onTap: () {
                              setState(() {
                                _noOfPerson++;
                              });
                            },
                            child: _roundButton("+"),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  // Service Charge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Service Charge",
                        style: TextStyle(fontSize: 14.0, color: Colors.blue),
                      ),
                      Text(
                        "${calculateServiceCharge(_noOfPerson, _billAmount, _tipPercentage)}",
                        style: const TextStyle(
                          fontSize: 14.0,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),

                  // Tip Slider
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Tip : $_tipPercentage%",
                        style: const TextStyle(
                          fontSize: 14.0,
                          color: Colors.blue,
                        ),
                      ),
                      Expanded(
                        child: Slider(
                          value: _tipPercentage.toDouble(),
                          min: 0,
                          max: 100,
                          divisions: 100,
                          activeColor: Colors.blue,
                          inactiveColor: Colors.blueAccent,
                          label: "$_tipPercentage",
                          onChanged: (double newVal) {
                            setState(() {
                              _tipPercentage = newVal.round();
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Round button widget
  Widget _roundButton(String text) {
    return Container(
      width: 30.0,
      height: 30.0,
      padding: const EdgeInsets.all(5.0),
      decoration: BoxDecoration(
        color: Colors.blue.shade400,
        borderRadius: BorderRadius.circular(7.0),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 17.0,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // Calculate service charge
  calculateServiceCharge(int person, double bill, int percentage) {
    if (bill <= 0) {
      return 0.0;
    } else {
      _serviceCharge = bill * (percentage / 100);
      return _serviceCharge.toStringAsFixed(2);
    }
  }

  // Calculate total per person
  totalPerPerson(int person, double bill) {
    if (person <= 0 || bill <= 0) return 0.0;
    double billPerPerson = (bill + _serviceCharge) / person;
    return billPerPerson.toStringAsFixed(2);
  }
}

///maincal///
import 'package:flutter/material.dart';
import 'home.dart';

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: TipCalculator()),
);


/////supabasemain
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'signup_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase with your Project URL and Anon Key
  await Supabase.initialize(
    url: 'https://xgqpduvvhzowkumoymoh.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InhncXBkdXZ2aHpvd2t1bW95bW9oIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE3MjUyMzQsImV4cCI6MjA4NzMwMTIzNH0.xOup4OiD29IOHqlcSeDuZBP7wSrWsuLyPg-Fhyt_c04',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Signup',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SignupPage(),
    );
  }
}

//////suphome
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Homepage"),
        backgroundColor: Colors.grey[300],
        // Back button to go back to signup (per your image layout)
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Center(
        child: Text(
          "Welcome to Homepage !",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

//singupsupa



import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'home_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // Global key for the form to handle validation
  final _formKey = GlobalKey<FormState>();

  // Text controllers to capture user input
  final _nameController = TextEditingController();
  final _regNumberController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLoading = false;

  // Function to handle the Signup logic
  Future<void> _handleSignUp() async {
    // 1. Check if form is valid (all fields filled)
    if (!_formKey.currentState!.validate()) return;

    // 2. Check if passwords match
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Passwords do not match!")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 3. Call Supabase Auth to create a user
      final response = await Supabase.instance.client.auth.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        // We pass extra data (metadata) like name and reg number
        data: {
          'full_name': _nameController.text.trim(),
          'registration_number': _regNumberController.text.trim(),
        },
      );

      if (response.user != null) {
        // 4. Show success message
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Account created successfully!")),
          );
          // 5. Navigate to Homepage
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const HomePage()),
          );
        }
      }
    } catch (e) {
      // Handle errors (e.g., email already exists, no internet)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: ${e.toString()}")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SignUp Page"), backgroundColor: Colors.grey[300]),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey, // Assign the form key
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Welcome to Student Sign Up",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              
              // Custom method to build text fields to keep code clean
              _buildTextField("Name with initials", _nameController),
              _buildTextField("Registration Number", _regNumberController),
              _buildTextField("Email", _emailController, isEmail: true),
              _buildTextField("Password", _passwordController, isPassword: true),
              _buildTextField("Confirm Password", _confirmPasswordController, isPassword: true),
              
              const SizedBox(height: 30),
              
              Center(
                child: _isLoading 
                  ? const CircularProgressIndicator()
                  : TextButton(
                      onPressed: _handleSignUp,
                      child: const Text("Sign Up", style: TextStyle(fontSize: 18, color: Colors.blue)),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget to create the styled text fields from your image
  Widget _buildTextField(String label, TextEditingController controller, {bool isPassword = false, bool isEmail = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        ),
        // Validation logic: Ensure field is not empty
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "This field is mandatory";
          }
          return null;
        },
      ),
    );
  }
}

/////create table
create table profiles (
  id uuid references auth.users not null primary key,
  name text,
  registration_number text
);