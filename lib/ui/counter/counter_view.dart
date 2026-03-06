import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class CounterView extends StatefulWidget {
  int count;
  CounterView({super.key, required this.count});

  @override
  State<CounterView> createState() => _CounterViewState();
}

class _CounterViewState extends State<CounterView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 30),
              Text("Счёт ${widget.count}"),
              SizedBox(height: 20,),
              ElevatedButton(
                onPressed: (){
                  setState(() {
                    widget.count++;
                  });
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
                 child: Text("Увеличить счёт", style: TextStyle(color: Colors.white),)
              ),
              SizedBox(height: 10,),
              ElevatedButton(
                onPressed: (){
                  setState(() {
                    widget.count--;
                  });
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
                child: Text("Унизить счёт", style: TextStyle(color: Colors.white))
              ),
              SizedBox(height: 10,),
              ElevatedButton(
                onPressed: (){
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Сохранено: ${widget.count}')),
                  );
                  context.router.maybePop(widget.count);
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
                child: Text("Сохранить", style: TextStyle(color: Colors.white))
              ),
            ],
          )
        )
      ),
    );
  }
}
