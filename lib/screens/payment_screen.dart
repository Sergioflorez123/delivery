import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../routes/app_routes.dart';
import '../theme/foodgo_colors.dart';

/// Pantalla **Payment** alineada al frame Figma (resumen, métodos, barra inferior).
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int _paymentMethod = 0; // 0 = credit (Mastercard), 1 = debit (Visa)
  bool _saveCard = true;

  static const _total = 18.19;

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
            icon: const Icon(Icons.search_rounded, size: 26),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Búsqueda próximamente')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Order summary',
                    style: GoogleFonts.roboto(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: FoodgoColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _summaryRow('Order', r'$16.48'),
                  _summaryRow('Taxes', r'$0.3'),
                  _summaryRow('Delivery fees', r'$1.5'),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Divider(
                      height: 1,
                      color: FoodgoColors.textMuted.withValues(alpha: 0.35),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total:',
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: FoodgoColors.textDark,
                        ),
                      ),
                      Text(
                        r'$18.19',
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: FoodgoColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Estimated delivery time:',
                        style: GoogleFonts.roboto(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: FoodgoColors.textMuted,
                        ),
                      ),
                      Text(
                        '15 - 30mins',
                        style: GoogleFonts.roboto(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: FoodgoColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Payment methods',
                    style: GoogleFonts.roboto(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: FoodgoColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _PaymentMethodCard(
                    selected: _paymentMethod == 0,
                    dark: true,
                    logo: const _MastercardLogo(),
                    title: 'Credit card',
                    masked: '5105 **** **** 0505',
                    onTap: () => setState(() => _paymentMethod = 0),
                  ),
                  const SizedBox(height: 12),
                  _PaymentMethodCard(
                    selected: _paymentMethod == 1,
                    dark: false,
                    logo: const _VisaLogoMark(),
                    title: 'Debit card',
                    masked: '3566 **** **** 0505',
                    onTap: () => setState(() => _paymentMethod = 1),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 28,
                        height: 28,
                        child: Checkbox(
                          value: _saveCard,
                          activeColor: FoodgoColors.primary,
                          checkColor: Colors.white,
                          side: BorderSide(
                            color: _saveCard
                                ? FoodgoColors.primary
                                : FoodgoColors.textMuted,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          onChanged: (v) =>
                              setState(() => _saveCard = v ?? false),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            'Save card details for future payments',
                            style: GoogleFonts.roboto(
                              fontSize: 14,
                              color: FoodgoColors.textMuted,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          _PaymentBottomBar(
            total: _total,
            onPay: () {
              Navigator.pushNamed(context, AppRoutes.popupMessage);
            },
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.roboto(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: FoodgoColors.textMuted,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.roboto(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: FoodgoColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentMethodCard extends StatelessWidget {
  const _PaymentMethodCard({
    required this.selected,
    required this.dark,
    required this.logo,
    required this.title,
    required this.masked,
    required this.onTap,
  });

  final bool selected;
  final bool dark;
  final Widget logo;
  final String title;
  final String masked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = dark ? FoodgoColors.orderBrown : const Color(0xFFF3F4F6);
    final titleColor = dark ? Colors.white : FoodgoColors.textDark;
    final subColor =
        dark ? Colors.white.withValues(alpha: 0.65) : FoodgoColors.textMuted;

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              SizedBox(width: 44, height: 32, child: logo),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.roboto(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      masked,
                      style: GoogleFonts.roboto(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: subColor,
                      ),
                    ),
                  ],
                ),
              ),
              _PaymentRadio(selected: selected, lightOnDark: dark),
            ],
          ),
        ),
      ),
    );
  }
}

class _PaymentRadio extends StatelessWidget {
  const _PaymentRadio({
    required this.selected,
    required this.lightOnDark,
  });

  final bool selected;
  final bool lightOnDark;

  @override
  Widget build(BuildContext context) {
    final border = lightOnDark
        ? Colors.white.withValues(alpha: 0.85)
        : FoodgoColors.textMuted.withValues(alpha: 0.5);
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: border, width: 2),
        color: selected && lightOnDark
            ? Colors.white
            : selected && !lightOnDark
                ? FoodgoColors.textDark
                : Colors.transparent,
      ),
      child: selected
          ? Center(
              child: Container(
                width: lightOnDark ? 8 : 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: lightOnDark ? FoodgoColors.orderBrown : Colors.white,
                ),
              ),
            )
          : null,
    );
  }
}

class _MastercardLogo extends StatelessWidget {
  const _MastercardLogo();

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          left: 4,
          child: Container(
            width: 26,
            height: 26,
            decoration: const BoxDecoration(
              color: Color(0xFFEB001B),
              shape: BoxShape.circle,
            ),
          ),
        ),
        Positioned(
          right: 4,
          child: Container(
            width: 26,
            height: 26,
            decoration: const BoxDecoration(
              color: Color(0xFFF79E1B),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}

class _VisaLogoMark extends StatelessWidget {
  const _VisaLogoMark();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1F71),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          'VISA',
          style: GoogleFonts.roboto(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

class _PaymentBottomBar extends StatelessWidget {
  const _PaymentBottomBar({
    required this.total,
    required this.onPay,
  });

  final double total;
  final VoidCallback onPay;

  @override
  Widget build(BuildContext context) {
    final price = total.toStringAsFixed(2);

    return Material(
      elevation: 12,
      color: FoodgoColors.surface,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
          child: Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Total price',
                    style: GoogleFonts.roboto(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: FoodgoColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: r'$',
                          style: GoogleFonts.roboto(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: FoodgoColors.primary,
                          ),
                        ),
                        TextSpan(
                          text: price,
                          style: GoogleFonts.roboto(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: FoodgoColors.textDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: FoodgoColors.orderBrown,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 0,
                  ),
                  onPressed: onPay,
                  child: Text(
                    'Pay Now',
                    style: GoogleFonts.roboto(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
