import 'package:flutter/material.dart';
import 'package:physics_squad_api_manager/services/networking.dart';
import 'package:physics_squad_api_manager/services/toast.dart';

class Delete extends StatefulWidget {
  @override
  _DeleteState createState() => _DeleteState();
}

class _DeleteState extends State<Delete> {
  int id;
  List<Color> colorList = [
    Color(0xff27B3AE),
    Color(0xffEE786D),
    Color(0xff6F7CF0),
  ];
  Networking networking = Networking();
  bool showSpinner = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Delete Sheet'),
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
                          setState(() => id = int.parse(value));
                        },
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          prefixIcon: Icon(Icons.person),
                          counterText: '',
                          border: OutlineInputBorder(
                            borderSide: BorderSide(),
                            gapPadding: 4.0,
                          ),
                          labelText: 'ID',
                          hintText: 'Sheet ID',
                        ),
                        autofocus: false,
                      ),
                      SizedBox(height: 20),
                      RaisedButton(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 50.0,
                          vertical: 20.0,
                        ),
                        child: Text(
                          'Delete',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                          ),
                        ),
                        color: Colors.red[500],
                        onPressed: () async {
                          if (id != null) {
                            setState(() => showSpinner = true);
                            var response = await networking.deleteData(
                                'https://api-department-app.herokuapp.com/delete_sheet/$id');
                            response == 'Deleted'
                                ? showToast(
                                    msg: 'تم المسح',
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
                          } else {
                            showToast(
                                msg: 'Enter Sheet ID',
                                fontColor: Colors.white,
                                context: context,
                                backgroundColor: Colors.black);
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
