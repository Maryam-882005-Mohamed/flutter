import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/counterCubit/counterLogic.dart';
import '../cubit/counterCubit/counterState.dart';

class FirstApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterLogic(),
      child: BlocConsumer<CounterLogic, CounterState>(
        listener: (context, state) {},
        builder: (context, state) {
          CounterLogic obj = BlocProvider.of<CounterLogic>(context);

          return Scaffold(
            appBar: AppBar(
              title: Text("Counter App"),
              backgroundColor: Colors.blue,
              centerTitle: true,
              leading: Icon(Icons.add_alarm_sharp),
              actions: [
                Icon(Icons.logout_rounded),
                SizedBox(width: 20),
                Icon(Icons.face),
              ],
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "   Counter  ",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "${obj.c}",
                    style: TextStyle(fontSize: 40, color: Colors.black),
                  ),
                  SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MaterialButton(
                        color: Colors.green,
                        textColor: Colors.white,
                        child: Text(" + "),
                        onPressed: () {
                          obj.PCounter();
                        },
                      ),
                      SizedBox(width: 20),
                      MaterialButton(
                        color: Colors.red,
                        textColor: Colors.white,
                        child: Text(" - "),
                        onPressed: () {
                          obj.MCounter();
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  MaterialButton(
                    color: Colors.lightBlueAccent,
                    textColor: Colors.white,
                    child: Text(" R "),
                    onPressed: () {
                      obj.RCounter();
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
