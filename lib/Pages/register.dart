import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color readoPrimary = Color(0xFF007AFF);
const Color readoBackground = Color(0xFFFFFFFF);
const Color readoText = Color.fromARGB(255, 45, 45, 49);
const Color readoTextSecondary = Color.fromARGB(255, 156, 224, 255);

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailPhoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isFilled = false;
  bool obscure = true;

  @override
  void initState() {
    super.initState();
    nameController.addListener(checkFields);
    emailPhoneController.addListener(checkFields);
    passwordController.addListener(checkFields);
  }

  void checkFields() {
    final filled = nameController.text.isNotEmpty &&
        emailPhoneController.text.isNotEmpty &&
        passwordController.text.isNotEmpty;

    if (filled != isFilled) {
      setState(() {
        isFilled = filled;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(200),
        child: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          automaticallyImplyLeading: false,
          flexibleSpace: ClipRRect(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(70),
              bottomRight: Radius.circular(70),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color.fromARGB(255, 68, 192, 249),
                    readoPrimary,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.only(top: 110, right: 20, left: 20),
                child: Column(
                  children: [
                    Text(
                      'Welcome to Raedo',
                      style: GoogleFonts.poppins(
                        color: readoBackground,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Please register to continue',
                      style: GoogleFonts.poppins(
                        color: readoBackground,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.only(top: 40),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Text(
                  'Sign Up',
                  style: GoogleFonts.poppins(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: const Color.fromARGB(255, 83, 83, 87),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: Container(
                    width: 400,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Name',
                          hintStyle: GoogleFonts.poppins(
                            color: Colors.grey.shade700,
                            fontSize: 16,
                          ),
                        ),
                        validator: (value) =>
                            value == null || value.isEmpty ? "Tidak boleh kosong" : null,
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: Container(
                    width: 400,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: TextFormField(
                        controller: emailPhoneController,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Email/Number Phone',
                          hintStyle: GoogleFonts.poppins(
                            color: Colors.grey.shade700,
                            fontSize: 16,
                          ),
                        ),
                        validator: (value) =>
                            value == null || value.isEmpty ? "Tidak boleh kosong" : null,
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: Container(
                    width: 400,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: TextFormField(
                        controller: passwordController,
                        obscureText: obscure,
                        obscuringCharacter: '*',
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Password',
                          hintStyle: GoogleFonts.poppins(
                            color: Colors.grey.shade700,
                            fontSize: 16,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                obscure = !obscure;
                              });
                            },
                            icon: Icon(
                              obscure ? Icons.visibility_off : Icons.visibility,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Tidak boleh kosong";
                          }
                          if (value.length < 6) {
                            return "Minimal 6 karakter";
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(top: 30),
                  child: SizedBox(
                    width: 400,
                    height: 50,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: isFilled
                            ? LinearGradient(
                                colors: [
                                  readoPrimary,
                                  const Color.fromARGB(255, 0, 95, 196),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              )
                            : LinearGradient(
                                colors: [
                                  Colors.grey.shade400,
                                  Colors.grey.shade500,
                                ],
                              ),
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onPressed: isFilled
                            ? () {
                                if (_formKey.currentState!.validate()) {
                                  Navigator.popAndPushNamed(context, '/homepage');
                                }
                              }
                            : null,
                        child: Text(
                          'Sign Up',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Already have an Account? ',
                        style: GoogleFonts.poppins(
                          color: readoText,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.popAndPushNamed(context, '/login');
                        },
                        child: Text(
                          'Login',
                          style: GoogleFonts.poppins(
                            color: readoPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
