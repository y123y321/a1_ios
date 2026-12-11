

#import "QYCLA_SkillModel.h"




@implementation XZSkillMyInfoModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("technician_user_level") : [XZTechnicianUserLevelModel class]};

}

+ (nullable NSDictionary<NSString *, id> *)modelCustomPropertyMapper
{
     return @{
              @"itemId" : @"id",
             };
}

@end

@implementation XZSkillDetailModel

+ (NSDictionary *)modelCustomPropertyMapper {
    return @{kHMD("skill_id"):kHMD("technician_id")};

}


@end

@implementation QYCLA_SkillModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("detail") : [XZSkillDetailModel class]};

}

+ (NSDictionary *)modelCustomPropertyMapper {
    return @{kHMD("skill_id"):kHMD("technician_id")};

}


- (void)setDetail:(NSArray<XZSkillDetailModel *> *)detail {
    _detail = detail;
    _h =  kScaleWidth((detail.count/3 + (detail.count%3 != 0 ? 1 : 0)) * 120);
}

@end

@implementation XZSkillMangerModel



- (void)setTechnician_update_status:(NSString *)technician_update_status {
    
    if ([technician_update_status isEqualToString:@"Y"]) {


        _technician_update_status = @"提交";
        _isEdit = YES;
    } else if ([technician_update_status isEqualToString:@"C"]) {


        _technician_update_status = @"审核中";
    } else {
        _technician_update_status = @"审核失败";
        _isEdit = YES;
    }
}

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{kHMD("skill_price_list") : [XZSkillMangerModel class]};

}

@end




@implementation XZTechnicianUserLevelModel


@end

@implementation XZTechnicianUserLevelTaskModel


@end

@implementation XZTechnicianTaskRankModel


@end

@implementation XZSkillMyBossInfoModel


@end


