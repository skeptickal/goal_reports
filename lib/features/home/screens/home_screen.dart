import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goal_reports/features/home/cubits/verse_of_the_day/verse_of_the_day_cubit.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Verse of the Day',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                      ),
                      'For God so loved the world that he gave his one and only Son, that whoever believes in him shall not perish but have eternal life.',
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [Text('- John 3:16')],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 60),
              ElevatedButton(
                onPressed: () async {
                  await context.read<VerseOfTheDayCubit>().getVerseOfTheDay();
                },
                child: Text('Generate New Report'),
              ),
              SizedBox(height: 20),
              ListTile(
                title: Text('Report 1'),
                subtitle: Text('report type: goal_report'),
                onTap: () {},
                trailing: Icon(Icons.chevron_right),
              ),
              ListTile(
                title: Text('Report 2'),
                subtitle: Text('report type: goal_report'),
                onTap: () {},
                trailing: Icon(Icons.chevron_right),
              ),
              ListTile(
                title: Text('Report 3'),
                subtitle: Text('report type: goal_report'),
                onTap: () {},
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
