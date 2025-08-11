import 'package:blog_app/features/user_status/presentation/widgets/bottom_sheet.dart';
import 'package:blog_app/core/common/widgets/image_picker.dart';
import 'package:blog_app/core/common/widgets/picker.dart';
import 'package:blog_app/features/user_status/presentation/pages/status_details.dart';
import 'package:flutter/material.dart';

class UserStatusAvatar extends StatefulWidget {
  final String? imageUrl; // user profile image (can be null)
  final String initials; // fallback text (e.g., "AB")
  final Color statusColor; // green, red, etc.
  final double radius;
  final Color borderColor;
  final double borderWidth;
  final bool lastIndex;

  const UserStatusAvatar({
    super.key,
    required this.initials,
    this.imageUrl,
    this.statusColor = Colors.blue,
    this.radius = 30.0,
    this.borderColor = Colors.blue,
    this.borderWidth = 2.0,
    this.lastIndex = false,
  });

  @override
  State<UserStatusAvatar> createState() => _UserStatusAvatarState();
}

class _UserStatusAvatarState extends State<UserStatusAvatar> {
  String imageUrl = '';

  Future<void> pickImage() async {
    imageUrl = await uploadImage();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.radius * 2,
      height: widget.radius * 2,
      padding: EdgeInsets.all(widget.borderWidth),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: widget.lastIndex
              ? Theme.of(context).colorScheme.primary
              : widget.borderColor,
          width: widget.borderWidth,
        ),
      ),
      child: CircleAvatar(
        radius: widget.radius - widget.borderWidth,
        backgroundImage:
            widget.imageUrl != null ? NetworkImage(widget.imageUrl!) : null,
        backgroundColor: Theme.of(context).colorScheme.onSecondary,
        child: widget.lastIndex
            ? const Icon(Icons.add)
            : widget.imageUrl == null
                ? Text(
                    widget.initials,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.white,
                    ),
                  )
                : null,
      ),
    );
  }
}
