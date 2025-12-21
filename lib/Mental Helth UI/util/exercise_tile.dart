import 'package:flutter/material.dart';

class ExerciseTile extends StatelessWidget {
final  icon;
final String excName;
final int numberOfExercises;
final Color bgColor;


  const ExerciseTile({
    super.key,
    required this.icon,
    required this.excName,
    required this.numberOfExercises,
    required this.bgColor
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16)
        ),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                      padding: EdgeInsets.all(16),color: bgColor,
                      child: Icon(
                        Icons.favorite,
                        color: Colors.white,
                      )),
                ),
                SizedBox(width: 12,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //title
                    Text(excName,
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold
                      ),
                    ),

                    //sub title
                    Text("$numberOfExercises. Exercises")
                  ],
                ),
              ],),
            Icon(Icons.more_horiz)

          ],
        ),
      ),
    );
  }
}
