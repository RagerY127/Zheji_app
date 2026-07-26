/// 帖子数据模型
class Post {
  final String id;
  final String title;
  final String location;
  final String description;
  final String content;
  final String subtitle;
  final String likes;
  final String image;

  const Post({
    required this.id,
    required this.title,
    required this.location,
    required this.description,
    required this.content,
    required this.subtitle,
    required this.likes,
    this.image = 'images/icon/默认填充风景.jpg',
  });
}
