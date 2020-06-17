import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:page_transition/page_transition.dart';
import 'package:physics_squad_api_manager/components/card_cu.dart';
import 'package:physics_squad_api_manager/screens/add.dart';
import 'package:physics_squad_api_manager/screens/delete.dart';
import 'package:physics_squad_api_manager/screens/edit.dart';

class Home extends StatelessWidget {
  List<Color> colorList = [
    Color(0xff27B3AE),
    Color(0xffEE786D),
    Color(0xff6F7CF0),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Sheet Managers',
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: ListView(
          shrinkWrap: true,
          children: [
            CardCU(
              onTap: () {
                Navigator.push(
                  context,
                  PageTransition(
                    type: PageTransitionType.leftToRight,
                    child: Edit(),
                  ),
                );
              },
              color: colorList[0],
              leading: FaIcon(FontAwesomeIcons.edit),
              mainTitle: 'Edit Sheet',
            ),
            CardCU(
              onTap: () {
                Navigator.push(
                  context,
                  PageTransition(
                    type: PageTransitionType.leftToRight,
                    child: Add(),
                  ),
                );
              },
              color: colorList[2],
              leading: FaIcon(FontAwesomeIcons.plus),
              mainTitle: 'Add Sheet',
            ),
            CardCU(
              onTap: () {
                Navigator.push(
                  context,
                  PageTransition(
                    type: PageTransitionType.leftToRight,
                    child: Delete(),
                  ),
                );
              },
              color: colorList[1],
              leading: FaIcon(FontAwesomeIcons.trash),
              mainTitle: 'Delete Sheet',
            ),
          ],
        ),
      ),
    );
  }
}
