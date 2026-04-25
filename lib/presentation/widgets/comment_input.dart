import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_threads/presentation/bloc/comments/comments_cubit.dart';
import 'package:smart_threads/presentation/bloc/comments/comments_state.dart';

class CommentInput extends StatefulWidget {
  const CommentInput({super.key});

  @override
  State<CommentInput> createState() => _CommentInputState();
}

class _CommentInputState extends State<CommentInput> {
<<<<<<< HEAD
  final TextEditingController _controller = TextEditingController();
=======
  final _controller = TextEditingController();
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return BlocConsumer<CommentsCubit, CommentsState>(
      listener: (context, state) {
        if (state.inputText.isEmpty && _controller.text.isNotEmpty) {
          _controller.clear();
        }
      },
      builder: (context, state) {
        final cubit = context.read<CommentsCubit>();

        return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 12,
              right: 8,
              top: 10,
              bottom: MediaQuery.of(context).viewInsets.bottom > 0 ? 8 : 12,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.black,
                  child: Text(
                    'Z',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: TextFormField(
                    controller: _controller,
                    onChanged: cubit.inputChanged,
                    textInputAction: TextInputAction.send,
                    onFieldSubmitted: (_) {
                      if (state.canSubmit) cubit.addComment();
                    },
                    decoration: InputDecoration(
                      hintText: 'Добавить комментарий...',
                      hintStyle: TextStyle(color: Colors.grey),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 8),
                    ),
                    style: TextStyle(fontSize: 15),
                    maxLines: null,
                  ),
                ),

                AnimatedOpacity(
                  opacity: state.canSubmit ? 1.0 : 0.3,
                  duration: const Duration(milliseconds: 200),
                  child: IconButton(
                    onPressed: state.canSubmit ? cubit.addComment : null,
                    icon: const Icon(Icons.send_rounded),
                    color: Colors.black,
                    splashRadius: 20,
                    tooltip: 'Отправить',
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
=======
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 8,
          top: 8,
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.black,
              child: Text(
                'me',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: BlocBuilder<CommentsCubit, CommentsState>(
                buildWhen: (previous, current) =>
                    previous.inputText != current.inputText,
                builder: (context, state) {
                  if (state.inputText.isEmpty && _controller.text.isNotEmpty) {
                    _controller.clear();
                  }

                  return TextFormField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Добавить коментарий',
                      hintStyle: TextStyle(color: Colors.grey.shade400),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: TextStyle(fontSize: 14),
                    onChanged: context.read<CommentsCubit>().inputChanged,
                    onFieldSubmitted: (_) => _submit(context),
                  );
                },
              ),
            ),
            BlocBuilder<CommentsCubit, CommentsState>(
              buildWhen: (previous, current) =>
                  previous.canSubmit != current.canSubmit,
              builder: (context, state) {
                return IconButton(
                  onPressed: state.canSubmit
                      ? () {
                          _submit(context);
                        }
                      : null,
                  icon: Icon(
                    Icons.send_rounded,
                    color: state.canSubmit
                        ? Colors.black
                        : Colors.grey.shade300,
                    size: 22,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _submit(BuildContext context) {
    context.read<CommentsCubit>().addComment();
    _controller.clear();
  }
>>>>>>> d0fcef741d226a1aa88dc7b597900ab7aee640c1
}
