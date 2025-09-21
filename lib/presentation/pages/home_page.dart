// ignore: unused_import
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
// ignore: unused_import
import '../../data/models/task_model.dart';
import '../cubit/task_cubit.dart';
// ignore: unused_import
import 'add_task_page.dart';
// ignore: unused_import
import 'profile_page.dart';
// ignore: unused_import
import '../widgets/task_card.dart';


class HomePage extends StatelessWidget {
const HomePage({super.key});


@override
Widget build(BuildContext context) {
return BlocProvider(
create: (_) => TaskCubit(),
child: const HomeView(),
);
}
}


class HomeView extends StatefulWidget {
const HomeView({super.key});


@override
State<HomeView> createState() => _HomeViewState();
}


class _HomeViewState extends State<HomeView> {
// ignore: unused_field
DateTime _selected = DateTime.now();


@override
Widget build(BuildContext context) {
final settings = Hive.box('settings');
final name = settings.get('username', defaultValue: 'User');
// ignore: unused_local_variable
final imgPath = settings.get('user_image_path');


return Scaffold(
appBar: AppBar(
title: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [Text('Hello, $name'), Text(DateFormat.yMMMMd() as String)])));}}