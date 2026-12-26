enum OnboardingIllustrationType { manageTasks, dailyRoutine, organizeTasks }

class OnboardingSlide {
  const OnboardingSlide({
    required this.title,
    required this.description,
    required this.illustration,
  });

  final String title;
  final String description;
  final OnboardingIllustrationType illustration;
}

const List<OnboardingSlide> kOnboardingSlides = [
  OnboardingSlide(
    title: 'Manage your tasks',
    description:
        'You can easily manage all of your daily tasks in UpTodo for free',
    illustration: OnboardingIllustrationType.manageTasks,
  ),
  OnboardingSlide(
    title: 'Create daily routine',
    description:
        'In UpTodo you can create your personalized routine to stay productive',
    illustration: OnboardingIllustrationType.dailyRoutine,
  ),
  OnboardingSlide(
    title: 'Organize your tasks',
    description: 'You can organize your daily tasks by adding your tasks into separate categories',
    illustration: OnboardingIllustrationType.organizeTasks,
  ),
];
