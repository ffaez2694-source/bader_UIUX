import 'package:flutter/material.dart';
import 'package:testuiux/createaccountforteam.dart';
import 'package:testuiux/createaccountforvol.dart';
import 'package:testuiux/createtask.dart';
import 'package:testuiux/detialstask.dart';
import 'package:testuiux/givepoint.dart';
import 'package:testuiux/googleform.dart';
import 'package:testuiux/homepage.dart';
import 'package:testuiux/login.dart';
import 'package:testuiux/nextcreatetesk.dart';
import 'package:testuiux/postofbose.dart';
import 'package:testuiux/profile.dart';
import 'package:testuiux/sharemembers.dart';
import 'package:testuiux/showallteam.dart';
import 'package:testuiux/showevent.dart';
import 'package:testuiux/showtask.dart';
import 'package:testuiux/sidepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AddTaskScreen(),
      routes: {
        "createaccountforteam": (context) => TeamRegisterScreen(),
        "createaccountforvol": (context) => RegisterScreen(),
        "createtask": (context) => AddTaskScreen(),
        "detialstask": (context) => TaskDetailScreen(),
        "givepoint": (context) => TeamProfileWithPointsGrant(),
        "googleform": (context) => CreateSurveyPage(),
        "homepage": (context) => VolunteerPostsScreen(),
        "login": (context) => LoginScreen(),
        "nextcreatetesk": (context) => AddTaskAdvancedScreen(),
        "postofbose": (context) => AnnouncementsScreen(),
        "profile": (context) => TeamProfileScreen(),
        "sharemembers": (context) => InviteMemberScreen(),
        "showallteam": (context) => TeamsDirectoryScreen(),
        "showevent": (context) => EventsScreen(),
        "showtask": (context) => TasksByCategoryScreen(),
        "sidepage": (context) => TeamDrawer(),
      },
    );
  }
}
