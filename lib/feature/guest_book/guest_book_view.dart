import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:wedding_invitation/common/app_colors.dart';
import 'package:wedding_invitation/common/app_fonts.dart';
import 'package:wedding_invitation/common/app_scale.dart';
import 'package:wedding_invitation/common/stroke_text.dart';
import 'package:wedding_invitation/feature/guest_book/model/message_model.dart';
import 'package:wedding_invitation/feature/guest_book/repository/message_repository_impl.dart';
import 'package:wedding_invitation/common/session_util.dart';
import 'package:wedding_invitation/feature/guest_book/usecase/dispose_guest_book_usecase.dart';
import 'package:wedding_invitation/feature/guest_book/usecase/fetch_messages_usecase.dart';
import 'package:wedding_invitation/feature/guest_book/usecase/submit_message_usecase.dart';
import 'package:wedding_invitation/feature/guest_book/usecase/subscribe_messages_usecase.dart';
import 'package:wedding_invitation/feature/guest_book/widget/message_card.dart';

class GuestBookView extends StatefulWidget {
  const GuestBookView({super.key});

  @override
  State<GuestBookView> createState() => _GuestBookViewState();
}

class _GuestBookViewState extends State<GuestBookView> {
  final _repo = MessageRepositoryImpl();
  late final _fetch = FetchMessagesUseCase(_repo);
  late final _submit = SubmitMessageUseCase(_repo);
  late final _subscribe = SubscribeMessagesUseCase(_repo);
  late final _dispose = DisposeGuestBookUseCase(_repo);

  final _scrollController = ScrollController();
  final _textController = TextEditingController();
  List<MessageModel> _messages = [];
  Future<void> _submitChain = Future.value();
  StreamSubscription<MessageModel>? _subscription;

  String get _mySessionId => SessionUtil.getSessionId();

  @override
  void initState() {
    super.initState();
    unawaited(_loadMessages());
    _subscription = _subscribe().listen((msg) {
      if (mounted) {
        setState(() => _messages = [..._messages, msg]);
        _scrollToBottom();
      }
    });
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    _scrollController.dispose();
    _textController.dispose();
    _dispose();
    super.dispose();
  }

  Future<void> _loadMessages() async {
    final messages = await _fetch();
    if (mounted) {
      setState(() => _messages = [...messages, ..._messages]);
      _scrollToBottom();
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  void _sendMessage() {
    final content = _textController.text.trim();
    if (content.isEmpty) return;

    _textController.clear();

    _submitChain = _submitChain.then((_) async {
      if (!mounted) return;
      return _submit(content: content).catchError((_) {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final headerHeight = context.width * 266 / 1125;

    return Stack(
      children: [
        CustomScrollView(
          controller: _scrollController,
          physics: const ClampingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.only(top: headerHeight),
              sliver: SliverList.separated(
                itemBuilder: (context, index) {
                  final message = _messages.elementAt(index);
                  final isMine = message.isMine(_mySessionId);
                  return Align(
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1125),
                      child: Container(
                        padding: EdgeInsets.only(
                          left: isMine ? 0 : 40 * context.scale,
                          right: isMine ? 40 * context.scale : 0,
                          top: _messages.indexOf(message) == 0 ? 15 * context.scale : 0,
                          bottom: _messages.indexOf(message) == _messages.length - 1 ? 15 * context.scale : 0,
                        ),
                        alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
                        child: MessageCardWidget(message: message, isMine: isMine),
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => const AspectRatio(aspectRatio: 1125 / 30),
                itemCount: _messages.length,
              ),
            ),
            // 입력창 높이만큼 하단 여백
            const SliverToBoxAdapter(child: SizedBox(height: 107)),
          ],
        ),
        // 고정 헤더 (항상 최상단)
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1125),
              child: SizedBox(
                height: headerHeight,
                child: Container(
                  alignment: const Alignment(0, 0.2),
                  decoration: const BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Color(0x6616567b),
                        offset: Offset(-6.123233998228043e-16, 10),
                        blurRadius: 51,
                        spreadRadius: 0,
                      ),
                    ],
                    color: Color(0xffebe5d6),
                  ),
                  child: StrokeText(
                    '· 축하의 한 마디 ·',
                    style: AppFonts.zen.regular(
                      fontSize: 50 * context.scale,
                      color: AppColors.primary,
                    ),
                    strokeColor: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
        ),
        // 고정 입력창 (항상 최하단)
        Positioned.fill(
          top: null,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1125),
              child: _InputBar(
                controller: _textController,
                onSend: _sendMessage,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({
    required this.onSend,
    required this.controller,
  });

  final VoidCallback onSend;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 40 * context.scale,
        vertical: 20,
      ),
      color: AppColors.boxWhite,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 24 * context.scale,
          vertical: 12 * context.scale,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(44 * context.scale),
        ),
        child: Row(
          children: [
            SizedBox(width: 40 * context.scale),
            Expanded(
              child: TextField(
                onSubmitted: (_) => onSend(),
                controller: controller,
                maxLines: 1,
                decoration: const InputDecoration(border: InputBorder.none),
                style: TextStyle(
                  fontSize: 35 * context.scale,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF363636),
                ),
              ),
            ),
            IconButton(
              onPressed: onSend,
              icon: const Icon(
                Icons.send,
                color: Color(0xFFc9c6c1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
