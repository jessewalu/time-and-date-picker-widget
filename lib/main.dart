import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Time & Date Picker Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  // Shows the Date Picker
  Future<void> pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,

      // Property 1: initialDate – starting date shown when picker opens
      initialDate: DateTime.now(),

      // Property 2: firstDate – earliest selectable date
      firstDate: DateTime(2020),

      // Property 3: lastDate – latest selectable date
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  // Shows the Time Picker
  Future<void> pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,

      // Property 4: initialTime – default time shown
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointment Scheduler'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Select Appointment Date & Time',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: pickDate,
              icon: const Icon(Icons.calendar_today),
              label: const Text('Pick Date'),
            ),

            const SizedBox(height: 10),

            ElevatedButton.icon(
              onPressed: pickTime,
              icon: const Icon(Icons.access_time),
              label: const Text('Pick Time'),
            ),

            const SizedBox(height: 30),

            if (selectedDate != null)
              Text(
                'Selected Date: ${selectedDate!.toLocal().toString().split(' ')[0]}',
                style: const TextStyle(fontSize: 16),
              ),

            if (selectedTime != null)
              Text(
                'Selected Time: ${selectedTime!.format(context)}',
                style: const TextStyle(fontSize: 16),
              ),
          ],
        ),
      ),
    );
  }
}
