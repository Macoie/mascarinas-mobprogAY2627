import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../screens/detail_screen.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final Widget? icon;
  final String? profileImageUrl;
  final String? imageUrl;
  final String date;
  final int numOfLikes;
  final bool atProfile;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon,
    this.profileImageUrl,
    this.imageUrl,
    this.date = '',
    this.numOfLikes = 0,
    this.atProfile = false,
  });

  @override
  Widget build(BuildContext context) {
    // Lab 3 About entries can supply their picture through imageUrl.
    final avatar = (profileImageUrl ?? (atProfile ? imageUrl : null) ?? '')
        .trim();
    final fallback = icon ?? const Icon(Icons.person);
    final avatarSize = ScreenUtil().setSp(45);

    return InkWell(
      onTap: atProfile
          ? null
          : () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => DetailScreen(
                    userName: name,
                    postContent: description,
                    date: date,
                    numOfLikes: numOfLikes,
                    imageUrl: imageUrl ?? '',
                    profileImageUrl: profileImageUrl ?? '',
                  ),
                ),
              );
            },
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            if (avatar.isEmpty)
              SizedBox.square(
                dimension: avatarSize,
                child: Center(child: fallback),
              )
            else
              ClipOval(
                child: avatar.startsWith('assets/')
                    ? Image.asset(
                        avatar,
                        width: avatarSize,
                        height: avatarSize,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => fallback,
                      )
                    : Image.network(
                        avatar,
                        width: avatarSize,
                        height: avatarSize,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => fallback,
                      ),
              ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: atProfile ? post : 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date.isNotEmpty) ...[
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey.shade400,
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
