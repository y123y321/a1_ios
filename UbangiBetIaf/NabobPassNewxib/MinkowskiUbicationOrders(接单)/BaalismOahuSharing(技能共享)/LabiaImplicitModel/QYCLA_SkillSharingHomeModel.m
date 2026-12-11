
#import "UserSkillAudioModel.h"
#import "QYCLA_SkillSharingHomeModel.h"

@implementation YZESkillSharingHomeCategoryModel

@end


@implementation YZESkillSharingAllCategoryDetailModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("detail"):[YZESkillSharingHomeCategoryModel class]};

}
@end
@implementation YZESkillSharingAllCategoryModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"list":[YZESkillSharingAllCategoryDetailModel class]};


}
@end


@implementation QYCLA_SkillSharingHomeModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{@"list":[YZESkillSharingHomeCategoryModel class]};


}
@end

@implementation YZESkillSharingEvaluateTitleModel

@end

@implementation YZESkillSharingCategoryUserModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("evaluate_title_list"):[YZESkillSharingEvaluateTitleModel class]};

}

- (void)setUser_image:(NSString *)user_image{
    _user_image = user_image;
    if (user_image.isNotBlank) {
        _userImageArr = [user_image componentsSeparatedByString:@","];


    }
}


- (BOOL)modelCustomTransformFromDictionary:(NSDictionary *)dic {
    UserSkillAudioModel *model = [UserSkillAudioModel alloc];
    if (self.user_voice_intro.isNotBlank) {
        model.audioURL = [NSURL URLWithString:self.user_voice_intro];
        model.totalTime = [self.user_voice_intro_duration integerValue];
    }
    self.skillAudioModel = model;
    return YES;
}
@end

@implementation YZESkillSharingCategoryFilterCondition

@end

@implementation YZESkillSharingCategoryUserEvaluateModel

@end





