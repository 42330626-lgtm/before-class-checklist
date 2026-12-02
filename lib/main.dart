
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const BeforeClassPage(),
    );
  }
}

class BeforeClassPage extends StatefulWidget {
  const BeforeClassPage({super.key});

  @override
  State<BeforeClassPage> createState() => _BeforeClassPageState();
}

class _BeforeClassPageState extends State<BeforeClassPage> {

  List<String> items = [
    "Laptop",
    "Charger",
    "Lecture notes",
    "Student ID",
    "Water bottle"
  ];

  List<bool> checked = [false, false, false, false, false];

  String message = "";

  @override
  Widget build(BuildContext context) {

    int selectedCount = checked.where((item) => item).length;
    int remainingCount = items.length - selectedCount;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FA),

      appBar: AppBar(
        title: const Text("Before Class"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const Text(
              "Check your things before going to university!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Selected: $selectedCount"),
                Text("Remaining: $remainingCount"),
              ],
            ),

            const SizedBox(height: 10),


            const SizedBox(height: 20),

            for (int i = 0; i < items.length; i++)
              Card(
                child: CheckboxListTile(
                  title: Text(items[i]),
                  value: checked[i],
                  activeColor: Colors.blue,
                  onChanged: (value) {
                    setState(() {
                      checked[i] = value!;
                    });
                  },
                ),
              ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(15),
                ),

                onPressed: () {
                  setState(() {
                    if (checked.every((item) => item == true)) {
                      message = "You're ready for university!";
                    } else {
                      message = "You still have some things to prepare!";
                    }
                  });
                },

                child: const Text("Check my list"),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
