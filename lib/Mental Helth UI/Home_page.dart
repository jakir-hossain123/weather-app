import 'package:flutter/material.dart';
import 'package:my_app/Mental%20Helth%20UI/util/emoticon_face.dart';
import 'package:my_app/Mental%20Helth%20UI/util/exercise_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[800],
      bottomNavigationBar: BottomNavigationBar(
         items: [
           BottomNavigationBarItem(icon: Icon(Icons.home),label:'home'
           ),
           BottomNavigationBarItem(icon: Icon(Icons.message),label:'message'
           ),
           BottomNavigationBarItem(icon: Icon(Icons.person),label:'person'
           )
         ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Column(

            // greeting row
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Column(children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // hi jared!
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hi, Jared!",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24
                              ),
                            ),
                            const SizedBox(height: 8,),
                            Text(
                              '21 Dec, 2025',
                              style: TextStyle(
                                  color: Colors.blue[200]
                              ),
                            )
                          ],
                        ),
                      ),

                      // Notification

                      Container(
                        decoration: BoxDecoration(
                            color: Colors.blue[600],
                            borderRadius: BorderRadius.circular(12)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Icon(
                            Icons.notifications,
                            color: Colors.white,
                          ),
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 25,),

                  //search bar
                  Container(
                      decoration: BoxDecoration(
                          color: Colors.blue[600],
                          borderRadius: BorderRadius.circular(12)
                      ),
                      child:
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(children: [
                          Icon(
                            Icons.search,
                            color: Colors.white,
                          ),
                          SizedBox(width: 5,),
                          Text('Search',style: TextStyle(
                              color: Colors.white
                          ),
                          )
                        ],
                        ),
                      )
                  ),
                  const SizedBox(height: 25,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "How do you feel",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18
                        ),
                      ),
                      Icon(Icons.more_horiz,
                        color: Colors.white,
                      )
                    ],
                  ),
                  const SizedBox(height: 25,),
                  // 4 different faces
                  Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      //bad
                      Column(
                        children: [
                          EmoticonFace(emoji: '😞',),
                          SizedBox(height: 8,),
                          Text(
                            'Bad',
                            style: TextStyle(
                                color: Colors.white
                            ),
                          )
                        ],
                      ),


                      //fine
                      Column(
                        children: [
                          EmoticonFace(emoji: '🙂',),
                          SizedBox(height: 8,),
                          Text(
                            'Fine',
                            style: TextStyle(
                                color: Colors.white
                            ),
                          )
                        ],
                      ),

                      //well
                      Column(
                        children: [
                          EmoticonFace(emoji: '😊',),
                          SizedBox(height: 8,),
                          Text(
                            'Well',
                            style: TextStyle(
                                color: Colors.white
                            ),
                          )
                        ],
                      ),


                      //excellent
                      Column(
                        children: [
                          EmoticonFace(emoji: '🤩',),
                          SizedBox(height: 8,),
                          Text(
                            'Excellent',
                            style: TextStyle(
                                color: Colors.white
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ],
                ),
              ),
                    ],
                    ),
            const SizedBox(height: 25,),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(55),
                    topRight: Radius.circular(55)
                  ),
                ),

                child: Center(child:
                  Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: Column(
                      children: [

                        // Exercise Heading
                     Expanded(
                       child: ListView(
                         children: [
                           ExerciseTile(icon: Icon(Icons.favorite), excName: 'Speaking Skills', numberOfExercises: 16, bgColor: Colors.orange,),
                           ExerciseTile(icon: Icon(Icons.person), excName: 'Reading Skills', numberOfExercises: 8, bgColor: Colors.green,),

                           ExerciseTile(icon: Icon(Icons.star), excName: 'Writing Skills', numberOfExercises: 6, bgColor: Colors.pinkAccent,),

                           ExerciseTile(icon: Icon(Icons.filter_sharp), excName: 'Running Skils', numberOfExercises: 3, bgColor: Colors.black54,),


                         ],
                       ),
                     )
    ]
              ),
            ),
            ),
    ),
            )

    ]
        ),
      )
    );
  }
}
