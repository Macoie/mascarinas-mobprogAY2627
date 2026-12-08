import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  final String? imageUrl;
  final Widget? icon;
  final String name;
  final String post;
  final String description;

  @override
  Widget build(BuildContext context) {
    final size = ScreenUtil().setSp(50);
    final fallback = icon ?? Icon(Icons.person, size: size);
    final path = imageUrl?.trim() ?? '';
    Widget leading = fallback;
    if (path.isNotEmpty) {
      final scheme = Uri.tryParse(path)?.scheme;
      final ImageProvider provider = scheme == 'http' || scheme == 'https'
          ? NetworkImage(path)
          : AssetImage(path);
      leading = Image(
        image: provider,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, error, stack) => fallback,
      );
    }
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          leading,
          SizedBox(width: ScreenUtil().setWidth(10)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: name,
                fontSize: ScreenUtil().setSp(20),
                color: Colors.black,
                fontWeight: FontWeight.w800,
              ),
              CustomText(
                text: 'Posted: $post',
                fontSize: ScreenUtil().setSp(13),
                color: Colors.black,
              ),
              CustomText(
                text: description,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
                fontStyle: FontStyle.italic,
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}

typedef Notification = CustomInformation;
