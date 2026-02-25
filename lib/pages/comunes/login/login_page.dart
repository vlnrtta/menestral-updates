import 'package:menestral/constants/app_colors.dart';
import 'package:menestral/constants/nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:menestral/services/web_reload_stub.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscure = true;

  bool isUpdating = false;
  double downloadProgress = 0.0;
  
  Future<void> actualizarApp() async {
    if (kIsWeb) {
      forceWebReload();
      return;
    }
    try {
      const apkUrl = "https://github.com/vlnrtta/amicos-updates/releases/latest/download/app-release.apk";

      final dir = await getExternalStorageDirectory();
      final filePath = "${dir!.path}/update.apk";

      setState(() {
        isUpdating = true;
        downloadProgress = 0.0;
      });

      await Dio().download(
        apkUrl,
        filePath,
        onReceiveProgress: (rec, total) {
          if (total != -1) {
            setState(() {
              downloadProgress = rec / total;
            });
          }
        },
      );

      setState(() {
        isUpdating = false;
      });

      await OpenFilex.open(filePath);
    } catch (e) {
      print("Error actualizando app: $e");
      setState(() {
        isUpdating = false;
      });
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) {
      Navigator.of(context).pushAndRemoveUntil(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => MainNavigation(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: Curves.ease));
            return SlideTransition(position: animation.drive(tween), child: child);
          },
          transitionDuration: const Duration(milliseconds: 400),
        ),
        (route) => route.settings.name == '/inicio',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Stack(
          children: [
            Container(
              color: const Color(0xFFFFF7EC),
            ),
            
            Center(
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.topCenter,
                          child: SizedBox(
                            height: 180,
                            width: 180,
                            child: Image.asset(
                              'assets/images/menestral-logo.jpeg',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(height: 50),
      
                        /// EMAIL
                        _input(
                          controller: _emailController,
                          label: 'Email',
                          icon: Icons.mail_outline_rounded,
                          keyboard: TextInputType.emailAddress,
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Ingresá tu email' : null,
                        ),
                      
                        const SizedBox(height: 16),
                      
                        /// PASSWORD
                        _input(
                          controller: _passwordController,
                          label: 'Contraseña',
                          icon: Icons.lock_outline_rounded,
                          obscure: _obscure,
                          suffix: IconButton(
                            icon: Icon(
                              _obscure
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                              color: _obscure
                                ? Colors.black38
                                : AppColors.semantics.text.action
                            ),
                            onPressed: () =>
                                setState(() => _obscure = !_obscure),
                          ),
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Ingresá tu contraseña' : null,
                        ),
                      
                        const SizedBox(height: 12),
                      
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: Text(
                              '¿Olvidaste tu contraseña?',
                              style: TextStyle(
                                color: AppColors.semantics.text.action,
                              ),
                            ),
                          ),
                        ),
                      
                        const SizedBox(height: 28),
                      
                        /// BOTÓN
                        SizedBox(
                          height: 54,
                          width: double.infinity,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: AppColors.semantics.text.action,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ElevatedButton(
                              onPressed: _login,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: const Text(
                                'Ingresar',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ]
        ),
      ),
    );
  }

  Widget _input({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboard = TextInputType.text,
    bool obscure = false,
    Widget? suffix,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      obscureText: obscure,
      validator: validator,
      style: TextStyle(color: AppColors.semantics.text.body),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: Colors.black12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: Colors.black12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: AppColors.semantics.text.action, width: 1.5),
        ),
        errorStyle: TextStyle(color: AppColors.semantics.text.error, fontWeight: FontWeight.w100),
        floatingLabelBehavior: FloatingLabelBehavior.never,
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: AppColors.semantics.text.error, width: 1.5),
        ),
        
      ),
    );
  }

}
