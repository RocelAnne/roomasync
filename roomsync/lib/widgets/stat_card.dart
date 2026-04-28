import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;

  //////////////////////////////////////////////////
  // ADDED OPTIONAL FIELDS
  //////////////////////////////////////////////////

  final IconData? icon;
  final String? subtitle;
  final Color? cardColor;
  final VoidCallback? onTap;

  const StatCard({
    super.key,
    required this.title,
    required this.value,

    this.icon,
    this.subtitle,
    this.cardColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,

        child: Container(
          margin: const EdgeInsets.all(8),

          padding: const EdgeInsets.all(16),

          decoration: BoxDecoration(
            color: cardColor ?? Colors.white,

            boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],

            borderRadius: BorderRadius.circular(12),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              //////////////////////////////////////////////////
              // ADDED ICON
              //////////////////////////////////////////////////
              if (icon != null) Icon(icon, size: 38),

              if (icon != null) SizedBox(height: 10),

              //////////////////////////////////////////////////
              // ORIGINAL CONTENT
              //////////////////////////////////////////////////
              Text(
                value,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(title),

              //////////////////////////////////////////////////
              // ADDED SUBTITLE
              //////////////////////////////////////////////////
              if (subtitle != null)
                Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(
                    subtitle!,
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),

              SizedBox(height: 10),

              //////////////////////////////////////////////////
              // ADDED STATUS BADGE
              //////////////////////////////////////////////////
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),

                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.15),

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  'Active',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
