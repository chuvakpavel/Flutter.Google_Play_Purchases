class Course {
  final String title;
  final String description;
  final bool isPremium;

  Course({
    required this.title,
    required this.description,
    this.isPremium = false,
  });
}

final List<Course> allCourses = [
  Course(title: 'Flutter basics', description: 'Course for beginners.', isPremium: false),
  Course(
    title: 'Advanced Flutter: State Management',
    description: 'Learn to effectively manage app state.',
    isPremium: true,
  ),
  Course(
    title: 'Dart: Deep Dive',
    description: 'Learning the intricacies of the Dart programming language.',
    isPremium: false,
  ),
  Course(
    title: 'Flutter & Firebase: Creating a backend',
    description: 'Building a Full-Fledged App Using Firebase.',
    isPremium: true,
  ),
];
