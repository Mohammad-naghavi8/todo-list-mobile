enum TaskCategoryIcon {
  grocery,
  work,
  sport,
  design,
  university,
  social,
  music,
  health,
  movie,
  home,
  family,
  travel,
  book,
  code,
  pets,
  finance,
}

class TaskCategory {
  const TaskCategory({
    required this.id,
    required this.name,
    required this.colorValue,
    required this.icon,
  });

  final String id;
  final String name;
  final int colorValue;
  final TaskCategoryIcon icon;
}

const List<int> kCategoryColorPalette = [
  0xFFC9CC41,
  0xFF66CC41,
  0xFF41CCA7,
  0xFF4181CC,
  0xFF41A2CC,
  0xFFCC8441,
  0xFF9741CC,
  0xFFCC4173,
  0xFFFF8080,
  0xFF8875FF,
];

const List<TaskCategory> kDefaultTaskCategories = [
  TaskCategory(
    id: 'grocery',
    name: 'Grocery',
    colorValue: 0xFFCCFF80,
    icon: TaskCategoryIcon.grocery,
  ),
  TaskCategory(
    id: 'work',
    name: 'Work',
    colorValue: 0xFFFF9680,
    icon: TaskCategoryIcon.work,
  ),
  TaskCategory(
    id: 'sport',
    name: 'Sport',
    colorValue: 0xFF80FFFF,
    icon: TaskCategoryIcon.sport,
  ),
  TaskCategory(
    id: 'design',
    name: 'Design',
    colorValue: 0xFF80FFD9,
    icon: TaskCategoryIcon.design,
  ),
  TaskCategory(
    id: 'university',
    name: 'University',
    colorValue: 0xFF809CFF,
    icon: TaskCategoryIcon.university,
  ),
  TaskCategory(
    id: 'social',
    name: 'Social',
    colorValue: 0xFFFF80EB,
    icon: TaskCategoryIcon.social,
  ),
  TaskCategory(
    id: 'music',
    name: 'Music',
    colorValue: 0xFFFC80FF,
    icon: TaskCategoryIcon.music,
  ),
  TaskCategory(
    id: 'health',
    name: 'Health',
    colorValue: 0xFF80FFA3,
    icon: TaskCategoryIcon.health,
  ),
  TaskCategory(
    id: 'movie',
    name: 'Movie',
    colorValue: 0xFF80D1FF,
    icon: TaskCategoryIcon.movie,
  ),
  TaskCategory(
    id: 'home',
    name: 'Home',
    colorValue: 0xFFFFCC80,
    icon: TaskCategoryIcon.home,
  ),
];
