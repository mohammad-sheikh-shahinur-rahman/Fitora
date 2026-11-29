import 'dart:async';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../services/ai_coach_service.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class AiCoachScreen extends StatefulWidget {
  const AiCoachScreen({super.key});

  @override
  State<AiCoachScreen> createState() => _AiCoachScreenState();
}

class _AiCoachScreenState extends State<AiCoachScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  StreamSubscription<String>? _tokenSub;
  StreamSubscription<double>? _downloadSub;

  @override
  void initState() {
    super.initState();
    _initAi();
  }

  Future<void> _initAi() async {
    await AiCoachService.instance.initialize();
    _tokenSub = AiCoachService.instance.tokenStream.listen((_) {
      if (mounted) {
        setState(() {});
        _scrollToBottom();
      }
    });
    _downloadSub = AiCoachService.instance.downloadStream.listen((_) {
      if (mounted) {
        setState(() {});
      }
    });
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _tokenSub?.cancel();
    _downloadSub?.cancel();
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSend([String? text]) {
    final query = text ?? _textController.text;
    if (query.trim().isEmpty) return;
    _textController.clear();
    AiCoachService.instance.sendMessage(query);
    setState(() {});
    _scrollToBottom();
  }

  void _showModelManagerSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const _ModelManagerSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final isBangla = appLanguage == 'bn';
    final messages = AiCoachService.instance.messages;
    final isGenerating = AiCoachService.instance.isGenerating;
    final isDownloading = AiCoachService.instance.isDownloading;

    return Scaffold(
      backgroundColor: gc.bg,
      body: SafeArea(
        child: Column(
          children: [
            // Top Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(PhosphorIconsRegular.caretLeft, color: gc.text),
                    onPressed: () => fit.backFromAi(),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: gc.accentSoft,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(PhosphorIconsFill.sparkle, size: 20, color: gc.accent),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isBangla ? 'ফিটোরা এআই কোচ' : 'Fitora AI Coach',
                          style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text),
                        ),
                        Row(
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: isGenerating ? gc.warn : gc.sage,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              isGenerating
                                  ? (isBangla ? 'চিন্তা করছে...' : 'Generating...')
                                  : (isBangla ? 'অফলাইন এআই প্রস্তুত' : 'Offline AI Ready'),
                              style: AppTheme.s(11, weight: FontWeight.w600, color: gc.textSecondary),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(PhosphorIconsRegular.downloadSimple, size: 22, color: gc.accent),
                    tooltip: isBangla ? 'মডেল ম্যানেজার' : 'Model Manager',
                    onPressed: _showModelManagerSheet,
                  ),
                  IconButton(
                    icon: Icon(PhosphorIconsRegular.trash, size: 20, color: gc.textSecondary),
                    onPressed: () {
                      AiCoachService.instance.clearHistory();
                      setState(() {});
                    },
                  ),
                ],
              ),
            ),
            const Divider(height: 1, thickness: 1),

            // Download Banner Progress (if downloading)
            if (isDownloading) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                color: gc.accentSoft,
                child: Row(
                  children: [
                    Icon(PhosphorIconsRegular.arrowDown, size: 18, color: gc.accent),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isBangla
                                ? 'এআই মডেল ডাউনলোড হচ্ছে (${(AiCoachService.instance.downloadProgress * 100).toInt()}%)'
                                : 'Downloading AI Model (${(AiCoachService.instance.downloadProgress * 100).toInt()}%)',
                            style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.text),
                          ),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: AiCoachService.instance.downloadProgress,
                            backgroundColor: gc.bgRaised2,
                            color: gc.accent,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(PhosphorIconsRegular.x, size: 18, color: gc.textSecondary),
                      onPressed: () {
                        AiCoachService.instance.cancelDownload();
                        setState(() {});
                      },
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, thickness: 1),
            ],

            // Main Chat List or Empty Placeholder
            Expanded(
              child: messages.isEmpty
                  ? _buildEmptyState(gc, isBangla)
                  : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final msg = messages[index];
                        return _buildBubble(gc, msg);
                      },
                    ),
            ),

            // Input Area
            Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              decoration: BoxDecoration(
                color: gc.bgRaised,
                border: Border(top: BorderSide(color: gc.border)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _textController,
                      textInputAction: TextInputAction.send,
                      onSubmitted: _handleSend,
                      style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text),
                      decoration: InputDecoration(
                        hintText: isBangla ? 'ব্যায়াম বা ফিটনেস নিয়ে প্রশ্ন করুন...' : 'Ask about workouts, form, or tips...',
                        hintStyle: AppTheme.s(13, color: gc.textTertiary),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (isGenerating)
                    IconButton(
                      icon: Icon(PhosphorIconsFill.stopCircle, color: gc.danger, size: 28),
                      onPressed: () {
                        AiCoachService.instance.cancel();
                        setState(() {});
                      },
                    )
                  else
                    IconButton(
                      icon: Icon(PhosphorIconsFill.paperPlaneRight, color: gc.accent, size: 26),
                      onPressed: () => _handleSend(),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(GymColors gc, bool isBangla) {
    final suggestions = isBangla
        ? [
            'আমার ট্রেনিং প্রগ্রেস অ্যানালাইসিস করো',
            'স্কোয়াটের বদলে সেরা বিকল্প এক্সারসাইজ কী?',
            'বাইসেপ দ্রুত বাড়ানোর সঠিক ফর্ম বলো',
            'ওয়ার্কআউট শেষে রিকভারির সেরা টিপস দাও',
          ]
        : [
            'Analyze my recent workout progress',
            'What are the best alternatives to squats?',
            'How to improve bicep curl technique?',
            'Give me optimal recovery advice',
          ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 20),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: gc.accentSoft,
              shape: BoxShape.circle,
            ),
            child: Icon(PhosphorIconsFill.brain, size: 32, color: gc.accent),
          ),
          const SizedBox(height: 14),
          Text(
            isBangla ? 'আপনার অফলাইন এআই ফিটনেস কোচ' : 'Your Offline AI Fitness Coach',
            textAlign: TextAlign.center,
            style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text),
          ),
          const SizedBox(height: 6),
          Text(
            isBangla
                ? '১০০% অফলাইনে প্রশ্ন করুন। আপনার ওয়ার্কআউট ডাটা ডিভাইসের ভেতরেই সুরক্ষিত।'
                : '100% offline intelligence. Your workout data stays private on your device.',
            textAlign: TextAlign.center,
            style: AppTheme.s(12.5, color: gc.textSecondary),
          ),
          const SizedBox(height: 18),
          // Model Downloader Button Box
          GestureDetector(
            onTap: _showModelManagerSheet,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: gc.bgRaised,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: gc.border),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(PhosphorIconsRegular.downloadSimple, size: 18, color: gc.accent),
                  const SizedBox(width: 8),
                  Text(
                    isBangla ? 'মডেল ম্যানেজার / ডাউনলোড' : 'AI Model Manager & Download',
                    style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.accent),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: suggestions.map((chipText) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ActionChip(
                  label: Text(
                    chipText,
                    style: AppTheme.f(13, weight: FontWeight.w600, color: gc.text),
                  ),
                  avatar: Icon(PhosphorIconsRegular.sparkle, size: 16, color: gc.accent),
                  backgroundColor: gc.bgRaised,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: gc.border),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  onPressed: () => _handleSend(chipText),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildBubble(GymColors gc, ChatMessage msg) {
    return Align(
      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.82),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: msg.isUser ? gc.accent : gc.bgRaised,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(msg.isUser ? 18 : 4),
            bottomRight: Radius.circular(msg.isUser ? 4 : 18),
          ),
          border: msg.isUser ? null : Border.all(color: gc.border),
        ),
        child: Text(
          msg.text.isEmpty && !msg.isUser ? '...' : msg.text,
          style: AppTheme.f(
            14,
            weight: FontWeight.w600,
            color: msg.isUser ? gc.onEmber : gc.text,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}

class _ModelManagerSheet extends StatefulWidget {
  const _ModelManagerSheet();

  @override
  State<_ModelManagerSheet> createState() => _ModelManagerSheetState();
}

class _ModelManagerSheetState extends State<_ModelManagerSheet> {
  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final isBangla = appLanguage == 'bn';
    final recommended = AiCoachService.instance.recommendedModel;
    final selected = AiCoachService.instance.selectedModel;
    final isDownloading = AiCoachService.instance.isDownloading;

    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      decoration: BoxDecoration(
        color: gc.bg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: gc.border,
                borderRadius: BorderRadius.circular(100),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(PhosphorIconsRegular.brain, size: 22, color: gc.accent),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  isBangla ? 'অফলাইন এআই মডেল ম্যানেজার' : 'Offline AI Model Manager',
                  style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // RAM Info
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: gc.bgRaised,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Icon(PhosphorIconsRegular.cpu, size: 20, color: gc.textSecondary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    isBangla
                        ? 'ডিভাইস র‍্যাম: ${AiCoachService.instance.totalRamGb.toStringAsFixed(1)} GB (পছন্দনীয়: $recommended)'
                        : 'Device RAM: ${AiCoachService.instance.totalRamGb.toStringAsFixed(1)} GB (Recommended: $recommended)',
                    style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Option 1: Qwen3.5-0.8B
          _buildModelCard(
            gc,
            title: 'Qwen3.5-0.8B (Lightweight · ~563 MB)',
            subtitle: isBangla
                ? 'কম র‍্যামের জন্য উপযোগী। দ্রুত রেসপন্স ও ফিটনেস গাইডেন্স।'
                : 'Optimized for low-RAM devices. Fast, efficient responses.',
            modelKey: 'Qwen3.5-0.8B',
            selected: selected == 'Qwen3.5-0.8B',
            isBangla: isBangla,
          ),
          const SizedBox(height: 10),

          // Option 2: Qwen3.5-2B
          _buildModelCard(
            gc,
            title: 'Qwen3.5-2B (Advanced · ~1.1 GB)',
            subtitle: isBangla
                ? 'উচ্চ র‍্যামের ডিভাইসের জন্য উপযোগী। গভীরতম বিশ্লেষণ ও পরিকল্পনা।'
                : 'For 6GB+ RAM devices. Deeper fitness reasoning & planning.',
            modelKey: 'Qwen3.5-2B',
            selected: selected == 'Qwen3.5-2B',
            isBangla: isBangla,
          ),
          const SizedBox(height: 20),

          // Download Action Button
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: gc.accent,
              foregroundColor: gc.onEmber,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            onPressed: isDownloading
                ? null
                : () async {
                    Navigator.pop(context);
                    AiCoachService.instance.downloadModel(selected);
                  },
            child: Text(
              isDownloading
                  ? (isBangla ? 'ডাউনলোড হচ্ছে...' : 'Downloading...')
                  : (isBangla ? '$selected মডেল ডাউনলোড শুরু করুন' : 'Start Download $selected'),
              style: AppTheme.f(14.5, weight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModelCard(
    GymColors gc, {
    required String title,
    required String subtitle,
    required String modelKey,
    required bool selected,
    required bool isBangla,
  }) {
    return GestureDetector(
      onTap: () {
        AiCoachService.instance.setModel(modelKey);
        setState(() {});
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: selected ? gc.accentSoft : gc.bgRaised,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: selected ? gc.accent : gc.border),
        ),
        child: Row(
          children: [
            Icon(
              selected ? PhosphorIconsFill.checkCircle : PhosphorIconsRegular.circle,
              color: selected ? gc.accent : gc.textTertiary,
              size: 22,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTheme.s(11.5, color: gc.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
