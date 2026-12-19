import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pet_social_app_ui/constants/number_constant.dart';
import 'package:pet_social_app_ui/constants/string_const.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';
import 'package:pet_social_app_ui/core/app_data.dart';
import 'package:pet_social_app_ui/core/app_textstyles.dart';
import 'package:pet_social_app_ui/core/asset_res.dart';
import 'package:pet_social_app_ui/core/models/post_model.dart';
import 'package:pet_social_app_ui/core/models/story_model.dart';
import 'package:pet_social_app_ui/presentation/providers/social_feed_provider.dart';
import 'package:pet_social_app_ui/presentation/widgets/circle_icon_button.dart';
import 'package:pet_social_app_ui/presentation/widgets/dots_icon_button.dart';
import 'package:pet_social_app_ui/presentation/widgets/user_avatar.dart';
import 'package:provider/provider.dart';

class SocialFeedScreen extends StatelessWidget {
  const SocialFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SocialFeedProvider(),
      child: Scaffold(
        backgroundColor: AppColors.backgroundColor,
        body: SafeArea(
          bottom: false,
          child: Padding(
            padding: .fromLTRB(NumberConstant.horizontalPadding, 12, NumberConstant.horizontalPadding, 0),
            child: Column(
              spacing: NumberConstant.sectionGap,
              children: [
                _buildHeader(),
                _buildStories(),
                _buildComposer(),
                const Expanded(child: _FeedList(),),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      spacing: NumberConstant.itemGap,
      children: [
        //StringConst.socialFeed
        const Expanded(child: Text('', style: AppTextStyles.feedTitle,),),
        // const CircleIconButton(icon: AssetRes.icHeart,),
        // const CircleIconButton(icon: AssetRes.icMessageText,),
      ],
    );
  }

  Widget _buildStories() {
    return SingleChildScrollView(
      scrollDirection: .horizontal,
      child: Row(
        spacing: NumberConstant.itemGap,
        children: [for (final story in AppData.stories) _buildStoryItem(story: story,),],
      ),
    );
  }

  Widget _buildStoryItem({required StoryModel story,}) {
    return Column(
      spacing: NumberConstant.tinyGap,
      children: [
        Stack(
          clipBehavior: .none,
          children: [
            UserAvatar(image: story.avatar, size: NumberConstant.storyAvatarSize, borderColor: story.hasUnseenStory ? AppColors.primaryGreenColor : null, borderWidth: story.hasUnseenStory ? NumberConstant.storyBorder : 0,),
            if (story.isMine)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  // decoration: const BoxDecoration(color: AppColors.plusBadgeColor, shape: .circle,),
                  // padding: .all(NumberConstant.plusBadgePadding),

                  //icPlus
                ),
              ),
          ],
        ),
        //story.name
        Text('', style: AppTextStyles.storyLabel,),
      ],
    );
  }

  Widget _buildComposer() {
    return Row(
      spacing: NumberConstant.smallGap,
      children: [
        // UserAvatar(image: AssetRes.avatarMyStory, size: NumberConstant.composerAvatarSize, borderColor: AppColors.primaryGreenColor, borderWidth: 1.1,),
        Expanded(
          child: Container(
            // decoration: BoxDecoration(color: AppColors.cardFillColor, borderRadius: .circular(NumberConstant.pillRadius),),
            // padding: .symmetric(horizontal: 18, vertical: 12),
            child: Row(
              spacing: 12,
              children: [
                //StringConst.whatsGoingOn
                const Expanded(child: Text('', style: AppTextStyles.composerHint,),),
                //icImage
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _FeedList extends StatelessWidget {
  const _FeedList();

  @override
  Widget build(BuildContext context) {
    final posts = context.watch<SocialFeedProvider>().posts;
    return ListView.builder(
      padding: .only(bottom: 110),
      itemCount: posts.length,
      itemBuilder: (_, index) => Padding(padding: .only(bottom: index == posts.length - 1 ? 0 : NumberConstant.sectionGap), child: _buildPostCard(context: context, post: posts[index],),),
    );
  }

  Widget _buildPostCard({required BuildContext context, required PostModel post,}) {
    return Container(
      decoration: BoxDecoration(color: AppColors.cardFillColor, borderRadius: .circular(NumberConstant.cardRadius),),
      padding: .all(NumberConstant.feedCardPadding),
      child: Column(
        spacing: 12,
        children: [
          Row(
            spacing: 12,
            children: [
              // UserAvatar(image: post.authorAvatar, size: NumberConstant.postAvatarSize, borderColor: AppColors.primaryGreenColor, borderWidth: 1.1,),
              //post.authorName
              Expanded(child: Text('', style: AppTextStyles.postAuthor,),),
              // const DotsIconButton(),
            ],
          ),
          ClipRRect(
            // borderRadius: .circular(NumberConstant.imageRadius),
            //post.image, fit.cover
            child: AspectRatio(aspectRatio: NumberConstant.postImageAspect, child:  const SizedBox(),),
          ),
          Column(
            spacing: NumberConstant.smallGap,
            children: [
              Padding(
                padding: .symmetric(vertical: 4),
                child: Row(
                  children: [
                    _buildAction(icon: post.isLiked ? AssetRes.icHeartRoundedFilled : AssetRes.icHeartRounded, label: '${post.likes}', onTap: ()=> context.read<SocialFeedProvider>().toggleLike(post.id), tintWhite: !post.isLiked,),
                    const Spacer(),
                    _buildAction(icon: AssetRes.icMessageCircle, label: '${post.comments}',),
                    const Spacer(),
                    _buildAction(icon: AssetRes.icSend, label: '${post.shares}',),
                    const Spacer(),
                    GestureDetector(
                      onTap: ()=> context.read<SocialFeedProvider>().toggleBookmark(post.id),
                      // child: SvgPicture.asset(AssetRes.icBookmark, colorFilter: post.isBookmarked ? .mode(AppColors.primaryGreenColor, .srcIn) : null,),
                    ),
                  ],
                ),
              ),
              //post.caption,
              Align(alignment: .centerLeft, child: Text('', style: AppTextStyles.postCaption, maxLines: 2, overflow: .ellipsis,),),
              //post.timeLabel
              Align(alignment: .centerLeft, child: Text('', style: AppTextStyles.postTime,),),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAction({required String icon, required String label, VoidCallback? onTap, bool tintWhite = false,}) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        spacing: NumberConstant.smallGap,
        children: [
          //icon, color: tintWhite ? .mode(AppColors.whiteColor, .srcIn) : null,
          //label, postCount
          Text('', style: AppTextStyles.postCount,),
        ],
      ),
    );
  }
}
