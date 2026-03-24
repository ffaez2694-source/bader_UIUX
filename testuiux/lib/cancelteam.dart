import 'package:flutter/material.dart';

class TeamMoreMenu extends StatelessWidget {
  const TeamMoreMenu({Key? key}) : super(key: key);

  Widget buildMenuItem(BuildContext context,
      {required IconData icon,
      required String label,
      Color? labelColor,
      required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: labelColor ?? Colors.black),
      title: Text(
        label,
        style: TextStyle(
          color: labelColor ?? Colors.black,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        buildMenuItem(
          context,
          icon: Icons.add_circle_outline,
          label: 'منح نقاط',
          onTap: () {},
        ),
        buildMenuItem(
          context,
          icon: Icons.block,
          label: 'حظر',
          labelColor: Colors.red,
          onTap: () {},
        ),
      ],
    );
  }
}


