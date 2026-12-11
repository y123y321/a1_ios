



#import "QYCLA_SystemBaseModel.h"

@implementation QYCLA_SystemBaseModel

+ (NSDictionary *)modelCustomPropertyMapper {
    return @{kHMD("update_time") : @[kHMD("create_time"), kHMD("update_time")]};


}


- (void)setType:(NSString *)type {
    _type = type;
    self.baseType = [QYCLA_YZEGlobalTool returnTargetType:type];
}

- (void)setContent:(NSString *)content {
    _content = content;
    NSArray *arr = [QYCLA_YZEGlobalTool qyFunc_convertJsonStringIntoObjectWithJsonString:content];
    self.jsonArr = [NSArray yy_modelArrayWithClass:[XZSystemModel class] json:arr.yy_modelToJSONString];
    if (_jsonArr.count > 0) {
        _content = @"新手攻略";
    }
}

@end

@implementation XZSystemModel

- (void)setTarget_type:(NSString *)target_type {
    _target_type = target_type;
    self.baseType = [QYCLA_YZEGlobalTool returnTargetType:target_type];
}

@end


@implementation YZESystemMessageExtraModel



@end
