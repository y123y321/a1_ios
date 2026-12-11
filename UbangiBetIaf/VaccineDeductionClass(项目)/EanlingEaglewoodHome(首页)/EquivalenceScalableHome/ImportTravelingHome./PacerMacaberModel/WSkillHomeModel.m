
#import "WSkillHomeModel.h"

@implementation WSkillHomeModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("room_list") : [WSkillHomeRoomModel class]};

}

@end

@implementation WSkillHomeCategoryModel
- (void)encodeWithCoder:(NSCoder*)aCoder {
    [self yy_modelEncodeWithCoder:aCoder];
}

- (id)initWithCoder:(NSCoder*)aDecoder
{
    self = [super init];
    return [self yy_modelInitWithCoder:aDecoder];
}

@end


@implementation WSkillHomeRoomModel

@end

@implementation WSkillTechnicianUserModel

@end


@implementation WSkillCallEaysModel
+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("skill"): [WSkillCallSkillModel class] , kHMD("level") :[WSkillCallLevelModel class]};

}

@end


@implementation WSkillCallSkillModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("skill_unit"): [WSkillCallSkillUnitModel class] , kHMD("skill_price") :[WSkillCallSkillPriceModel class]};

}
@end



@implementation WSkillCallLevelModel

@end


@implementation WSkillCallSkillPriceModel

@end

@implementation WSkillCallSkillUnitModel

@end

@implementation WSkillCallWaitModel

@end





