/// Named navigation tab indices and route metadata for MEASORA.
enum AppTab {
  home(0, 'Home'),
  explore(1, 'Explore'),
  compare(2, 'Compare'),
  learn(3, 'Learn'),
  saved(4, 'Saved');

  const AppTab(this.tabIndex, this.label);

  final int tabIndex;
  final String label;
}
