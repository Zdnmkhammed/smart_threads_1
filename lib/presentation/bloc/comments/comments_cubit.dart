import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_threads/domain/entities/comment.dart';
import 'package:smart_threads/domain/repositories/comment_repository.dart';
import 'package:smart_threads/presentation/bloc/comments/comments_state.dart';

class CommentsCubit extends Cubit<CommentsState> {
  final CommentRepository _repository;
  final String _postId;

<<<<<<< HEAD
  CommentsCubit(this._repository, this._postId) : super(const CommentsState());
=======
  CommentsCubit(this._repository, this._postId) : super(const CommentsState()) {
    loadComments();
  }
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1

  // load comments
  Future<void> loadComments() async {
    emit(state.copyWith(status: CommentsStatus.loading, errorMessage: null));

    try {
      final comments = await _repository.getComments(_postId);
<<<<<<< HEAD
      emit(state.copyWith(status: CommentsStatus.success, comment: comments));
=======
      emit(state.copyWith(comment: comments, status: CommentsStatus.success));
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
    } catch (e) {
      emit(
        state.copyWith(
          status: CommentsStatus.failure,
          errorMessage: 'Не удалось загрузить комментарии',
        ),
      );
    }
  }

<<<<<<< HEAD
  // addComment
  Future<void> addComment() async {
    if (!state.canSubmit) return;

    final newComment = Comment(
=======
  // add comment
  Future<void> addComment() async {
    if (!state.canSubmit) return;

    final comment = Comment(
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      postId: _postId,
      authorId: 'me',
      content: state.inputText.trim(),
      createdAt: DateTime.now().toIso8601String(),
    );

    try {
<<<<<<< HEAD
      await _repository.addComment(newComment);
      emit(state.copyWith(inputText: ''));
      await loadComments();
=======
      await _repository.addComment(comment);

      emit(
        state.copyWith(
          inputText: '',
          status: CommentsStatus.success,
          comment: [...state.comment, comment],
        ),
      );
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
    } catch (e) {
      emit(
        state.copyWith(
          status: CommentsStatus.failure,
<<<<<<< HEAD
          errorMessage: 'Не удалось добавить комментарий',
        ),
      );
=======
          errorMessage: 'Ошибка при добавлении комментария',
        ),
      );
      await loadComments();
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
    }
  }

  // input changed
<<<<<<< HEAD
  void inputChanged(String value) {
    emit(state.copyWith(inputText: value));
  }
=======
  void inputChanged(String value) => emit(state.copyWith(inputText: value));
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
}
