
#import "QYCLA_WHPBtwMgrModel.h"
#import "WHC_AutoLayout.h"
#import <LEEAlert.h>
#import "QYCLA_WHPBtwEditView.h"


@interface QYCLA_WHPBtwMgrModel()

@property(nonatomic, strong) NSArray *color1Arr;
@property(nonatomic, strong) NSArray *color2Arr;

@end

@implementation QYCLA_WHPBtwMgrModel


+ (instancetype)sharedInstance {
    static dispatch_once_t onceToken;
    static QYCLA_WHPBtwMgrModel *instance = nil;
    dispatch_once(&onceToken, ^{
        instance = [[super allocWithZone:NULL] init];
    });
    return instance;
}

+ (id)allocWithZone:(struct _NSZone *)zone {
    return [self sharedInstance];
}


- (NSArray *)color1Arr{
    if (!_color1Arr) {
        NSArray<UIColor *> *color1 = @[kColor(0xFF79D2),kColor(0x9575FF),kColor(0xFF89B4),kColor(0x3EC6FF),kColor(0xBA8E73)];
        _color1Arr = color1;
    }
    return _color1Arr;
}

- (NSArray *)color2Arr{
    if (!_color2Arr) {
        NSArray <UIColor *> *color1 = @[kColor(0xFFF5FD),kColor(0xF7F5FF),kColor(0xFFF2F3),kColor(0xEFF9FF),kColor(0xFBF6F3)];
        _color2Arr = color1;
    }
    return _color2Arr;
}

- (void)backColor:(void (^)(UIColor * _Nonnull, UIColor * _Nonnull))backB byType:(WHPBtwEnum)type{
    backB(self.color1Arr[type],self.color2Arr[type]);
}

- (UIColor *)backColor1byType:(WHPBtwEnum)type{
    return self.color1Arr[type];
}
- (UIColor *)backColor2byType:(WHPBtwEnum)type{
    return self.color2Arr[type];
}

- (WHPBtwEnum)backTypeByID:(NSString *)sid{
    if ([sid isEqualToString:@"5"]) {

        return WHPBtwQL;
    }else if ([sid isEqualToString:@"4"]) {

        return WHPBtwZY;
    }else if ([sid isEqualToString:@"3"]) {

        return WHPBtwGM;
    }else if ([sid isEqualToString:@"2"]) {

        return WHPBtwXD;
    }else if ([sid isEqualToString:@"1"]) {

        return WHPBtwXGB;
    }else{
        return WHPBtwZY;
    }
}


- (void)btwShowJCView:(QYCLA_WHPBtwInfoModel *)model :(void (^)(void))sucBlock{
    
    UIView *view1 = [UIView new];
    view1.size = CGSizeMake(kScaleWidth(300), kScaleWidth(300));
    view1.backgroundColor = kWhiteColor;
    
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:@"live_main_list_null"];

    [view1 addSubview:img1];
    img1.whc_SizeWH(kScaleWidth(115)).whc_CenterX(0).whc_TopSpace(kMargin15);
    
    UILabel *lab1 = [UILabel new];
    lab1.numberOfLines = 0;
    lab1.textAlignment = NSTextAlignmentCenter;
    [view1 addSubview:lab1];
    lab1.whc_TopSpace(kScaleWidth(150)).whc_LeftSpace(kScaleWidth(30)).whc_RightSpace(kScaleWidth(30)).whc_HeightAuto();
    
    NSMutableAttributedString *att1 = [NSMutableAttributedString new];
    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"确定和%@解除%@关系吗？解除后将保留亲密等级",model.user_nickname,model.intimacy_category_name] color:kTitleColor222 font:kGlobelMediumFont(14)]];
    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"\n\n你们已经相伴%@天了，真的不在考虑一下吗",model.build_duration] color:kTitleColor999 font:kGlobelRegularFont(12)]];
    lab1.attributedText = att1;
    
    
    UIButton *lefBtn = [UIButton newBtnByPram:kTitleColor666 font:kGlobelMediumFont(14) title:@"我在想想"];
    lefBtn.backgroundColor = kBackgroundColor;
    lefBtn.layer.cornerRadius = kScaleWidth(20);
    [view1 addSubview:lefBtn];
    lefBtn.whc_Size(kScaleWidth(100), kScaleWidth(40)).whc_BottomSpace(kScaleWidth(20)).whc_LeftSpace(kScaleWidth(33));
    [lefBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:nil];
    }];
    
    UIButton *lefBtn2 = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"确定解除"];
    lefBtn2.backgroundColor = kThemeColor;
    lefBtn2.layer.cornerRadius = kScaleWidth(20);
    [view1 addSubview:lefBtn2];
    lefBtn2.whc_SizeEqualView(lefBtn).whc_BottomSpaceEqualView(lefBtn).whc_RightSpace(kScaleWidth(33));
    [lefBtn2 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_CommonRequestManager qyFunc_btwsplitIntWithParameters:@{kHMD("user_intimacy_id"):model.user_intimacy_id} qySucHandler:^(id  _Nonnull responseObject) {

            [QYCLA_MGJRouter openURL:kHMD("qyFunc_jcgxReload")];

            [Toast showTipsViewWithString:@"关系已解除"];
            [LEEAlert closeWithCompletionBlock:sucBlock];
        }];
    }];
    
    [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:view1 isClickClose:true];

}

- (void)btwShowEditView:(QYCLA_WHPBtwInfoModel *)model :(void (^)(NSString * _Nonnull))sucBlock{
    QYCLA_WHPBtwEditView *view = [QYCLA_WHPBtwEditView new];
    view.infoModel = model;
    [QYCLA_YZEGlobalTool qyFunc_showAlertCenterCustomView:view isClickClose:true];
    [view setEditBlock:^(NSString * _Nonnull dec) {
        if (sucBlock) {
            sucBlock(dec);
        }
        [LEEAlert closeWithCompletionBlock:nil];
    }];
}

- (void)pushSpace:(NSString *)btwID{
    if (!self.space_url.isNotBlank) return;
    
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:kstrForMat(self.space_url, btwID)];

}

- (void)pushRule{
    if (!self.rule_url.isNotBlank) return;
    
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:self.rule_url];

}

@end




@implementation QYCLA_WHPBtwCategoryModel

- (void)setIntimacy_category_id:(NSString *)intimacy_category_id{
    _intimacy_category_id = intimacy_category_id;
    
    self.type = [KBtwTool backTypeByID:intimacy_category_id];
}

@end

@implementation QYCLA_WHPBtwInfoModel


- (void)setIntimacy_category_id:(NSString *)intimacy_category_id{
    _intimacy_category_id = intimacy_category_id;
    
    self.type = [KBtwTool backTypeByID:intimacy_category_id];
}


@end

@implementation QYCLA_WHPBtwOnseatInfoModel


@end
