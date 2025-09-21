import 'package:flutter/material.dart';


class ColorPickerRow extends StatelessWidget {
final int selected;
final ValueChanged<int> onSelect;
const ColorPickerRow({super.key, required this.selected, required this.onSelect});


static const colors = [0xFF6C6CE5, 0xFFFF6B6B, 0xFFFFC857, 0xFF6BE7B3];


@override
Widget build(BuildContext context) {
return Row(
children: colors.map((c) {
// ignore: unused_local_variable
final idx = colors.indexOf(c);
return GestureDetector(
onTap: () => onSelect(c),
child: Container(
margin: const EdgeInsets.symmetric(horizontal: 6),
width: 36,
height: 36,
decoration: BoxDecoration(
color: Color(c),
shape: BoxShape.circle,
border: selected == c ? Border.all(width: 3, color: Colors.black) : null,
),
),
);
}).toList(),
);
}
}