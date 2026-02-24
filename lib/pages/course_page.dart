import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:subscription_demo/models/course.dart';
import 'package:subscription_demo/pages/subscription_page.dart';
import 'package:subscription_demo/services/subscription_manager.dart';

class CoursePage extends StatelessWidget {
  const CoursePage({super.key});

  @override
  Widget build(BuildContext context) {
    final subscriptionManager = Provider.of<SubscriptionManager>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Courses', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (!subscriptionManager.isSubscribed)
              Container(
                margin: const EdgeInsets.all(16.0),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Unlock all premium courses!',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SubscriptionPage()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text('Buy a Subscription'),
                    ),
                  ],
                ),
              ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: allCourses.length,
              itemBuilder: (context, index) {
                final course = allCourses[index];
                final isPremiumAndLocked = course.isPremium && !subscriptionManager.isSubscribed;

                return Card(
                  elevation: 4.0,
                  margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16.0),
                    title: Text(
                      course.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: isPremiumAndLocked ? Colors.grey : Colors.black,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        isPremiumAndLocked ? 'Premium content' : course.description,
                        style: TextStyle(color: isPremiumAndLocked ? Colors.grey[600] : Colors.black54),
                      ),
                    ),
                    trailing: isPremiumAndLocked
                        ? const Icon(Icons.lock, color: Colors.redAccent, size: 28)
                        : const Icon(Icons.check_circle, color: Colors.green, size: 28),
                    onTap: () {
                      if (isPremiumAndLocked) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'A subscription is required to access this course.',
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Course "${course.title}" available!',
                            ),
                          ),
                        );
                      }
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}