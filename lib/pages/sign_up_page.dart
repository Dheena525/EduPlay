import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:provider/provider.dart';
import '../services/auth.dart';
import './sign_in_page.dart';

class SignUpPage extends StatelessWidget {
  SignUpPage({super.key});

  final _formKey = GlobalKey<FormBuilderState>();
  final List<String> _genders = ["Male", "Female"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 50),
              Text(
                'Sign Up',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 30),
              FormBuilder(
                key: _formKey,
                child: Column(
                  children: [
                    FormBuilderTextField(
                      name: 'name',
                      decoration: InputDecoration(labelText: 'Name'),
                      validator: FormBuilderValidators.required(),
                    ),
                    FormBuilderTextField(
                      name: 'email',
                      decoration: InputDecoration(labelText: 'Email'),
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(),
                        FormBuilderValidators.email(),
                      ]),
                    ),
                    FormBuilderDropdown<String>(
                      name: 'gender',
                      initialValue: _genders[0],
                      decoration: InputDecoration(labelText: 'Gender'),
                      items:
                          _genders
                              .map(
                                (r) =>
                                    DropdownMenuItem(value: r, child: Text(r)),
                              )
                              .toList(),
                    ),
                    FormBuilderTextField(
                      name: 'region',
                      decoration: InputDecoration(labelText: 'Region'),
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(),
                      ]),
                    ),
                    FormBuilderDateTimePicker(
                      name: 'dob',
                      decoration: InputDecoration(labelText: 'Date of Birth'),
                      inputType: InputType.date,
                      lastDate: DateTime.now(),
                      validator: FormBuilderValidators.required(),
                    ),
                    FormBuilderTextField(
                      name: 'password',
                      decoration: InputDecoration(labelText: 'Password'),
                      obscureText: true,
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(),
                        FormBuilderValidators.minLength(
                          6,
                          errorText: "Password must be at least 6 characters",
                        ),
                      ]),
                    ),
                    FormBuilderTextField(
                      name: 'confirm_password',
                      decoration: InputDecoration(
                        labelText: 'Confirm Password',
                      ),
                      obscureText: true,
                      validator: FormBuilderValidators.compose([
                        FormBuilderValidators.required(),
                        (val) {
                          if (val !=
                              _formKey.currentState?.getRawValue("password")) {
                            return "Password not match";
                          }
                          return null;
                        },
                      ]),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState?.saveAndValidate() ?? false) {
                          final formData = _formKey.currentState!.value;
                          final authProvider = Provider.of<AuthProvider>(
                            context,
                            listen: false,
                          );

                          try {
                            await authProvider.signUp(
                              email: formData['email'],
                              password: formData['password'],
                              name: formData['name'],
                              gender: formData['gender'],
                              region: formData['region'],
                              dob: formData['dob'].toString(),
                            );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Signup error: $e")),
                            );
                          }
                        }
                      },
                      child: Text('Sign Up'),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 40),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignInPage()),
                  );
                },
                child: Text("Already have an account? Sign In"),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
