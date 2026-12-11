import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';

import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: NestedScrollView(
          headerSliverBuilder: (context, scrolled) => [
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 200,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          image: const DecorationImage(
                            image: AssetImage(
                              'assets/images/genshinimpactcover.jpg',
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: -50,
                        left: ScreenUtil().setWidth(20),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            const CircleAvatar(
                              radius: 50,
                              backgroundImage: AssetImage(
                                'assets/images/profile_traveler.jpg',
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: CircleAvatar(
                                radius: 15,
                                backgroundColor: Colors.grey[300],
                                child: const Icon(
                                  Icons.camera_alt,
                                  size: 16,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: ScreenUtil().setHeight(55)),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtil().setWidth(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'Marcus Antonius B. Mascarinas',
                          fontWeight: FontWeight.bold,
                          fontSize: ScreenUtil().setSp(20),
                          color: Colors.black,
                        ),
                        SizedBox(height: ScreenUtil().setHeight(5)),
                        Row(
                          children: [
                            CustomText(
                              text: '128',
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(10)),
                            CustomText(
                              text: 'followers',
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.grey,
                              fontWeight: FontWeight.w100,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(5)),
                            Icon(
                              Icons.circle,
                              size: ScreenUtil().setSp(5),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(5)),
                            CustomText(
                              text: '42',
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(10)),
                            CustomText(
                              text: 'following',
                              fontSize: ScreenUtil().setSp(15),
                              color: Colors.grey,
                              fontWeight: FontWeight.w100,
                            ),
                          ],
                        ),
                        SizedBox(height: ScreenUtil().setHeight(10)),
                        Row(
                          children: [
                            CustomButton(
                              buttonName: 'Follow',
                              onPressed: () {},
                            ),
                            SizedBox(width: ScreenUtil().setWidth(10)),
                            CustomButton(
                              buttonName: 'Message',
                              onPressed: () {},
                              buttonType: 'outlined',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: ScreenUtil().setHeight(10)),
                  TabBar(
                    indicatorColor: FB_DARK_PRIMARY,
                    tabs: [
                      Tab(
                        child: CustomText(
                          text: 'Posts',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                        ),
                      ),
                      Tab(
                        child: CustomText(
                          text: 'About',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                        ),
                      ),
                      Tab(
                        child: CustomText(
                          text: 'Photos',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
          body: TabBarView(children: [_posts(), _about(), _photos()]),
        ),
      ),
    );
  }

  Widget _posts() {
    return ListView(
      children: [
        PostCard(
          userName: 'Marcus Antonius B. Mascarinas',
          postContent: 'Hello Teyvat!',
          numOfLikes: 6,
          date: 'December 5',
          profileImageUrl: 'assets/images/profile_traveler.jpg',
        ),
        PostCard(
          userName: 'Marcus Antonius B. Mascarinas',
          postContent: 'Me and my emergency food supply.',
          numOfLikes: 35,
          date: 'December 5',
          imageUrl: 'assets/images/travelerandpaimon.jpg',
          profileImageUrl: 'assets/images/profile_traveler.jpg',
        ),
        PostCard(
          userName: 'Marcus Antonius B. Mascarinas',
          postContent: 'A favorite moment from Liyue.',
          numOfLikes: 42,
          date: 'December 5',
          imageUrl: 'assets/images/LIYUE PRETTY.jpg',
          profileImageUrl: 'assets/images/profile_traveler.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        ListTile(
          leading: Icon(Icons.code),
          title: Text('Mobile programming'),
          subtitle: Text('Learning Flutter by building this app.'),
        ),
        ListTile(
          leading: Icon(Icons.explore),
          title: Text('Interests'),
          subtitle: Text('Exploring Teyvat and collecting favorite moments.'),
        ),
      ],
    );
  }

  Widget _photos() {
    const photos = [
      'profile_traveler.jpg',
      'profile_paimon.jpg',
      'travelerandpaimon.jpg',
      'LIYUE PRETTY.jpg',
      'genshinimpactcover.jpg',
    ];
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: photos.length,
      itemBuilder: (context, index) =>
          Image.asset('assets/images/${photos[index]}', fit: BoxFit.cover),
    );
  }
}
