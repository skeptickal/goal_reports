import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:goal_reports/features/home/cubits/you_version/you_version_cubit.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final DateTime now = DateTime.now();
    final int dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays + 1;
    context.read<YouVersionCubit>().getVerseOfTheDay(dayOfYear);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<YouVersionCubit, YouVersionState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text(
              'Home',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
            backgroundColor: Colors.indigo,
          ),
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
                    child: (state.isLoading != null && state.isLoading!)
                        ? Center(
                            child: const SpinKitThreeBounce(
                              color: Colors.indigo,
                              size: 24.0,
                            ),
                          )
                        : Column(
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
                                state.passage != null &&
                                        state.passage?.content != null
                                    ? state.passage!.content!
                                    : 'No verse available.',
                              ),
                              SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    state.passage != null &&
                                            state.passage?.reference != null
                                        ? '- ${state.passage!.reference!}'
                                        : '- John 3:16',
                                  ),
                                ],
                              ),
                            ],
                          ),
                  ),
                  SizedBox(height: 60),
                  ElevatedButton(
                    onPressed: () async {},
                    child: Text(
                      'Generate New Report',
                      style: TextStyle(fontSize: 14, color: Colors.indigo),
                    ),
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
      },
    );
  }
}
