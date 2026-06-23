import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:translator/translator.dart';

class Ui extends StatefulWidget {
  @override
  State<Ui> createState() => _UiState();
}

class _UiState extends State<Ui> {
  Future<void> voice() async {
    if (transalatedtext.isNotEmpty) {
      await tts.setLanguage(tolanguage!);
      await tts.speak(transalatedtext);
    }
  }

  Future<void> transulate() async {
    if (textcontroller.text.isEmpty) {
      return;
    }
    var translation = await translator.translate(
      textcontroller.text,
      from: fromlanguage!,
      to: tolanguage!,
    );
    setState(() {
      transalatedtext = translation.text;
    });
  }

  final formkey = GlobalKey<FormState>();

  GoogleTranslator translator = GoogleTranslator();
  FlutterTts tts = FlutterTts();
  String? fromlanguage = "en";

  String? tolanguage = "hi";

  String transalatedtext = "";

  final Map<String, String> languages = {
    "English": "en",
    "Hindi": "hi",
    "Spanish": "es",
    "German": "de",
    "Japanese": "ja",
    "Malayalam": "ml",
  };
  TextEditingController textcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Language Translator",
          style: TextStyle(
            color: const Color.fromARGB(255, 248, 247, 247),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 25, 25, 25),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formkey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const SizedBox(height: 50),

                    DropdownButton(
                      value: fromlanguage,
                      items: languages.entries.map((e) {
                        return DropdownMenuItem(
                          child: Text(e.key),
                          value: e.value,
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          fromlanguage = value;
                        });
                      },
                    ),
                    const SizedBox(width: 20),
                    Icon(Icons.arrow_forward),
                    const SizedBox(width: 20),

                    DropdownButton(
                      value: tolanguage,
                      items: languages.entries.map((e) {
                        return DropdownMenuItem(
                          child: Text(e.key),
                          value: e.value,
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          tolanguage = value;
                        });
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                TextFormField(
                  minLines: 1,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                  controller: textcontroller,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Description feild is empty ";
                    } else {
                      return null;
                    }
                  },

                  decoration: InputDecoration(
                    labelText: "Enter here ",
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 0, 0, 0),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 0, 0, 0),
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 0, 0, 0),
                      ),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 0, 0, 0),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    transulate();
                  },
                  child: Text("Translate"),
                ),
                IconButton(onPressed: voice, icon: Icon(Icons.volume_up)),
                const SizedBox(height: 30),
                Text(transalatedtext, style: TextStyle(fontSize: 30)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
