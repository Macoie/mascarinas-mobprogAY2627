import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';

class DetailScreen extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  // InTeyvat uses both local assets and online images.
  ImageProvider<Object> _imageProvider(String path) {
    if (path.startsWith('assets/')) {
      return AssetImage(path);
    }
    return NetworkImage(path);
  }

  @override
  Widget build(BuildContext context) {
    final photo = imageUrl.trim();
    final avatar = profileImageUrl.trim();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: CustomText(
          text: userName,
          fontSize: ScreenUtil().setSp(20),
          color: Colors.black,
        ),
      ),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Show a large photo only when the post includes one.
              if (photo.isNotEmpty)
                Image(
                  image: _imageProvider(photo),
                  width: double.infinity,
                  fit: BoxFit.fitWidth,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.broken_image_outlined),
                ),

              SizedBox(height: ScreenUtil().setHeight(20)),

              // Author, profile picture, and date
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  children: [
                    if (avatar.isEmpty)
                      const Icon(Icons.person)
                    else
                      CircleAvatar(
                        radius: ScreenUtil().setSp(25),
                        foregroundImage: _imageProvider(avatar),
                        child: const Icon(Icons.person),
                      ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: userName,
                            fontSize: ScreenUtil().setSp(20),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            children: [
                              CustomText(
                                text: date,
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.grey,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(3)),
                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: ScreenUtil().setSp(18),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_horiz),
                  ],
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(15)),

              // Post caption
              Container(
                alignment: Alignment.centerLeft,
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: CustomText(
                  text: postContent,
                  fontSize: ScreenUtil().setSp(18),
                  color: Colors.black,
                ),
              ),

              SizedBox(height: ScreenUtil().setHeight(30)),
              const Divider(),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Enhancement 3: Pass the post's starting like count.
                    _DetailLikeButton(initialLikes: numOfLikes),

                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Enhancement 3: Tap once to like and tap again to remove that like.
class _DetailLikeButton extends StatefulWidget {
  final int initialLikes;

  const _DetailLikeButton({required this.initialLikes});

  @override
  State<_DetailLikeButton> createState() => _DetailLikeButtonState();
}

class _DetailLikeButtonState extends State<_DetailLikeButton> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    final totalLikes = widget.initialLikes + (_isLiked ? 1 : 0);
    final buttonColor = _isLiked ? FB_PRIMARY : FB_DARK_PRIMARY;

    return TextButton.icon(
      onPressed: () {
        setState(() {
          _isLiked = !_isLiked;
        });
      },
      icon: Icon(
        _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
        color: buttonColor,
      ),
      label: CustomText(
        text: totalLikes == 0 ? 'Like' : '$totalLikes',
        fontSize: ScreenUtil().setSp(12),
        color: buttonColor,
      ),
    );
  }
}
