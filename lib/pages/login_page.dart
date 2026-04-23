import 'package:flutter/material.dart';

class SigninPage extends StatefulWidget{
  const SigninPage({super.key});

  @override
  State<SigninPage> createState() => _SigninPageState();
}

class _SigninPageState extends State<SigninPage> {

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isObscure = true;




  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          foregroundColor: Colors.white,
          backgroundColor: Colors.black,
          title: Center(
            child: Image(
              image: AssetImage("assets/images/logo.png"),
              height: 60,
            ),
          ),
          actions: [
            TextButton(
              onPressed: (){

              },
              child: Text("help", style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16
              ),
              ),
            )
          ],

        ),
        body: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child:  Form(
                key: _formKey,
                child: Column(
                    children: [
                      const SizedBox(height: 60,),
                      TextFormField(
                          controller: _emailController,
                          decoration: InputDecoration(
                              labelText: "Email Adress",
                              labelStyle: TextStyle(
                                  color: Colors.white
                              ),
                              filled: true,
                              fillColor: Colors.grey[800],
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5.0),
                                  borderSide: BorderSide.none
                              )
                          ),
                          style: TextStyle(
                              color: Colors.white
                          ),
                          validator: (value){
                            if(value == null || value.isEmpty){
                              return "Please enter your email";
                            } else if (!value.contains("@")){
                              return "Please enter a valid email";
                            } else if (!value.contains(".")){
                              return "Please enter a valid email";
                            }
                            return null;
                          }
                      ),
                      const SizedBox(height: 20,),

                      TextFormField(

                        obscureText: _isObscure,
                        controller: _passwordController,
                        decoration: InputDecoration(
                            labelText: "Password",
                            labelStyle: TextStyle(
                                color: Colors.white
                            ),
                            filled: true,
                            fillColor: Colors.grey[800],
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5.0),
                                borderSide: BorderSide.none
                            ),
                            suffixIcon: IconButton(
                              onPressed: (){
                                setState(() {
                                  _isObscure = !_isObscure;
                                });
                              },
                              icon: Icon(
                                _isObscure ?
                                Icons.visibility :
                                Icons.visibility_off,
                                color: Colors.white,
                              ),
                            )
                        ),
                        style: TextStyle(
                            color: Colors.white
                        ),
                        validator: (value){
                          if(value == null || value.isEmpty){
                            return "Please enter your password";
                          }
                          return null;
                        },

                      ),
                      const SizedBox(height: 30,),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: (){
                            if(_formKey.currentState!.validate()){

                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white70,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(0),
                            ),

                          ),
                          child: Text("Sign In", style: TextStyle(
                              fontSize: 18
                          ),
                          ),

                        ),
                      ),
                      const SizedBox(height: 20,),

                      Text("OR", textAlign: TextAlign.center, style: TextStyle(
                          color: Colors.white,
                          fontSize: 18
                      ),),
                      const SizedBox(height: 20),
                      SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                              onPressed: (){

                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey[800],
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(0),
                                ),

                              ), child: Text("Sign up", style: TextStyle(

                          ),
                          )
                          )
                      ),
                      const SizedBox(height: 20,),
                      Text("Sign in is proteted by Google's reCAPTCHA to ensure you're not a bot. Learn more", textAlign: TextAlign.center, style: TextStyle(
                          color: Colors.white,
                          fontSize: 16
                      )
                      )
                    ]
                )
            )
        )
    );
  }
}