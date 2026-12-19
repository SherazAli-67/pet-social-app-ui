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
import 'package:pet_social_app_ui/presentation/widgets/fade_slide_in.dart';
import 'package:pet_social_app_ui/presentation/widgets/pressable_scale.dart';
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
                FadeSlideIn(duration: NumberConstant.animMedium, child: _buildHeader(),),
                FadeSlideIn(delay: NumberConstant.animStagger, duration: NumberConstant.animMedium, child: _buildStories(),),
                FadeSlideIn(delay: NumberConstant.animStagger * 2, duration: NumberConstant.animMedium, child: _buildComposer(),),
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
        const Expanded(child: Text(StringConst.socialFeed, style: AppTextStyles.feedTitle,),),
        const PressableScale(child: CircleIconButton(icon: AssetRes.icHeart,),),
        const PressableScale(child: CircleIconButton(icon: AssetRes.icMessageText,),),
      ],
    );
  }

  Widget _buildStories() {
    return SingleChildScrollView(
      scrollDirection: .horizontal,
      child: Row(
        spacing: NumberConstant.itemGap,
        children: [for (final entry in AppData.stories.asMap().entries) _buildStoryItem(story: entry.value, index: entry.key,),],
      ),
    );
  }

  Widget _buildStoryItem({required StoryModel story, required int index,}) {
    return FadeSlideIn(
      delay: NumberConstant.animStagger * index,
      duration: NumberConstant.animMedium,
      beginScale: NumberConstant.animEntranceScale,
      child: Column(
        spacing: NumberConstant.tinyGap,
        children: [
          Stack(
            clipBehavior: .none,
            children: [
              _StoryAvatar(story: story,),
              if (story.isMine)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: FadeSlideIn(
                    delay: NumberConstant.animStagger * (index + 3),
                    duration: NumberConstant.animMedium,
                    beginOffset: Offset.zero,
                    beginScale: NumberConstant.animBadgeScale,
                    child: Container(
                      decoration: const BoxDecoration(color: AppColors.plusBadgeColor, shape: .circle,),
                      padding: .all(NumberConstant.plusBadgePadding),
                      child: SvgPicture.asset(AssetRes.icPlus,),
                    ),
                  ),
                ),
            ],
          ),
          Text(story.name, style: AppTextStyles.storyLabel,),
        ],
      ),
    );
  }

  Widget _buildComposer() {
    return PressableScale(
      child: Row(
        spacing: NumberConstant.smallGap,
        children: [
          UserAvatar(image: AssetRes.avatarMyStory, size: NumberConstant.composerAvatarSize, borderColor: AppColors.primaryGreenColor, borderWidth: 1.1,),
          Expanded(
            child: Container(
              decoration: BoxDecoration(color: AppColors.cardFillColor, borderRadius: .circular(NumberConstant.pillRadius),),
              padding: .symmetric(horizontal: 18, vertical: 12),
              child: Row(
                spacing: 12,
                children: [
                  const Expanded(child: Text(StringConst.whatsGoingOn, style: AppTextStyles.composerHint,),),
                  SvgPicture.asset(AssetRes.icImage,),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoryAvatar extends StatefulWidget {
  final StoryModel story;

  const _StoryAvatar({required this.story,});

  @override
  State<_StoryAvatar> createState() => _StoryAvatarState();
}

class _StoryAvatarState extends State<_StoryAvatar> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _curved;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: NumberConstant.animPulse,);
    _curved = CurvedAnimation(parent: _controller, curve: Curves.easeInOut,);
    _scale = Tween<double>(begin: 1, end: NumberConstant.animPulseScale,).animate(_curved);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (widget.story.hasUnseenStory && !MediaQuery.disableAnimationsOf(context)) {
      if (!_controller.isAnimating) _controller.repeat(reverse: true);
    } else {
      _controller.stop();
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _curved.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: UserAvatar(image: widget.story.avatar, size: NumberConstant.storyAvatarSize, borderColor: widget.story.hasUnseenStory ? AppColors.primaryGreenColor : null, borderWidth: widget.story.hasUnseenStory ? NumberConstant.storyBorder : 0,),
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
      itemBuilder: (_, index) => FadeSlideIn(
        delay: NumberConstant.animStagger * (index + 3),
        duration: NumberConstant.animMedium,
        child: Padding(padding: .only(bottom: index == posts.length - 1 ? 0 : NumberConstant.sectionGap), child: _PostCard(key: ValueKey(posts[index].id), post: posts[index],),),
      ),
    );
  }
}

class _PostCard extends StatefulWidget {
  final PostModel post;

  const _PostCard({super.key, required this.post,});

  @override
  State<_PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<_PostCard> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _curved;
  late final Animation<double> _scale;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: NumberConstant.animBurst,);
    _curved = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic,);
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: NumberConstant.animBurstScaleStart, end: NumberConstant.animBurstScalePeak,), weight: 40,),
      TweenSequenceItem(tween: Tween<double>(begin: NumberConstant.animBurstScalePeak, end: 1,), weight: 25,),
      TweenSequenceItem(tween: Tween<double>(begin: 1, end: 1,), weight: 35,),
    ],).animate(_curved);
    _opacity = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0, end: 1,), weight: 25,),
      TweenSequenceItem(tween: Tween<double>(begin: 1, end: 1,), weight: 40,),
      TweenSequenceItem(tween: Tween<double>(begin: 1, end: 0,), weight: 35,),
    ],).animate(_curved);
  }

  @override
  void dispose() {
    _curved.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onDoubleTap() {
    if (!MediaQuery.disableAnimationsOf(context)) {
      _controller.forward(from: 0);
    }
    context.read<SocialFeedProvider>().likePost(widget.post.id);
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    return GestureDetector(
      onDoubleTap: _onDoubleTap,
      child: Container(
        decoration: BoxDecoration(color: AppColors.cardFillColor, borderRadius: .circular(NumberConstant.cardRadius),),
        padding: .all(NumberConstant.feedCardPadding),
        child: Column(
          spacing: 12,
          children: [
            Row(
              spacing: 12,
              children: [
                UserAvatar(image: post.authorAvatar, size: NumberConstant.postAvatarSize, borderColor: AppColors.primaryGreenColor, borderWidth: 1.1,),
                Expanded(child: Text(post.authorName, style: AppTextStyles.postAuthor,),),
                const PressableScale(child: DotsIconButton(),),
              ],
            ),
            ClipRRect(
              borderRadius: .circular(NumberConstant.imageRadius),
              child: AspectRatio(
                aspectRatio: NumberConstant.postImageAspect,
                child: Stack(
                  alignment: .center,
                  children: [
                    Positioned.fill(child: Image.asset(post.image, fit: .cover,),),
                    IgnorePointer(
                      child: FadeTransition(
                        opacity: _opacity,
                        child: ScaleTransition(
                          scale: _scale,
                          child: SvgPicture.asset(AssetRes.icHeartRoundedFilled, width: NumberConstant.animBurstHeartSize, height: NumberConstant.animBurstHeartSize,),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Column(
              spacing: NumberConstant.smallGap,
              children: [
                Padding(
                  padding: .symmetric(vertical: 4),
                  child: Row(
                    children: [
                      _LikeButton(key: ValueKey('like-${post.id}'), isLiked: post.isLiked, likes: post.likes, onTap: ()=> context.read<SocialFeedProvider>().toggleLike(post.id),),
                      const Spacer(),
                      _FeedAction(icon: AssetRes.icMessageCircle, label: '${post.comments}',),
                      const Spacer(),
                      _FeedAction(icon: AssetRes.icSend, label: '${post.shares}',),
                      const Spacer(),
                      _BookmarkButton(key: ValueKey('bookmark-${post.id}'), isBookmarked: post.isBookmarked, onTap: ()=> context.read<SocialFeedProvider>().toggleBookmark(post.id),),
                    ],
                  ),
                ),
                Align(alignment: .centerLeft, child: Text(post.caption, style: AppTextStyles.postCaption, maxLines: 2, overflow: .ellipsis,),),
                Align(alignment: .centerLeft, child: Text(post.timeLabel, style: AppTextStyles.postTime,),),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LikeButton extends StatefulWidget {
  final bool isLiked;
  final int likes;
  final VoidCallback onTap;

  const _LikeButton({super.key, required this.isLiked, required this.likes, required this.onTap,});

  @override
  State<_LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<_LikeButton> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _curved;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: NumberConstant.animMedium,);
    _curved = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic,);
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 1, end: NumberConstant.animLikeScale,), weight: 45,),
      TweenSequenceItem(tween: Tween<double>(begin: NumberConstant.animLikeScale, end: 1,), weight: 55,),
    ],).animate(_curved);
  }

  @override
  void didUpdateWidget(covariant _LikeButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isLiked && !oldWidget.isLiked && !MediaQuery.disableAnimationsOf(context)) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _curved.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: widget.onTap,
      child: Row(
        spacing: NumberConstant.smallGap,
        children: [
          ScaleTransition(
            scale: _scale,
            child: AnimatedSwitcher(
              duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : NumberConstant.animFast,
              child: SvgPicture.asset(widget.isLiked ? AssetRes.icHeartRoundedFilled : AssetRes.icHeartRounded, key: ValueKey(widget.isLiked), colorFilter: widget.isLiked ? null : .mode(AppColors.whiteColor, .srcIn),),
            ),
          ),
          _AnimatedCount(value: '${widget.likes}',),
        ],
      ),
    );
  }
}

class _BookmarkButton extends StatefulWidget {
  final bool isBookmarked;
  final VoidCallback onTap;

  const _BookmarkButton({super.key, required this.isBookmarked, required this.onTap,});

  @override
  State<_BookmarkButton> createState() => _BookmarkButtonState();
}

class _BookmarkButtonState extends State<_BookmarkButton> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _curved;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: NumberConstant.animMedium,);
    _curved = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic,);
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 1, end: NumberConstant.animLikeScale,), weight: 45,),
      TweenSequenceItem(tween: Tween<double>(begin: NumberConstant.animLikeScale, end: 1,), weight: 55,),
    ],).animate(_curved);
  }

  @override
  void didUpdateWidget(covariant _BookmarkButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isBookmarked != oldWidget.isBookmarked && !MediaQuery.disableAnimationsOf(context)) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _curved.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      onTap: widget.onTap,
      child: ScaleTransition(
        scale: _scale,
        child: AnimatedSwitcher(
          duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : NumberConstant.animFast,
          child: SvgPicture.asset(AssetRes.icBookmark, key: ValueKey(widget.isBookmarked), colorFilter: widget.isBookmarked ? .mode(AppColors.primaryGreenColor, .srcIn) : null,),
        ),
      ),
    );
  }
}

class _FeedAction extends StatelessWidget {
  final String icon;
  final String label;

  const _FeedAction({required this.icon, required this.label,});

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      child: Row(
        spacing: NumberConstant.smallGap,
        children: [
          SvgPicture.asset(icon,),
          Text(label, style: AppTextStyles.postCount,),
        ],
      ),
    );
  }
}

class _AnimatedCount extends StatelessWidget {
  final String value;

  const _AnimatedCount({required this.value,});

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return AnimatedSwitcher(
      duration: reduceMotion ? Duration.zero : NumberConstant.animFast,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(position: Tween<Offset>(begin: const Offset(0, NumberConstant.animCountSlide), end: Offset.zero,).animate(animation), child: child,),
      ),
      child: Text(value, key: ValueKey(value), style: AppTextStyles.postCount,),
    );
  }
}
