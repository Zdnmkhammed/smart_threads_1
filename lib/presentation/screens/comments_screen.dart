import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:flutter/widgets.dart';
=======
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_threads/data/datasourses/local_comment_data_source.dart';
import 'package:smart_threads/data/respositories/comment_repository_impl.dart';
import 'package:smart_threads/domain/entities/post.dart';
<<<<<<< HEAD
=======
import 'package:smart_threads/domain/repositories/comment_repository.dart';
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
import 'package:smart_threads/presentation/bloc/comments/comments_cubit.dart';
import 'package:smart_threads/presentation/bloc/comments/comments_state.dart';
import 'package:smart_threads/presentation/widgets/comment_input.dart';
import 'package:smart_threads/presentation/widgets/comment_tile.dart';

class CommentsScreen extends StatelessWidget {
  const CommentsScreen({super.key, required this.post});

  final Post post;

  static Future<void> show(BuildContext context, Post post) {
    return showModalBottomSheet(
      context: context,
      builder: (context) {
        return BlocProvider(
          create: (context) => CommentsCubit(
            CommentRepositoryImpl(LocalCommentDataSource()),
            post.id,
          ),
          child: CommentsScreen(post: post),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        color: Theme.of(context).scaffoldBackgroundColor,
      ),
      child: Column(
        children: [
          Padding(
<<<<<<< HEAD
            padding: EdgeInsetsGeometry.symmetric(vertical: 10),
=======
            padding: EdgeInsets.symmetric(vertical: 10),
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
<<<<<<< HEAD
                color: Colors.red,
=======
                color: Colors.grey.shade300,
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Padding(
<<<<<<< HEAD
            padding: EdgeInsetsGeometry.fromLTRB(16, 0, 8, 8),
            child: Row(
              children: [
                Text(
                  "Комментарий",
=======
            padding: EdgeInsets.fromLTRB(16, 0, 8, 8),
            child: Row(
              children: [
                Text(
                  'Коментарий',
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close),
                ),
              ],
            ),
          ),
<<<<<<< HEAD
          Divider(height: 1, color: Colors.grey),
          Padding(
            padding: EdgeInsetsGeometry.all(16),
=======
          Divider(height: 1, color: Colors.grey.shade200),
          Padding(
            padding: EdgeInsets.all(16),
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
<<<<<<< HEAD
                  backgroundColor: Colors.black,
=======
                  backgroundColor: Colors.grey.shade200,
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
                  child: Text(post.id.isNotEmpty ? post.authorId[0] : 'Я'),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.authorId,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
<<<<<<< HEAD
=======
                      const SizedBox(height: 2),
                      Text(post.content, style: TextStyle(fontSize: 14)),
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
                    ],
                  ),
                ),
              ],
            ),
          ),
<<<<<<< HEAD
          Divider(height: 1, color: Colors.grey),
=======
          Divider(height: 1, color: Colors.grey.shade200),
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
          Expanded(
            child: BlocBuilder<CommentsCubit, CommentsState>(
              builder: (context, state) {
                if (state.status == CommentsStatus.loading) {
                  return Center(child: CircularProgressIndicator());
                }

                if (state.comment.isEmpty) {
                  return Center(
                    child: Column(
<<<<<<< HEAD
=======
                      mainAxisAlignment: MainAxisAlignment.center,
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
                      children: [
                        Icon(
                          Icons.mode_comment_outlined,
                          size: 48,
<<<<<<< HEAD
                          color: Colors.white,
=======
                          color: Colors.grey.shade300,
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Пока нет ответов',
<<<<<<< HEAD
                          style: TextStyle(color: Colors.grey),
=======
                          style: TextStyle(color: Colors.grey.shade500),
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
                        ),
                      ],
                    ),
                  );
                }
<<<<<<< HEAD
                return ListView.separated(
                  padding: EdgeInsets.symmetric(vertical: 9),
                  itemCount: state.comment.length,
                  separatorBuilder: (_, _) =>
                      Divider(height: 1, color: Colors.grey),
=======

                return ListView.separated(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  itemCount: state.comment.length,
                  separatorBuilder: (_, _) =>
                      Divider(height: 1, color: Colors.grey.shade100),
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
                  itemBuilder: (context, index) {
                    return CommentTile(comment: state.comment[index]);
                  },
                );
              },
            ),
          ),
<<<<<<< HEAD

          Divider(height: 1, color: Colors.grey),
=======
          Divider(height: 1, color: Colors.grey.shade200),
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
          CommentInput(),
        ],
      ),
    );
  }
}
