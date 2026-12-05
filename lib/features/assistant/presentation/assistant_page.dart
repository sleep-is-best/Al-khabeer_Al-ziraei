import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/repositories/chat_repository.dart';
import '../../../core/database/repositories/repository_providers.dart';
import '../../../core/widgets/botanical_background.dart';
import '../../../core/widgets/animated_pressable.dart';
import '../../../core/widgets/app_empty_state.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../history/providers/history_providers.dart';
import 'widgets/chat_bubble.dart';

final currentConversationIdProvider = StateProvider<String?>((ref) => null);

final chatMessagesProvider = FutureProvider.autoDispose<List<ChatMessage>>((ref) async {
  final repo = ref.watch(chatRepositoryProvider);
  final conversationId = ref.watch(currentConversationIdProvider);
  if (conversationId == null) return [];
  return repo.getMessages(conversationId);
});

class AssistantPage extends ConsumerStatefulWidget {
  const AssistantPage({super.key});

  @override
  ConsumerState<AssistantPage> createState() => _AssistantPageState();
}

class _AssistantPageState extends ConsumerState<AssistantPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isTyping = false;

  void _sendMessage() async {
    final l10n = AppLocalizations.of(context);
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    _controller.clear();
    final repo = ref.read(chatRepositoryProvider);
    var conversationId = ref.read(currentConversationIdProvider);

    if (conversationId == null) {
      conversationId = await repo.createConversation(null, text.substring(0, text.length > 20 ? 20 : text.length));
      ref.read(currentConversationIdProvider.notifier).state = conversationId;
      ref.invalidate(chatHistoryProvider);
    }

    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      conversationId: conversationId,
      role: 'user',
      content: text,
      timestamp: DateTime.now(),
    );

    await repo.addMessage(userMessage);
    ref.invalidate(chatMessagesProvider);
    _scrollToBottom();

    // Start typing animation
    setState(() => _isTyping = true);
    _scrollToBottom();

    // Simple bot response simulation
    Future.delayed(const Duration(seconds: 2), () async {
      if (!mounted) return;

      final botMessage = ChatMessage(
        id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
        conversationId: conversationId!,
        role: 'assistant',
        content: l10n.assistantBotGreeting(text),
        timestamp: DateTime.now(),
      );
      await repo.addMessage(botMessage);
      if (mounted) {
        setState(() => _isTyping = false);
        ref.invalidate(chatMessagesProvider);
        _scrollToBottom();
      }
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final messagesAsync = ref.watch(chatMessagesProvider);
    final conversationId = ref.watch(currentConversationIdProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          l10n.navAssistant, 
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold, 
            color: colorScheme.onSurface,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          if (conversationId != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: IconButton(
                icon: Icon(Icons.add_comment_rounded, color: colorScheme.primary),
                onPressed: () => ref.read(currentConversationIdProvider.notifier).state = null,
                tooltip: 'New Chat',
              ),
            ),
        ],
      ),
      body: BotanicalBackground(
        child: Column(
          children: [
            Expanded(
              child: messagesAsync.when(
                data: (messages) => messages.isEmpty
                    ? _buildEmptyState(l10n, theme)
                    : ListView.builder(
                        controller: _scrollController,
                        padding: EdgeInsets.fromLTRB(
                          16, 
                          MediaQuery.of(context).padding.top + 80, 
                          16, 
                          20
                        ),
                        physics: const BouncingScrollPhysics(),
                        itemCount: messages.length + (_isTyping ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == messages.length && _isTyping) {
                            return const _FadeInMessage(
                              index: 99,
                              child: _TypingIndicator(),
                            );
                          }
                          return _FadeInMessage(
                            index: index,
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: ChatBubble(message: messages[index]),
                            ),
                          );
                        },
                      ),
                loading: () => Center(child: CircularProgressIndicator(color: colorScheme.primary)),
                error: (err, stack) => Center(child: Text('Error: $err')),
              ),
            ),
            _buildInputArea(theme, l10n),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(AppLocalizations l10n, ThemeData theme) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 100),
        child: AppEmptyState(
          icon: Icons.chat_bubble_outline_rounded,
          title: l10n.assistantEmptyTitle,
          message: l10n.assistantEmptyBody,
          action: Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              _SuggestionChip(
                label: l10n.assistantSuggestion1, 
                onTap: () => _controller.text = l10n.assistantSuggestion1,
              ),
              _SuggestionChip(
                label: l10n.assistantSuggestion2, 
                onTap: () => _controller.text = l10n.assistantSuggestion2,
              ),
              _SuggestionChip(
                label: l10n.assistantSuggestion3, 
                onTap: () => _controller.text = l10n.assistantSuggestion3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputArea(ThemeData theme, AppLocalizations l10n) {
    final colorScheme = theme.colorScheme;
    return Container(
      padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.of(context).padding.bottom + 16),
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: theme.brightness == Brightness.dark ? 0.4 : 0.08),
            offset: const Offset(0, -10),
            blurRadius: 30,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: colorScheme.onSurface.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: colorScheme.outline.withValues(alpha: 0.1)),
                ),
                child: TextField(
                  controller: _controller,
                  style: theme.textTheme.bodyMedium,
                  decoration: InputDecoration(
                    hintText: l10n.assistantHint,
                    hintStyle: TextStyle(color: colorScheme.onSurface.withValues(alpha: 0.3)),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                  ),
                  onSubmitted: (_) => _sendMessage(),
                ),
              ),
            ),
            const SizedBox(width: 12),
            AnimatedPressable(
              onPressed: _sendMessage,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      colorScheme.primary,
                      colorScheme.primary.withValues(alpha: 0.8),
                    ],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.primary.withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(Icons.send_rounded, color: colorScheme.onPrimary, size: 24),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(3, (i) => _TypingDot(index: i)),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypingDot extends StatefulWidget {
  final int index;
  const _TypingDot({required this.index});

  @override
  State<_TypingDot> createState() => _TypingDotState();
}

class _TypingDotState extends State<_TypingDot> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) _controller.reverse();
        if (status == AnimationStatus.dismissed) _controller.forward();
      });
    
    Future.delayed(Duration(milliseconds: widget.index * 200), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          width: 6,
          height: 6,
          margin: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: colorScheme.primary.withValues(alpha: 0.3 + (_controller.value * 0.7)),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _SuggestionChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return AnimatedPressable(
      onPressed: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: theme.cardTheme.color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: colorScheme.primary.withValues(alpha: 0.15)),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 4, offset: const Offset(0, 2)),
          ],
        ),
        child: Text(
          label, 
          style: TextStyle(
            color: colorScheme.primary, 
            fontSize: 13, 
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _FadeInMessage extends StatelessWidget {
  final Widget child;
  final int index;
  const _FadeInMessage({required this.child, required this.index});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 400 + (index % 5) * 100),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 10 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: child,
    );
  }
}
