

#import "QYCLA_HeatRankModel.h"

@implementation QYCLA_HeatRankModel

+ (NSDictionary *)modelContainerPropertyGenericClass {
    return @{
        @"room_info": [XZHeatRoomInfo class]
    };
}

- (void)setList:(NSArray<XZHeatRoomInfo *> *)list {
    _list = [NSArray yy_modelArrayWithClass:[XZHeatRoomInfo class] json:list.yy_modelToJSONString];
}

@end


@implementation XZHeatRoomInfo


- (void)setChange_number:(NSString *)change_number {
    _change_number = change_number;
    NSInteger index = change_number.intValue;
    if (index == 0) {
        self.imgName = kHMD("icon_flat");

        self.textColor = kTitleColor999;
    } else if (index > 0) {
        self.imgName = kHMD("icon_up");

        self.textColor = kRedColor;
    } else if (index < 0) {
        self.imgName = kHMD("icon_dow");

        self.textColor = kGreenColor;
    }
}

@end
