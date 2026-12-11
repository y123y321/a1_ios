//
//  TFDiamondPayCollectionViewCell.m
//  QYPUCT
//
//  Created by panda on 7/5/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import "TFDiamondPayCollectionViewCell.h"
#import "QYCLA_GradientView.h"

@interface TFDiamondPayCollectionViewCell ()

@property (nonatomic, strong) UIImageView * iconImg;
@property (nonatomic, strong) UILabel * title;
@property (nonatomic, strong) UIButton * selectedBtn;

@property (nonatomic, strong) QYCLA_GradientView *colorViewBg;
@property (nonatomic, strong) UIView *colorView;
@end

@implementation TFDiamondPayCollectionViewCell
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self initView];
    }
    return self;
}

- (void)initView {
    
    self.colorViewBg = [[QYCLA_GradientView alloc] init];
    self.colorViewBg.qyParm_gradientType = YZEGradientTypeLeftTopToRightBottom;
    self.colorViewBg.qyParm_gradientColorArrays = @[@"0xffffff",@"0xffffff"];
    self.colorViewBg.layer.masksToBounds = YES;
    self.colorViewBg.layer.cornerRadius = kScaleWidth(8);
    [self.contentView addSubview: self.colorViewBg];
    [self.colorViewBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    self.colorView = [[UIView alloc] init];
    self.colorView.layer.masksToBounds = YES;
    self.colorView.layer.cornerRadius = kScaleWidth(8);
    self.colorView.backgroundColor = kWhiteColor;
    [self.colorViewBg addSubview:self.colorView];
    [self.colorView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(1));
        make.right.offset(-kScaleWidth(1));
        make.top.offset(kScaleWidth(1));
        make.bottom.offset(-kScaleWidth(1));
    }];
    
    UIImageView *iconImg = [[UIImageView alloc] init];
    iconImg.contentMode = UIViewContentModeScaleAspectFit;
    [self.colorViewBg addSubview:iconImg];
    [iconImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.left.offset(kScaleWidth(11));
        make.width.height.offset(kScaleWidth(22));
    }];
    self.iconImg = iconImg;
    
    
    UIButton *selectedBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [selectedBtn setImage:[UIImage imageNamed:@"my_coin_check_normal"] forState:UIControlStateNormal];
    [selectedBtn setImage:[UIImage imageNamed:@"my_coin_check_select"] forState:UIControlStateSelected];
    selectedBtn.userInteractionEnabled = NO;
    [self.colorViewBg addSubview:selectedBtn];
    [selectedBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.right.offset(-kScaleWidth(10));
        make.width.offset(kScaleWidth(19));
        make.height.offset(kScaleWidth(19));
    }];

    self.selectedBtn = selectedBtn;
    
    
    self.title = [[UILabel alloc] init];
    self.title.text = @"";
    self.title.textColor = kColor(0x333333);
    self.title.font = kGlobelMediumFont(14);
    [self.colorViewBg addSubview:self.title];
    [self.title mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(iconImg.mas_right).offset(kScaleWidth(7));
        make.top.bottom.offset(0);
    }];
}


-(void)setModel:(YZEPayWayListModel *)model{
    
    self.title.text = model.way_name;
    [self.iconImg qyFunc_setImageWithUrl:model.icon];

    if (!model.isDefault) {
        self.selectedBtn.selected = false;
        self.colorView.backgroundColor = kColor(0xffffff);
        self.colorViewBg.qyParm_gradientColorArrays = @[kColor(0xffffff),kColor(0xffffff)];
    }else{
        self.selectedBtn.selected = true;
        self.colorView.backgroundColor = kColor(0xF8F8F8);
        self.colorViewBg.qyParm_gradientColorArrays = @[kColor(0x687EFE),kColor(0x2EB4E4)];
    
    }
    [self.colorViewBg setNeedsDisplay];
}
@end
