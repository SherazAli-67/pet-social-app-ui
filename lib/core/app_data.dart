import 'package:pet_social_app_ui/constants/string_const.dart';
import 'package:pet_social_app_ui/core/app_colors.dart';
import 'package:pet_social_app_ui/core/asset_res.dart';
import 'package:pet_social_app_ui/core/models/pet_care_model.dart';
import 'package:pet_social_app_ui/core/models/pet_model.dart';
import 'package:pet_social_app_ui/core/models/post_model.dart';
import 'package:pet_social_app_ui/core/models/story_model.dart';
import 'package:pet_social_app_ui/core/models/user_model.dart';

class AppData {
  static const currentUser = UserModel(name: StringConst.welcomeBack, avatar: AssetRes.avatarPhyllis,);

  static const stories = [
    StoryModel(name: StringConst.myStory, avatar: AssetRes.avatarMyStory, isMine: true, hasUnseenStory: true,),
    StoryModel(name: StringConst.helen, avatar: AssetRes.avatarHelen, isMine: false, hasUnseenStory: true,),
    StoryModel(name: StringConst.sophia, avatar: AssetRes.avatarSophia, isMine: false, hasUnseenStory: true,),
    StoryModel(name: StringConst.liam, avatar: AssetRes.avatarLiam, isMine: false, hasUnseenStory: false,),
    StoryModel(name: StringConst.olivia, avatar: AssetRes.avatarOlivia, isMine: false, hasUnseenStory: false,),
  ];

  static const posts = [
    PostModel(id: '1', authorName: StringConst.helenMaskoto, authorAvatar: AssetRes.avatarHelen, image: AssetRes.postCat, caption: StringConst.postCaption, timeLabel: StringConst.hoursAgo, likes: 35, comments: 8, shares: 16, isLiked: true, isBookmarked: false,),
    PostModel(id: '2', authorName: StringConst.sophia, authorAvatar: AssetRes.avatarSophia, image: AssetRes.postSophia, caption: StringConst.postCaption, timeLabel: StringConst.hoursAgo, likes: 35, comments: 8, shares: 16, isLiked: false, isBookmarked: false,),
  ];

  static const pets = [
    PetModel(name: StringConst.brian, meta: StringConst.brianMeta, image: AssetRes.petBrian, progressLabel: StringConst.brianProgress, progress: 1 / 3, imageBackground: AppColors.petPeachColor,),
    PetModel(name: StringConst.soda, meta: StringConst.sodaMeta, image: AssetRes.petSoda, progressLabel: StringConst.sodaProgress, progress: 2 / 3,),
  ];

  static const nearbyCare = [
    PetCareModel(name: StringConst.pawsUp, image: AssetRes.carePawsUp, distance: StringConst.twoKmAway, rating: StringConst.ratingFourFive, tags: [StringConst.grooming, StringConst.fiveMore],),
    PetCareModel(name: StringConst.inooko, image: AssetRes.careInooko, distance: StringConst.fourKmAway, rating: StringConst.ratingFourEight, tags: [StringConst.grooming, StringConst.fiveMore],),
    PetCareModel(name: StringConst.miguPetShop, image: AssetRes.careMigu, distance: StringConst.twoKmAway, rating: StringConst.ratingFourFive, tags: [StringConst.nail, StringConst.bathing, StringConst.fourMore],),
  ];
}
