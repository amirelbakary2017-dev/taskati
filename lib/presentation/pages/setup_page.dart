import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hive/hive.dart';
import 'home_page.dart';


class SetupPage extends StatefulWidget {
const SetupPage({super.key});


@override
State<SetupPage> createState() => _SetupPageState();
}


class _SetupPageState extends State<SetupPage> {
final _controller = TextEditingController();
File? _image;


Future<void> _pickImage() async {
final XFile? x = await ImagePicker().pickImage(source: ImageSource.gallery);
if (x != null) setState(() => _image = File(x.path));
}


@override
Widget build(BuildContext context) {
return Scaffold(
body: Padding(
padding: const EdgeInsets.all(24.0),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
GestureDetector(
onTap: _pickImage,
child: CircleAvatar(
radius: 56,
backgroundImage: _image != null ? FileImage(_image!) : null,
child: _image == null ? const Icon(Icons.camera_alt, size: 36) : null,
),
),
const SizedBox(height: 20),
TextField(
controller: _controller,
decoration: const InputDecoration(labelText: 'Enter your name'),
),
const SizedBox(height: 12),
ElevatedButton(
onPressed: () async {
if (_controller.text.isEmpty) return;
final box = Hive.box('settings');
await box.put('username', _controller.text);
if (_image != null) await box.put('user_image_path', _image!.path);
Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage()));
},
child: const Text('Continue'))
],
),
),
);
}
}