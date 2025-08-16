import 'package:currency_converter/display_name.dart';
import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("DEVELOPERS")),
      body: const Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              DisplayName(name: "SOLUADE ANTHONIA OMODOYINSOLA 22/1403"),
              DisplayName(name: "TASLIM KANYINSOLA ADEOLA 22/1963"),
              DisplayName(name: "AJIBOYE IFEOLUWA JOHN 22/0617"),
              DisplayName(name: "KEBIRU YUSUF GODWIN 22/0770"),
              DisplayName(name: "ADENIYI ADEMOLU RAHEEM 22/2940"),
              DisplayName(name: "ALAO BREAKTHROUGH HEPHZIBAH 22/2987"),
              DisplayName(name: "OKOLIE OSINACHUKWU MIRACLE 22/2036"),
              DisplayName(name: "OKEREKE SPLENDOUR CHIBULIE 22/2128"),
              DisplayName(name: "OGUNYEMI OLAOLUWAKITAN SERITA 22/1547"),
              DisplayName(name: "AWEDA VICTORY 22/2396")
            ],
          ),
        ),
      ),
    );
  }
}
