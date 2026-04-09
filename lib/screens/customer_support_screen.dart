import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/foodgo_colors.dart';

/// Chat de soporte alineado al frame Figma (burbujas, avatares, input).
class CustomerSupportScreen extends StatefulWidget {
  const CustomerSupportScreen({super.key});

  @override
  State<CustomerSupportScreen> createState() => _CustomerSupportScreenState();
}

class _CustomerSupportScreenState extends State<CustomerSupportScreen> {
  final _textController = TextEditingController();

  static const _userAvatarUrl =
      'https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg?auto=compress&cs=tinysrgb&w=200';

  /// Orden del diseño: soporte / usuario / marca de tiempo.
  static final _items = <_ChatPiece>[
    const _MsgPiece(isSupport: true, text: 'Hi, how can I help you?'),
    const _MsgPiece(
      isSupport: false,
      text:
          'Hello, I ordered two fried chicken burgers. can I know how much time it will get to arrive?',
    ),
    const _MsgPiece(isSupport: true, text: 'Ok, please let me check!'),
    const _MsgPiece(isSupport: false, text: 'Sure...'),
    const _TimePiece(label: '26 minutes ago'),
    const _MsgPiece(
      isSupport: true,
      text: "It'll get 25 minutes to arrive to your address",
    ),
    const _MsgPiece(
      isSupport: false,
      text: 'Ok, thanks you for your support',
    ),
  ];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: FoodgoColors.surface,
      appBar: AppBar(
        backgroundColor: FoodgoColors.surface,
        foregroundColor: FoodgoColors.textDark,
        elevation: 0,
        title: const SizedBox.shrink(),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Menú próximamente')),
              );
            },
            icon: _TwoLineMenuIcon(color: FoodgoColors.textDark),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
              itemCount: _items.length,
              itemBuilder: (context, i) {
                final piece = _items[i];
                return switch (piece) {
                  _MsgPiece(:final isSupport, :final text) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: isSupport
                          ? _SupportRow(text: text)
                          : _UserRow(text: text, avatarUrl: _userAvatarUrl),
                    ),
                  _TimePiece(:final label) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Center(
                        child: Text(
                          label,
                          style: GoogleFonts.roboto(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: FoodgoColors.textMuted.withValues(alpha: 0.9),
                          ),
                        ),
                      ),
                    ),
                };
              },
            ),
          ),
          Material(
            color: FoodgoColors.surface,
            elevation: 8,
            shadowColor: Colors.black12,
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _textController,
                        minLines: 1,
                        maxLines: 4,
                        style: GoogleFonts.roboto(
                          fontSize: 15,
                          color: FoodgoColors.textDark,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Type here...',
                          hintStyle: GoogleFonts.roboto(
                            color: FoodgoColors.textMuted.withValues(alpha: 0.8),
                          ),
                          filled: true,
                          fillColor: FoodgoColors.surface,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide(
                              color: FoodgoColors.textMuted.withValues(alpha: 0.2),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide(
                              color: FoodgoColors.textMuted.withValues(alpha: 0.2),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide(
                              color: FoodgoColors.primary.withValues(alpha: 0.5),
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Material(
                      color: FoodgoColors.primary,
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        onTap: () {
                          _textController.clear();
                          FocusScope.of(context).unfocus();
                        },
                        borderRadius: BorderRadius.circular(14),
                        child: const SizedBox(
                          width: 52,
                          height: 52,
                          child: Icon(
                            Icons.send_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Icono de dos líneas (menú) como en el diseño.
class _TwoLineMenuIcon extends StatelessWidget {
  const _TwoLineMenuIcon({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 28,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 22,
            height: 2.5,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(1),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: 22,
            height: 2.5,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        ],
      ),
    );
  }
}

sealed class _ChatPiece {
  const _ChatPiece();
}

class _MsgPiece extends _ChatPiece {
  const _MsgPiece({required this.isSupport, required this.text});

  final bool isSupport;
  final String text;
}

class _TimePiece extends _ChatPiece {
  const _TimePiece({required this.label});

  final String label;
}

class _SupportRow extends StatelessWidget {
  const _SupportRow({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final maxW = MediaQuery.sizeOf(context).width * 0.72;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: FoodgoColors.orderBrown,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.person_rounded, color: Colors.white, size: 22),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxW),
            child: _BubbleShadow(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: FoodgoColors.chipBg,
                  borderRadius: BorderRadius.circular(18).copyWith(
                    bottomLeft: const Radius.circular(4),
                  ),
                ),
                child: Text(
                  text,
                  style: GoogleFonts.roboto(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: FoodgoColors.textDark,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _UserRow extends StatelessWidget {
  const _UserRow({required this.text, required this.avatarUrl});

  final String text;
  final String avatarUrl;

  @override
  Widget build(BuildContext context) {
    final maxW = MediaQuery.sizeOf(context).width * 0.72;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxW),
            child: _BubbleShadow(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: FoodgoColors.primary,
                  borderRadius: BorderRadius.circular(18).copyWith(
                    bottomRight: const Radius.circular(4),
                  ),
                ),
                child: Text(
                  text,
                  style: GoogleFonts.roboto(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.all(2),
          decoration: const BoxDecoration(
            color: FoodgoColors.primary,
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            radius: 19,
            backgroundColor: FoodgoColors.chipBg,
            backgroundImage: NetworkImage(avatarUrl),
            onBackgroundImageError: (Object error, StackTrace? stackTrace) {},
            child: const Icon(Icons.person_rounded, color: FoodgoColors.textMuted),
          ),
        ),
      ],
    );
  }
}

class _BubbleShadow extends StatelessWidget {
  const _BubbleShadow({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }
}
