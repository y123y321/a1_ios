



#import "QYCLA_DecorationBaseModel.h"

@implementation QYCLA_DecorationBaseModel

-(void)setOrnament_category:(NSString *)ornament_category{
    _ornament_category = ornament_category;
    
    if ([ornament_category isEqualToString:kHMD("avatar_frame")]) {
        self.cate = HSDecorationCateAvatar;
    }else if ([ornament_category isEqualToString:kHMD("sound_wave")]){
        self.cate = HSDecorationCateLightWave;
    }else if ([ornament_category isEqualToString:kHMD("entrance_effects")]){
        self.cate = HSDecorationCateEntrance;
    }else if ([ornament_category isEqualToString:kHMD("mount")]){
        self.cate = HSDecorationCateRide;
    }else if ([ornament_category isEqualToString:kHMD("bubble")]){
        self.cate = HSDecorationCateBubble;
    }else if ([ornament_category isEqualToString:kHMD("profile_effects")]){
        self.cate = HSDecorationCateMainPage;
    }else if ([ornament_category isEqualToString:kHMD("title")]){
        self.cate = HSDecorationCateTitle;
    }else if ([ornament_category isEqualToString:kHMD("host_seat")]){

        self.cate = HSDecorationCateHold;
    }
}

@end


@implementation YZENobilityAvatarListModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("item") : [QYCLA_DecorationBaseModel class]};

}
@end

