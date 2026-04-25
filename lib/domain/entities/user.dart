class User {
  final String id;
  final String username;
  final String avatarUrl;
<<<<<<< HEAD
=======
  final String bio;
  final int postCount;
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1

  User({
    required this.id,
    required this.username,
    required this.avatarUrl,
<<<<<<< HEAD
  });
=======
    this.bio = '',
    this.postCount = 0,
  });

  User copyWith({
    String? username,
    String? avatarUrl,
    String? bio,
    int? postCount,
  }) {
    return User(
      id: id,
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      postCount: postCount ?? this.postCount,
    );
  }
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
}
