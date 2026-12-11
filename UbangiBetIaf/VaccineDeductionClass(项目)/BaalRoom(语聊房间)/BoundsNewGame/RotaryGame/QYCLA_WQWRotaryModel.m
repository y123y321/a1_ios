
#import "QYCLA_WQWRotaryModel.h"

@implementation QYCLA_WQWRotaryModel

@end
@implementation QYCLA_WQWRotaryInfoModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("rewardList"):[QYCLA_WQWRotaryRewardList class],kHMD("rule_text"):[QYCLA_WQWRotaryRule_text class],kHMD("oUserStatProfile"):[QYCLA_WQWOUserStatProfile class]};

}
@end

@implementation QYCLA_WQWRotaryRewardList

@end
@implementation QYCLA_WQWRotaryRule_text
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("turntable_m_gift"):[QYCLA_WQWRotaryRewardList class],kHMD("turntable_s_gift"):[QYCLA_WQWRotaryRewardList class]};

}

@end
@implementation QYCLA_WQWOUserStatProfile

@end



@implementation QYCLA_WQWRotaryExcModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("giftPatchData"):[GiftPatchData class],kHMD("ornamentPatchData"):[GiftPatchData class],kHMD("oUserStatProfile"):[OUserStatProfile class]};

}
@end

@implementation GiftPatchData

@end
@implementation OUserStatProfile

@end

@implementation RotaryRewardModel

@end

@implementation RotaryAjaxRewardModel

@end

@implementation QYCLA_WQWRotMyRecordModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("turntable_start_result"):[QYCLA_WQWRotTurntableGift class]};

}
@end

@implementation QYCLA_WQWRotTurntableGift

@end

@implementation QYCLA_WQWRotaryStartBackModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("reward"):[QYCLA_WQWRotTurntableGift class]};

}
@end




