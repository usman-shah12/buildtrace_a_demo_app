class OnboardViewModel {
  final String title;
  final String desc;

  OnboardViewModel({required this.title, required this.desc});
}

List<OnboardViewModel> onboardingdata = [
  OnboardViewModel(
    title: "INSTRUCTIONS",
    desc:
        "Effortlessly track and manage your trades with our intuitive app designed for traders of all levels.",
  ),
  OnboardViewModel(
    title: "WHAT'S NEW?",
    desc:
        "Connect with fellow traders and grow your network. Add friends to share insights, strategies, and updates.",
  ),
  OnboardViewModel(
    title: "GET STARTED",
    desc: "Kickstart your trading journey with ease! Tap Get Started to begin.",
  ),
];
