class ForumSite {
  static const host = 'bbs.huagongjxcn.com';
  static const origin = 'https://$host';
  static const api = '$origin/api/';
  static String preference(String name) => '$host:$name';
}
