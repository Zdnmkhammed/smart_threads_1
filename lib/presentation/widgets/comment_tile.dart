import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:smart_threads/domain/entities/comment.dart';

class CommentTile extends StatelessWidget {
  const CommentTile({super.key, required this.comment});

  final Comment comment;

  @override
  Widget build(BuildContext context) {
    return Padding(
<<<<<<< HEAD
      padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 10),
=======
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
<<<<<<< HEAD
            backgroundColor: Colors.grey,
            child: Text(
              comment.authorId!.isNotEmpty ? comment.authorId![0] : "К",
=======
            backgroundColor: Colors.grey.shade200,
            child: Text(
              comment.authorId!.isNotEmpty ? comment.authorId![0] : 'К',
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
<<<<<<< HEAD
=======
              crossAxisAlignment: CrossAxisAlignment.start,
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
              children: [
                Row(
                  children: [
                    Text(
<<<<<<< HEAD
                      comment.authorId ?? " NO DATA",
=======
                      comment.authorId ?? 'NO DATA',
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    Spacer(),
                    Text(_formatTime(comment.createdAt ?? '')),
                  ],
                ),
                SizedBox(height: 2),
                Text(comment.content ?? '', style: TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(String isoDate) {
    try {
      final date = DateTime.parse(isoDate);
      final diff = DateTime.now().difference(date);

<<<<<<< HEAD
      if (diff.inMinutes < 1) return "только что";
      if (diff.inHours < 1) return '${diff.inMinutes} м.';
      if (diff.inDays < 1) return '${diff.inHours} ч.';
      return '${diff.inDays}д.';
    } catch (_) {
      return "";
=======
      if (diff.inMinutes < 1) return 'только что';
      if (diff.inHours < 1) return '${diff.inMinutes} м.';
      if (diff.inDays < 1) return '${diff.inHours} ч.';
      return '${diff.inDays} д.';
    } catch (_) {
      return '';
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
    }
  }
}
