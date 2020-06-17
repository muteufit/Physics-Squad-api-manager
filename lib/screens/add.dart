import 'package:flutter/material.dart';
import 'package:physics_squad_api_manager/services/networking.dart';
import 'package:physics_squad_api_manager/services/toast.dart';

class Add extends StatefulWidget {
  @override
  _AddState createState() => _AddState();
}

class _AddState extends State<Add> {
  List<Color> colorList = [
    Color(0xff27B3AE),
    Color(0xffEE786D),
    Color(0xff6F7CF0),
  ];
  Networking networking = Networking();
  Map<String, String> _data = {'dname': '', 'date': '', 'todo': ''};
  bool showSpinner = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Sheet'),
      ),
      body: Center(
        child: showSpinner
            ? CircularProgressIndicator()
            : SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      SizedBox(
                        height: 40.0,
                      ),
                      TextField(
                        textAlign: TextAlign.center,
                        onChanged: (String value) {
                          setState(() => _data['dname'] = value);
                        },
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          prefixIcon: Icon(Icons.person),
                          counterText: '',
                          border: OutlineInputBorder(
                            borderSide: BorderSide(),
                            gapPadding: 4.0,
                          ),
                          labelText: 'Doctor',
                          hintText: 'Doctor Name',
                        ),
                        autofocus: false,
                      ),
                      SizedBox(
                        height: 10.0,
                      ),
                      TextField(
                        textAlign: TextAlign.center,
                        onChanged: (String value) {
                          setState(() => _data['date'] = value);
                        },
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          prefixIcon: Icon(Icons.access_time),
                          counterText: '',
                          border: OutlineInputBorder(
                            borderSide: BorderSide(),
                            gapPadding: 4.0,
                          ),
                          labelText: 'Day',
                          hintText: 'Day',
                        ),
                        autofocus: false,
                      ),
                      SizedBox(
                        height: 10.0,
                      ),
                      TextField(
                        textAlign: TextAlign.center,
                        onChanged: (String value) {
                          setState(() => _data['todo'] = value);
                        },
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          prefixIcon: Icon(Icons.edit),
                          counterText: '',
                          border: OutlineInputBorder(
                            gapPadding: 4.0,
                          ),
                          labelText: 'TODO',
                          hintText: 'TODO',
                        ),
                        autofocus: false,
                      ),
                      SizedBox(
                        height: 20.0,
                      ),
                      RaisedButton(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 50.0,
                          vertical: 20.0,
                        ),
                        child: Text(
                          'نشر',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                          ),
                        ),
                        color: colorList[2],
                        onPressed: () async {
                          if (_data['dname'] == '' ||
                              _data['date'] == '' ||
                              _data['todo'] == '') {
                            showToast(
                                msg: 'ادخل جميع الحقول',
                                fontColor: Colors.white,
                                context: context,
                                backgroundColor: Colors.black);
                          } else {
                            setState(() => showSpinner = true);
                            var response = await networking.postData(
                                'https://api-department-app.herokuapp.com/sheet',
                                _data);
                            response == 200
                                ? showToast(
                                    msg: 'تم النشر',
                                    fontColor: Colors.white,
                                    context: context,
                                    backgroundColor: Colors.black)
                                : showToast(
                                    msg: 'حدث خطا',
                                    fontColor: Colors.white,
                                    context: context,
                                    backgroundColor: Colors.red);

                            setState(() => showSpinner = false);
                            Navigator.pop(context);
                          }
                        },
                      ),
                      SizedBox(
                        height: 40.0,
                      ),
                      Row(
                        children: <Widget>[],
                      )
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
