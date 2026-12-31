/// Named navigation tab indices and route metadata for MEASORA.
enum AppTab {
  home(0, 'Home'),
  measure(1, 'Measure'),
  history(2, 'History'),
  settings(3, 'Settings');

  const AppTab(this.tabIndex, this.label);

  final int tabIndex;
  final String label;
}
