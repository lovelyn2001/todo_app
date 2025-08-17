import 'package:flutter/material.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  List<bool> checkboxStatus = [];
  List<String> tasks = [];
  String newTasksT = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlueAccent,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(
              top: 60.0,
              right: 30.0,
              left: 30.0,
              bottom: 30.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30.0,
                  child: Icon(
                    Icons.list,
                    size: 30.0,
                    color: Colors.lightBlueAccent,
                  ),
                ),
                const SizedBox(height: 10.0),
                Text('To Do', style: Theme.of(context).textTheme.headlineLarge),
                Text(
                  '12 Tasks',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.0),
                  topRight: Radius.circular(20.0),
                ),
              ),
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30.0,
                      vertical: 10.0,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          tasks[index],
                          style: Theme.of(context).textTheme.bodySmall!
                              .copyWith(
                                decoration: checkboxStatus[index]
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                        ),
                        Checkbox(
                          value: checkboxStatus[index],
                          onChanged: (value) {
                            setState(() {
                              checkboxStatus[index] = value!;
                            });
                          },
                        ),
                      ],
                    ),
                  );
                },
                // child: ListView(
                //   padding: const EdgeInsets.symmetric(
                //     horizontal: 30,
                //     vertical: 30,
                //   ),
                //   children: [
                //     Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         Text(
                //           'Buy milk',
                //           style: Theme.of(context).textTheme.bodySmall!.copyWith(
                //             decoration: checkboxStatus[0]
                //                 ? TextDecoration.lineThrough
                //                 : null,
                //           ),
                //         ),
                //         Checkbox(
                //           value: checkboxStatus[0],
                //           onChanged: (value) {
                //             setState(() {
                //               checkboxStatus[0] = value!;
                //             });
                //           },
                //         ),
                //       ],
                //     ),
                //     Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         Text(
                //           'Buy eggs',
                //           style: Theme.of(context).textTheme.bodySmall!.copyWith(
                //             decoration: checkboxStatus[1]
                //                 ? TextDecoration.lineThrough
                //                 : null,
                //           ),
                //         ),
                //         Checkbox(
                //           value: checkboxStatus[1],
                //           onChanged: (value) {
                //             setState(() {
                //               checkboxStatus[1] = value!;
                //             });
                //           },
                //         ),
                //       ],
                //     ),
                //     Row(
                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //       children: [
                //         Text(
                //           'Buy bread',

                //           style: Theme.of(context).textTheme.bodySmall!.copyWith(
                //             decoration: checkboxStatus[2]
                //                 ? TextDecoration.lineThrough
                //                 : null,
                //           ),
                //         ),
                //         Checkbox(
                //           value: checkboxStatus[2],
                //           onChanged: (value) {
                //             setState(() {
                //               checkboxStatus[2] = value!;
                //             });
                //           },
                //         ),
                //       ],
                //     ),
                //   ],
                // ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Container(
                padding: EdgeInsets.only(top: 20.0, left: 30.0, right: 30.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.0),
                    topRight: Radius.circular(20.0),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Text(
                        'Add Task',
                        style: Theme.of(context).textTheme.headlineLarge!
                            .copyWith(color: Colors.lightBlueAccent),
                      ),
                    ),
                    TextField(
                      textAlign: TextAlign.center,
                      onChanged: (text) {
                        setState(() {
                          newTasksT = text;
                        });
                      },
                      style: TextStyle(color: Colors.black54, fontSize: 16.0),
                      autofocus: true,
                      decoration: InputDecoration(
                        enabledBorder: UnderlineInputBorder(
                          borderSide: const BorderSide(
                            color: Colors.lightBlueAccent,
                            width: 5.0,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.0),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          tasks.add(newTasksT);
                          checkboxStatus.add(false);
                        });
                        Navigator.pop(context);
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.lightBlueAccent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(side: BorderSide.none),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Add',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },

        backgroundColor: Colors.lightBlueAccent,
        shape: CircleBorder(),
        foregroundColor: Colors.white,

        elevation: 10.0,
        child: const Icon(Icons.add),
      ),
    );
  }
}
