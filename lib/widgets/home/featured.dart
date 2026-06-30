import 'package:flutter/material.dart';

class Featured extends StatelessWidget {
  const Featured({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Featured',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold
            ),
          ),
          Text(
            'See All',
            style: TextStyle(
              color:const Color(0xff6055D8),
              fontWeight: FontWeight.w400,
              fontSize: 18
            ),
          )
        ],
        
      ),
    );
  }  

}