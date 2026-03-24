
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pedometer_provider.dart';

class PedometerScreen extends StatelessWidget {
  const PedometerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: const Icon(Icons.menu, color: Colors.white),
        title: const Text('Today', style: TextStyle(color: Colors.white)),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Row(
              children: [
                Text('Steps', style: TextStyle(color: Colors.white)),
                Icon(Icons.run_circle_outlined, color: Colors.yellow),
              ],
            ),
          ),
        ],
      ),
      body: Consumer<PedometerProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                _buildDateSelector(),
                const SizedBox(height: 30),
                _buildCircularProgress(provider),
                const SizedBox(height: 30),
                _buildExerciseDetails(provider),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildDateSelector() {
    // This is a simplified version of the date selector
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(7, (index) {
        final date = DateTime.now().add(Duration(days: index - 3));
        final isSelected = date.day == DateTime.now().day;
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.yellow : Colors.grey[800],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Text(
                '${date.day}'.padLeft(2, '0'),
                style: TextStyle(color: isSelected ? Colors.black : Colors.white),
              ),
              Text(
                ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'][date.weekday - 1],
                style: TextStyle(color: isSelected ? Colors.black : Colors.white),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildCircularProgress(PedometerProvider provider) {
    return Column(
      children: [
        SizedBox(
          width: 200,
          height: 200,
          child: CircularProgressIndicator(
            value: provider.steps / 10000, // Assuming a goal of 10,000 steps
            strokeWidth: 10,
            backgroundColor: Colors.grey[800],
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.yellow),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          '${provider.steps}',
          style: const TextStyle(color: Colors.white, fontSize: 50, fontWeight: FontWeight.bold),
        ),
        const Text('Report >', style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () => provider.toggleTracking(),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow, shape: const StadiumBorder()),
          child: Text(provider.isTracking ? 'Stop' : 'Start', style: const TextStyle(color: Colors.black)),
        ),
      ],
    );
  }

  Widget _buildExerciseDetails(PedometerProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Exercise', style: TextStyle(color: Colors.white, fontSize: 20)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildDetailCard(Icons.timer, provider.durationString, 'Duration'),
              _buildDetailCard(Icons.local_fire_department, '${provider.calories.toStringAsFixed(1)} Kcal', 'Calories'),
              _buildDetailCard(Icons.directions_run, '${provider.distance.toStringAsFixed(2)} Mile', 'Distance'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailCard(IconData icon, String value, String label) {
    return Expanded(
      child: Card(
        color: Colors.grey[850],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Icon(icon, color: Colors.yellow, size: 30),
              const SizedBox(height: 10),
              Text(value, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
              Text(label, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      backgroundColor: Colors.black,
      selectedItemColor: Colors.yellow,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Today'),
        BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.local_fire_department), label: ''),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
      ],
    );
  }
}
