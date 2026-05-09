import 'package:flutter/material.dart';

class GreetingPage extends StatefulWidget {
  final String? userName;

  const GreetingPage({super.key, this.userName});

  @override
  State<GreetingPage> createState() => _GreetingPageState();
}

class _GreetingPageState extends State<GreetingPage> {
  @override
  Widget build(BuildContext context) {
    // var appState = context.watch<MyHomePage>;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('back'),
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Hello',
              style: TextStyle(
                color: Colors.blue[800],
                fontFamily: 'Edu',
                fontSize: 50.0,
                fontWeight: FontWeight.w600,
              ),
            ),
            Container(
              width: 400,
              height: 250,
              decoration: BoxDecoration(
                border: BoxBorder.all(color: Colors.blue),
                borderRadius: BorderRadius.all(Radius.circular(12.0)),
                image: DecorationImage(
                  image: AssetImage('assets/hello.jpg'),
                  fit: BoxFit.fitWidth,
                ),
              ),
              child: Center(
                child: Text(
                  '${widget.userName}',
                  style: TextStyle(
                    fontFamily: 'Edu',
                    fontSize: 50,
                    fontWeight: FontWeight.w500,
                    color: Colors.blue[800],
                  ),
                ),
              ),
            ),
            // ElevatedButton(
            //   onPressed: () {},
            //   child: Icon(Icons.home),
            //   style: ButtonStyle(
            //     shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
            //       RoundedRectangleBorder(
            //         borderRadius: BorderRadius.all(Radius.elliptical(10, 10)),
            //       ),
            //     ),
            //     backgroundColor: WidgetStatePropertyAll(Colors.blue[200]),
            //     fixedSize: WidgetStatePropertyAll(Size(100, 50)),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
