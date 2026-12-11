//
//  QYCLA_MyCoinSelectedView.m
//  QYPUCT
//
//  Created by mac on 2023/8/27.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_MyCoinSelectedView.h"

@interface QYCLA_MyCoinSelectedView ()

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, strong) NSArray *dataArr;

@end

@implementation QYCLA_MyCoinSelectedView

- (instancetype)initWithFrame:(CGRect)frame Arr:(NSArray*)arr {
    
    if (self = [super initWithFrame:frame]) {
        _dataArr = arr;
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    self.backgroundColor = kRGBColor(0x000000, 0.3);
    MJWeakSelf;
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf removeFromSuperview];
    }]];
    
    UIView *bgView = [[UIView alloc] init];
    bgView.backgroundColor = [UIColor whiteColor];
//    [bgView qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight) cornerRadius:kScaleWidth(7.5)];
    bgView.layer.masksToBounds = YES;
    bgView.layer.cornerRadius = kScaleWidth(7.5);
    [self addSubview:bgView];
    
    [bgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self).offset(kScaleWidth(10));
        make.left.right.equalTo(self);
        make.height.mas_equalTo(kScaleWidth(49) * self.dataArr.count + kScaleWidth(70));
    }];
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"请选择支付方式";
    titleLabel.textColor = kColor(0x333333);
    titleLabel.font = kGlobelMediumFont(17);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(bgView).offset(kScaleWidth(10));
        make.centerX.equalTo(bgView);
        make.height.mas_equalTo(kScaleWidth(32));
    }];
    
    
    for (int i = 0; i < self.dataArr.count; i++) {
        NSDictionary *dic = self.dataArr[i];
        UIButton *clickBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        clickBtn.tag = i + 10000;
        [clickBtn addTarget:self action:@selector(clickAction:) forControlEvents:UIControlEventTouchUpInside];
        
        [self addSubview:clickBtn];
        [clickBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(bgView).offset(kScaleWidth(49) * i + kScaleWidth(50));
            make.left.right.equalTo(bgView);
            make.height.mas_equalTo(kScaleWidth(49));
        }];
        
        UIImageView *icon = [[UIImageView alloc] init];
        icon.image = [UIImage imageNamed:dic[@"icon"]];
        [self addSubview:icon];
        
        [icon mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(clickBtn);
            make.left.equalTo(clickBtn).offset(kScaleWidth(16.5));
            make.width.height.mas_equalTo(kScaleWidth(35));
        }];
        
        UILabel *nameLabel = [[UILabel alloc] init];
        nameLabel.text = dic[@"name"];
        nameLabel.textColor = kColor(0x333333);
        nameLabel.font = kGlobelMediumFont(14);
        [self addSubview:nameLabel];
        
        [nameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(clickBtn);
            make.left.equalTo(icon.mas_right).offset(kScaleWidth(16));
            make.height.mas_equalTo(kScaleWidth(18));
        }];
        
        if(dic[@"tipsIcon"]){
            UIImageView *tips = [[UIImageView alloc] init];
            tips.image = [UIImage imageNamed:dic[@"tipsIcon"]];
            [self addSubview:tips];
            
            [tips mas_makeConstraints:^(MASConstraintMaker *make) {
                make.top.equalTo(icon);
                make.left.equalTo(nameLabel.mas_right).offset(kScaleWidth(8.5));
//                make.width.height.mas_equalTo(kScaleWidth(35));
            }];
        }
        
        UIImageView *rightIcon = [[UIImageView alloc] init];
        rightIcon.image = [UIImage imageNamed:@"chongz_right_icon"];
        [self addSubview:rightIcon];
        
        [rightIcon mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(clickBtn);
            make.right.equalTo(clickBtn).offset(-kScaleWidth(16.5));
            make.width.mas_equalTo(kScaleWidth(7));
            make.height.mas_equalTo(kScaleWidth(12.5));
        }];
    }
}

- (void)clickAction:(UIButton *)sender{
    
    NSInteger index = sender.tag - 10000;
    
    if(index < self.dataArr.count){
        NSDictionary *dic = self.dataArr[index];
        if(dic[@"tag"]){
            if(self.clickActionBlock){
                self.clickActionBlock(dic[@"tag"]);
            }
        }
    }
}

@end
