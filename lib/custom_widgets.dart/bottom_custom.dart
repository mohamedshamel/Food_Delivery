import 'package:flutter/material.dart';
import 'package:food_delivery/custom_widgets.dart/text_widget.dart';

class BottomCustom extends StatefulWidget {
  final Color containercolor;
  final Color iconcolor;
  final String price;

  const BottomCustom({
    super.key,
    required this.containercolor,
    required this.iconcolor,
    required this.price,
  });

  @override
  State<BottomCustom> createState() => _BottomCustomState();
}

class _BottomCustomState extends State<BottomCustom> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 21,
        vertical: 30,
      ),
      child: Row(
        children: [
          Container(
            height: 62,
            width: 62,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: widget.containercolor,
            ),
            child: Icon(
              Icons.favorite_rounded,
              color: widget.iconcolor,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              height: 62,
              decoration: BoxDecoration(
                color: const Color(0xff292D32),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.shopping_bag,
                    color: Colors.white,
                  ),

                  const SizedBox(width: 10),

                  TextWidget(
                    title: "Add to Bag",
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontsize: 17,
                  ),

                  const Spacer(),

                  TextWidget(
                    title: widget.price,
                    color: const Color(0xff45B8E9),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}