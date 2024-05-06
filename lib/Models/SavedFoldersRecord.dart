class SavedFoldersRecord {
  final String title;
  final String description;
  final String icon;
  final String path;
  final String? subtitle;
  final bool favorite;

  SavedFoldersRecord({
    required this.title,
    required this.description,
    required this.path,
    required this.icon,
    this.subtitle,
    required this.favorite
});
}