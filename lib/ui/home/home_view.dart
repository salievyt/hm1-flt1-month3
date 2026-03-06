import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:hm1_month3/router/app_router.gr.dart';

@RoutePage()
class HomeView extends StatefulWidget {
  final int count;
  HomeView({super.key, this.count = 0});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late int _currentCount;

  @override
  void initState() {
    super.initState();
    _currentCount = widget.count;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 30),
              Text("Счёт $_currentCount"),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () async {
                  final result = await context.pushRoute<int>(CounterView(count: _currentCount));
                  if (result != null) {
                    setState(() {
                      _currentCount = result;
                    });
                  }
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(Colors.blue),
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  padding: WidgetStateProperty.all(
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  ),
                ),
                child: Text(
                  "Перейти на счётчик",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
