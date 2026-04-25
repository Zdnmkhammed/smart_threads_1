import 'package:smart_threads/domain/entities/post.dart';

abstract class PostRepository {
  Future<List<Post>> getFeed();
  Future<void> createPost(Post post);
  Future<void> likePost(String postId);
<<<<<<< HEAD
=======
  Future<List<Post>> getPostsByUser(String authorId);
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
}
