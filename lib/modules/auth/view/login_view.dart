// import 'package:bus_management/modules/admin/view/admin_view.dart';
import 'package:bus_management/modules/auth/controller/login_controller.dart';
import 'package:flutter/material.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final LoginController controller = LoginController();

  bool isPasswordHidden = true;
  bool isLoading = false;

  void togglePassword() {
    setState(() {
      isPasswordHidden = !isPasswordHidden;
    });
  }

  Future<void> handleLogin() async {
    // Validate form
    if (!controller.formKey.currentState!.validate()) {
      return;
    }
     if (isLoading) return;

    setState(() {
      isLoading = true;
    });

    try {
      await controller.login(context);
    } catch (e) {
      debugPrint("LOGIN VIEW ERROR: $e");
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 235, 229, 241),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Container(
            
            height: double.infinity,
            width: double.infinity,
            padding: EdgeInsets.only(top: 40,
              left: 20,
              right: 20,
              bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(18),
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 30, backgroundColor: const Color.fromARGB(255, 243, 232, 232),
                    child: Icon(Icons.directions_bus, color: const Color.fromARGB(255, 18, 18, 160)),
                  ),
                  SizedBox(height: 15),
                  Text("Welcome Back", style: TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold)),
                  SizedBox(height: 15),
                  Text("Sign in to access your dashboard", style: TextStyle(fontSize: 12, color: Colors.grey,)),
              
                  SizedBox(height: 15),
                  Form(
                    key: controller.formKey,
                    child: Column(
                      children: [
                        TextFormField(controller: controller.emailController,
                        decoration: InputDecoration(labelText: "Email",
                        hintText: "Email Address",
                        prefixIcon: Icon(Icons.email, color:Color.fromARGB(255, 32, 96, 148) ),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: BorderSide(color:  const Color.fromARGB(255, 166, 166, 167),width: 1.5),))),
              
                      SizedBox(height: 15,),
              
                      TextFormField(controller: controller.passwordController,
                      obscureText: isPasswordHidden,
                      decoration: InputDecoration(labelText: "Password",
                      hintText: "Password",
                      prefixIcon:Icon(Icons.lock, color: Color.fromARGB(255, 32, 96, 148)),
                      suffixIcon:IconButton(
                      icon: Icon(isPasswordHidden
                      ?Icons.visibility_off: Icons.visibility,),
                      onPressed: togglePassword,),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide:BorderSide(color: Colors.blueGrey), ) )),
                      
                      SizedBox(height: 15,),
              
                      Text("Forgot Password?", style: TextStyle(fontSize: 12, color: Color.fromARGB(255, 32, 96, 148))),
                      SizedBox(height: 20,),
                ElevatedButton(
                onPressed: isLoading ? null : handleLogin,
                
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 32, 96, 148),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Sign In",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              ),
              
                      SizedBox(height: 20,),
              
                      Text("Quick Demo Logins", style: TextStyle(fontSize: 12, color: Colors.grey,),),
                      SizedBox(height: 15,),
              
                      Row(
                      children: [
                        Padding(padding: EdgeInsetsGeometry.only(left: 12, right: 12)),
              
                        ElevatedButton(onPressed: () {
                          
                          setState(() {
                            
                            controller.fillAdminLogin();
                          });
                        },
                        style: ElevatedButton.styleFrom(backgroundColor:Colors.white, elevation:  0,
                        side: BorderSide(color: Colors.grey,
                        width: 1),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),) ), 
                        
                         child: Text("Admin", style: TextStyle(color: Color.fromARGB(255, 32, 96, 148) ))),
              
                         SizedBox(width: 10),
                         
                        ElevatedButton(
                onPressed: () {
                  setState(() {
                    controller.selectedRole = "Student";
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Student selected"),
                  ),
                );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  elevation: 0,
                  side: BorderSide(color: Colors.grey, width: 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  "Student",
                  style: TextStyle(
                    color: Color.fromARGB(255, 32, 96, 148),
                  ),
                ),
              ),
                      ],),
              
                      SizedBox(height: 15,),
              
                      ElevatedButton(onPressed: () {
                setState(() {
                  controller.selectedRole = "Driver";
                });
              
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Driver selected"),
                  ),
                );
              },
                      style: ElevatedButton.styleFrom(backgroundColor:Colors.white, elevation: 0,
                      side: BorderSide(color: Colors.grey, width: 1, ),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),), ), 
                      child: Text("Driver", style: TextStyle(color:Color.fromARGB(255, 32, 96, 148) ,
                      ))),
                    ],
                    ),
                  )
                ],
              ),
            
            ),
          ),
        ),
      ),
    );
  }
}