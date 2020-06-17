import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:page_transition/page_transition.dart';
import 'package:flutter/material.dart';
import 'package:physics_squad_api_manager/components/sign_button.dart';
import 'package:physics_squad_api_manager/screens/home.dart';
import 'package:physics_squad_api_manager/services/networking.dart';
import 'package:physics_squad_api_manager/services/toast.dart';

class SignIn extends StatefulWidget {
  @override
  _SignInState createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  String _password = '';

  String _username = '';
  bool showProgress = false;
  var buttonColor = Colors.red[300];

  var offWhite = Colors.white.withOpacity(0.95);

  Networking _networking = Networking();

  @override
  Widget build(BuildContext context) {
    return showProgress
        ? Center(child: CircularProgressIndicator())
        : Scaffold(
            body: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 40, horizontal: 10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        'Sign In',
                        style: TextStyle(
                          fontSize: 30,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(
                        height: 40,
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                        decoration: BoxDecoration(
                          color: offWhite,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                                flex: 1,
                                child: FaIcon(
                                  FontAwesomeIcons.userCircle,
                                  size: 15,
                                )),
                            Expanded(
                              flex: 10,
                              child: TextField(
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'UserName',
                                  filled: true,
                                  fillColor: offWhite,
                                ),
                                onChanged: (value) {
                                  _username = value;
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                        decoration: BoxDecoration(
                          color: offWhite,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                                flex: 1,
                                child: FaIcon(FontAwesomeIcons.lock, size: 15)),
                            Expanded(
                              flex: 10,
                              child: TextField(
                                obscureText: true,
                                keyboardType: TextInputType.text,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: '********',
                                  filled: true,
                                  fillColor: offWhite,
                                ),
                                onChanged: (value) {
                                  _password = value;
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30),
                      SignButton(
                        fillColor: buttonColor,
                        onPressed: () async {
                          if (_username == '' || _password == '') {
                            showToast(
                              backgroundColor: Colors.red,
                              context: context,
                              fontColor: Colors.white,
                              msg: 'Fill All Fields',
                            );
                          } else {
                            setState(() {
                              showProgress = true;
                            });
                            var response = await _networking.getData(
                              'https://api.npoint.io/06c3cca9023a127b4680',
                            );

                            if (response['uname'] == _username &&
                                response['passwd'] == _password) {
                              setState(() {
                                showProgress = false;
                              });

                              showToast(
                                backgroundColor: buttonColor,
                                context: context,
                                fontColor: Colors.white,
                                msg: 'Signed',
                              );
                              Navigator.pop(context);
                              Navigator.push(
                                context,
                                PageTransition(
                                  type: PageTransitionType.leftToRight,
                                  child: Home(),
                                ),
                              );
                            } else {
                              setState(() {
                                showProgress = false;
                              });

                              showToast(
                                backgroundColor: Colors.red,
                                context: context,
                                fontColor: Colors.white,
                                msg: 'Either UserName or Password is Wrong',
                              );
                            }
                          }
                        },
                        radius: 20,
                        fontColor: Colors.white,
                        text: 'Continue',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
  }
}
