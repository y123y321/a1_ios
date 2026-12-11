

#import "HNZoneModel.h"
#import "QYCLA_TagViewModel.h"

@implementation HNZoneModel


+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("tag") : [XZTagModel class]};

}

- (void)setUser_birth:(NSString *)user_birth {
    _user_birth = user_birth;
    
    self.user_age = [user_birth qyFunc_returnAgeWithUserBirth];
    
   
    
}

- (void)setShort_posts_type:(NSString *)short_posts_type {
    _short_posts_type = short_posts_type;
    
    if ([short_posts_type isEqualToString:kHMD("word")]) {

        self.zoneType = TTZZoneTypeWord;
    } else if ([short_posts_type isEqualToString:kHMD("image")]) {

        self.zoneType = TTZZoneTypeImage;
    } else if ([short_posts_type isEqualToString:@"video"]) {

        self.zoneType = TTZZoneTypeVideo;
    } else if ([short_posts_type isEqualToString:kHMD("voice")]) {


        self.zoneType = TTZZoneTypeVoice;
    }
}

- (void)setShort_posts_images:(NSString *)short_posts_images {
    _short_posts_images = short_posts_images;
    
    if (short_posts_images.length > 0) {
        self.imageArray = [short_posts_images componentsSeparatedByString:@","];
    }
}

@end

