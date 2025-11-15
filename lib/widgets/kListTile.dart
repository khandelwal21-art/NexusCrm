import 'package:flutter/material.dart';

class Klisttile extends StatelessWidget {
  final IconData leading;
  final String title;
  final IconData? trailingIcon;
  final  bool selected;



  const Klisttile({super.key,
    required this.leading,
    required this.title,
    this.trailingIcon,
    this.selected=false,


});

  @override
  Widget build(BuildContext context) {
    return
      Material(
        borderRadius: BorderRadius.circular(10),
        color: selected ? Colors.orange:Colors.black,
        child:

        ListTile(
        leading: Icon(leading, color:
        Colors.white,
        size: 16  ,
        ),
        title: Text(title,style: TextStyle(
          fontSize: 14,
          color: Colors.white,
          fontWeight: FontWeight.w400
        ),
        ),

        ),

        );



  }
}
