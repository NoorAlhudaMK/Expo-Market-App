import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../Core/Colors/app_colors.dart';
import '../../MainPage/View/main_home_page.dart';
import '../BLoC/auth_event.dart';
import '../BLoC/auth_bloc.dart';
import '../BLoC/auth_state.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController(text: "7777777777");
  final TextEditingController _passwordController = TextEditingController(text: "1234");

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // تم الحفاظ على الألوان الأصلية مع إضافة اللون الأزرق الخاص بالهوية
    const Color primaryBlue = Color(0xFF2563EB);
    const Color inputBg = Color(0xFFF3F4F6);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 250,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: primaryBlue,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.only(top: 15, bottom: 15, right: 25, left: 25),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                      child: const Text("و", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: primaryBlue)),
                    ),
                    const SizedBox(height: 15),
                    const Text("وياك للتجار", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    const Text("منصة إدارة متجرك", style: TextStyle(color: Colors.white70, fontSize: 16)),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(30.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("تسجيل الدخول", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const Text("أدخل بيانات حسابك للوصول إلى لوحة التحكم", style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 30),

                      const Text("رقم الهاتف أو البريد الإلكتروني"),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _usernameController,
                        decoration: _inputDecoration("example@mail.com أو 07XXXXXXXXX", Icons.person_outline, inputBg),
                      ),
                      const SizedBox(height: 20),

                      const Text("كلمة المرور"),
                      const SizedBox(height: 8),
                      // تم الحفاظ على BlocBuilder الخاص بكلمة المرور
                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          bool isObscured = (state is AuthInitial) ? state.isPasswordVisible : true;
                          return TextFormField(
                            controller: _passwordController,
                            obscureText: isObscured,
                            decoration: _inputDecoration("••••••••", Icons.lock_outline, inputBg).copyWith(
                              suffixIcon: IconButton(
                                icon: Icon(isObscured ? Icons.visibility_off_outlined : Icons.remove_red_eye_outlined),
                                onPressed: () => context.read<AuthBloc>().add(TogglePasswordVisibility()),
                              ),
                            ),
                          );
                        },
                      ),

                      // const SizedBox(height: 15),
                      // const Center(child: Text("للتجربة: أي بيانات تعمل • لا يوجد إنشاء حساب", style: TextStyle(color: Colors.grey, fontSize: 12))),
                      const SizedBox(height: 45),

                      // تم الحفاظ على BlocConsumer واللوجك الخاص بالزر
                      BlocConsumer<AuthBloc, AuthState>(
                        listener: (context, state) {
                          if (state is AuthSuccess) {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => MainHomePage()));
                          } else if (state is AuthFailure) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errorMessage), backgroundColor: Colors.red));
                          }
                        },
                        builder: (context, state) {
                          return SizedBox(
                            width: double.infinity,
                            height: 60,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: primaryBlue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                              onPressed: state is AuthLoading ? null : () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<AuthBloc>().add(LoginSubmitted(username: _usernameController.text, password: _passwordController.text));
                                }
                              },
                              child: state is AuthLoading ? const CircularProgressIndicator(color: Colors.white) : const Text("تسجيل الدخول", style: TextStyle(color: Colors.white, fontSize: 18)),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 40),
                      const Center(child: Text("للتواصل مع الدعم: support@wayak.iq", style: TextStyle(color: Colors.grey))),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, IconData icon, Color fillColor) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.grey),
      filled: true,
      fillColor: fillColor,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
    );
  }
}