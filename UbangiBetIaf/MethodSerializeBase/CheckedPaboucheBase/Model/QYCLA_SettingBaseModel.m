



#import "QYCLA_SettingBaseModel.h"

@implementation QYCLA_SettingBaseModel

+ (instancetype)qyFunc_itemWithTitle:(NSString *)title {
    return [self qyFunc_itemWithTitle:title showArrow:YES];
}

+ (instancetype)qyFunc_itemWithTitle:(NSString *)title showArrow:(BOOL)showArrow {
    return [self qyFunc_itemWithImageName:@"" title:title canClick:YES showArrow:showArrow];


}

+ (instancetype)qyFunc_itemWithTitle:(NSString *)title canClick:(BOOL)canClick {
    return [self qyFunc_itemWithImageName:@"" title:title canClick:canClick showArrow:YES];


}

+ (instancetype)qyFunc_itemWithTitle:(NSString *)title canClick:(BOOL)canClick showArrow:(BOOL)showArrow {
    return [self qyFunc_itemWithImageName:@"" title:title canClick:canClick showArrow:showArrow];


}

+ (instancetype)qyFunc_itemWithImageName:(NSString *)imageName title:(NSString *)title {
    return [self qyFunc_itemWithImageName:imageName title:title canClick:YES showArrow:YES];
}

+ (instancetype)qyFunc_itemWithImageName:(NSString *)imageName title:(NSString *)title showArrow:(BOOL)showArrow {
    return [self qyFunc_itemWithImageName:imageName title:title canClick:YES showArrow:showArrow];
}

+ (instancetype)qyFunc_itemWithImageName:(NSString *)imageName title:(NSString *)title canClick:(BOOL)canClick {
    return [self qyFunc_itemWithImageName:imageName title:title canClick:canClick showArrow:YES];
}

+ (instancetype)qyFunc_itemWithImageName:(NSString *)imageName title:(NSString *)title canClick:(BOOL)canClick showArrow:(BOOL)showArrow {
    QYCLA_SettingBaseModel *item = [[self alloc] init];
    item.imageName = imageName;
    item.title = title;
    item.canClick = canClick;
    item.detail = @"";


    item.detailColor = kTitleColor999;
    item.showArrow = showArrow;
    return item;
}





@end
