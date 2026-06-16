import 'package:flutter/material.dart';
import 'package:todo_app/util/my_button.dart';

class DialogBox extends StatelessWidget {
  DialogBox({super.key, required this.controller, required this.onSave, required this.onCancle});

  final controller;
  VoidCallback onSave;
  VoidCallback onCancle;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow[300],
      content: Container(
        height: 120, 
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            //get user input
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Add a new task',
              ),
            ),

            // buttons -> save & cancel

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                //Save button
                MyButton(text: 'Save', onPressed: onSave),

                const SizedBox(width: 4,),

                //Cancel button
                MyButton(text: 'Cancel', onPressed: onCancle),
              ],
            )

          ],
        ), 
      ),
    );
  }
}