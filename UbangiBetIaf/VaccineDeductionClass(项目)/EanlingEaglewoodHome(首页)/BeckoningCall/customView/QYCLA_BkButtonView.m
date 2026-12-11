//
//  QYCLA_BkButtonView.m
//  QYPUCT
//
//  Created by wqw on 2022/3/24.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_BkButtonView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_BkButtonView()

@property(nonatomic, assign) BOOL isXdlm;

@property(nonatomic, strong) UIImageView *btmImg;
@property(nonatomic, strong) UIImageView *iconImg;
@property(nonatomic, strong) UILabel *contentLab;

@end

@implementation QYCLA_BkButtonView


- (instancetype)initByLm:(BOOL)isXdlm{
    self = [super init];
    if (self) {
        self.isXdlm = isXdlm;
        [self setupView];
    }
    return self;
}

- (instancetype)initByLk{
    self = [super init];
    if (self) {
        UIImageView *bigmg = [[UIImageView alloc]init];
        [self addSubview:bigmg];
        [bigmg whc_AutoSize:0 top:0 right:0 bottom:0];
        bigmg.tag = 88888222;
        
        [self addSubview:self.contentLab];
        self.contentLab.textColor = [kWhiteColor colorWithAlphaComponent:0.7];
        self.contentLab.whc_CenterX(0).whc_BottomSpace(kScaleWidth(5));
    }
    return self;
}

- (void)setIsJsfw:(BOOL)isJsfw{
    _isJsfw = isJsfw;
    UIImageView *bgim = [self viewWithTag:88888222];
    bgim.image = kIMAGEMake(isJsfw? @"xddxh_b_jsfw":@"xddxh_b_lk");
}


- (void)setupView {
    UIImageView *bigmg = [[UIImageView alloc]initWithImage:kIMAGEMake([self backImg:@"xddxh_b_bg"])];
    [self addSubview:bigmg];
    [bigmg whc_AutoSize:0 top:0 right:0 bottom:0];
    bigmg.contentMode = UIViewContentModeScaleToFill;
    
    UIImageView *bigmg2 = [UIImageView new];
    [self addSubview:bigmg2];
    self.btmImg = bigmg2;
    bigmg2.whc_Size(kScaleWidth(70), kScaleWidth(20)).whc_Center(0, 0);
    
    UIImageView *icon = [[UIImageView alloc]initWithImage:kIMAGEMake([self backImg:@"xddxh_b_picon"])];
    [self addSubview:icon];
    self.iconImg = icon;
    icon.hidden = true;
    icon.whc_SizeWH(kScaleWidth(20)).whc_CenterYToView(0, bigmg2).whc_RightSpaceToView(1, bigmg2);

    
    [self addSubview:self.contentLab];
    self.contentLab.textColor = kWhiteColor;
    self.contentLab.whc_CenterX(0).whc_TopSpaceToView(2, bigmg2);
}

- (void)setBtnType:(XDLMBtnType)btnType{
    _btnType = btnType;
    NSString *str = @"xddxh_b_jxdd";
    if (btnType == xdlmTypeJxth) {
        str = @"xddxh_b_jxth";
    }else if (btnType == xdlmTypeSl) {
        str = @"xddxh_b_sl";
    }else if (btnType == xdlmTypeXzlk) {
        str = @"xddxh_b_xzlk";
    }
    self.btmImg.image = kIMAGEMake([self backImg:str]);
    
    if (btnType == xdlmTypeJxth || btnType == xdlmTypeJxdd) {
        self.btmImg.whc_CenterX(kScaleWidth(10));
        self.iconImg.hidden = false;
    }
}

- (void)ksetContent:(NSString *)cont{
    if (!self.contentLab.text.isNotBlank && self.btmImg) {
        [UIView animateWithDuration:0.1 animations:^{
            self.btmImg.whc_CenterY(-kScaleWidth(9));
            [self layoutIfNeeded];
        }];
    }
    [UIView transitionWithView:self.contentLab duration:0.1 options:UIViewAnimationOptionCurveEaseInOut animations:^{
        self.contentLab.text = cont;
    } completion:^(BOOL finished) {
    }];
}

- (NSString *)backImg:(NSString *)str {
    return [NSString stringWithFormat:@"%@%@",str,self.isXdlm?@"1":@"2"];
}



- (UILabel *)contentLab{
    if (!_contentLab) {
        _contentLab = [UILabel new];
        _contentLab.font = kGlobelRegularFont(12);
    }
    return _contentLab;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    if (self.btmImg) {
        kCornerViewBorderRadius(self, self.height/2, 2, self.isXdlm?kColor(0xFFBECD):kColor(0xCA99FF));
    }
}

@end
