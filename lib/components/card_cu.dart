import 'package:flutter/material.dart';

class CardCU extends StatelessWidget {
  final Function onTap;
  final String mainTitle;
  final Widget leading;
  final Widget trailing;
  final Color color;

  const CardCU({
    this.onTap,
    this.color,
    this.mainTitle,
    this.leading,
    this.trailing,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              ListTile(
                leading: leading,
                title: Text(
                  mainTitle,
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width / 20,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
        color: color ?? Colors.white,
        margin: EdgeInsets.all(10),
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}
