import 'package:calorie_tracker_flutter/screens/login_screen.dart';
import 'package:calorie_tracker_flutter/services/user_services.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late TextEditingController userNameController;
  late TextEditingController passwordController;
  late TextEditingController nameController;
  late TextEditingController ageController;
  late TextEditingController confirmPasswordController;
  late TextEditingController weightController;
  late TextEditingController heightController;
  String? selectedGoal;
  String? selectedGender;
  String? selectedActivityState;

  @override
  void initState() {
    super.initState();
    userNameController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    nameController = TextEditingController();
    ageController = TextEditingController();
    weightController = TextEditingController();
  }

  @override
  void dispose() {
    userNameController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameController.dispose();
    ageController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contact Manager")),
      body: Center(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: userNameController,
                decoration: const InputDecoration(
                  label: Text("Username"),
                  hintText: "Enter your Username",
                ),
              ),
              TextFormField(
                controller: passwordController,
                decoration: const InputDecoration(
                  label: Text("Password"),
                  hintText: "Enter your Password",
                ),
              ),
              TextFormField(
                controller: confirmPasswordController,
                decoration: const InputDecoration(
                  label: Text("Confirm Password"),
                  hintText: "Confirm your Password",
                ),
              ),
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  label: Text("Name"),
                  hintText: "Enter your Name",
                ),
              ),
              TextFormField(
                controller: ageController,
                decoration: const InputDecoration(
                  label: Text("Age"),
                  hintText: "Enter your Age",
                ),
              ),
              TextFormField(
                controller: weightController,
                decoration: const InputDecoration(
                  label: Text("Weight"),
                  hintText: "Enter your Weight",
                ),
              ),
              TextFormField(
                controller: heightController,
                decoration: const InputDecoration(
                  label: Text("Height (in cm)"),
                  hintText: "Enter your Height (in cm)",
                ),
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  label: Text(
                    "Would you like to gain, lose or remain at the same weight?",
                  ),
                ),
                items: [
                  DropdownMenuItem(child: Text("Gain")),
                  DropdownMenuItem(child: Text("Lose")),
                  DropdownMenuItem(child: Text("Remain")),
                ],
                initialValue: selectedGoal,
                onChanged: (value) {
                  setState(() {
                    selectedGoal = value;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select a goal" : null,
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  label: Text("What is your gender?"),
                ),
                items: [
                  DropdownMenuItem(child: Text("Male")),
                  DropdownMenuItem(child: Text("Female")),
                ],
                initialValue: selectedGoal,
                onChanged: (value) {
                  setState(() {
                    selectedGoal = value;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select a gender" : null,
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  label: Text("How  active are you?"),
                ),
                items: [
                  DropdownMenuItem(child: Text("Sedentary")),
                  DropdownMenuItem(child: Text("Lightly Active")),
                  DropdownMenuItem(child: Text("Moderately Active")),
                  DropdownMenuItem(child: Text("Very Active")),
                  DropdownMenuItem(child: Text("Super Active")),
                ],
                initialValue: selectedGoal,
                onChanged: (value) {
                  setState(() {
                    selectedGoal = value;
                  });
                },
                validator: (value) =>
                    value == null ? "Please select an Activity State" : null,
              ),
              ElevatedButton(
                onPressed: () {
                  postUser(
                    userNameController.text,
                    passwordController.text,
                    nameController.text,
                    int.parse(ageController.text),
                    int.parse(weightController.text),
                    selectedGoal!,
                    selectedGender!,
                    selectedActivityState!,
                    double.parse(heightController.text)
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                child: Text("Sign Up"),
              ),
              TextButton(
                onPressed: () async {
                  try {
                    final response = await postUser(
                      userNameController.text,
                      passwordController.text,
                      nameController.text,
                      int.parse(ageController.text),
                      int.parse(weightController.text),
                      selectedGoal!,
                      selectedGender!,
                      selectedActivityState!,
                      double.parse(heightController.text)
                    );
                    if (!mounted) return;
                    if (response.statusCode == 200) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            "Failed to save user: ${response.body}",
                          ),
                        ),
                      );
                    }
                  } catch (e) {
                    if (!mounted) return;
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("Error: $e")));
                  }
                },
                child: Text("Already have an account?"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
