

#import "HNZoneDetailModel.h"

@implementation HNZoneDetailModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("like_list") : [HNZoneDetailLikeModel class], kHMD("gift_list") : [HNZoneDetailGiftModel class]};

}
@end

@implementation HNZoneDetailLikeModel


@end

@implementation HNZoneDetailCommentsModel

- (void)setUser_birth:(NSString *)user_birth {
    _user_birth = user_birth;
    

    
    self.user_age = [user_birth qyFunc_returnAgeWithUserBirth];
}

@end

@implementation HNZoneDetailCommentListModel



@end

@implementation HNZoneDetailGiftModel



@end
