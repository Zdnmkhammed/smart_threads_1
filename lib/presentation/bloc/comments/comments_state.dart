import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:smart_threads/domain/entities/comment.dart';

part 'comments_state.freezed.dart';

enum CommentsStatus { initial, loading, success, failure }

@freezed
abstract class CommentsState with _$CommentsState {
  const factory CommentsState({
<<<<<<< HEAD
    @Default(CommentsStatus.initial) CommentsStatus status,
    @Default([]) List<Comment> comment,
    @Default('') String inputText,
=======
   @Default(CommentsStatus.initial) CommentsStatus status,
   @Default([])  List<Comment> comment,
   @Default('') String inputText, 
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
    String? errorMessage,
  }) = _CommentsState;

  const CommentsState._();

  bool get canSubmit => inputText.trim().isNotEmpty;
}
