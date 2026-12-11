//
//  HomePageSkillCell.m
//  QYPUCT
//
//  Created by panda on 6/7/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import "HomePageSkillCell.h"

@interface HomePageSkillCell ()
@property (nonatomic,strong) UIImageView *iconImg;
@property (nonatomic,strong) QYCLA_GradientView *gradientView;

@end
@implementation HomePageSkillCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self initView];
    }
    return self;
}

-(void)initView{
    
    self.iconImg = [[UIImageView alloc] init];
    [self.contentView addSubview:self.iconImg];
    [self.iconImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    self.gradientView = [[QYCLA_GradientView alloc] init];
    self.gradientView.qyParm_gradientType = YZEGradientTypeLeftToRight;
    [self.contentView addSubview:self.gradientView];
    [self.gradientView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(30));
        make.left.right.bottom.offset(0);
    }];
    

    UILabel *titleLab = [[UILabel alloc] init];
    titleLab.text = @"去找Ta      ";
    titleLab.textColor = kWhiteColor;
    titleLab.font = kGlobelMediumFont(13);
    titleLab.textAlignment = NSTextAlignmentCenter;
    [self.gradientView addSubview:titleLab];
    [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.gradientView);
        make.height.offset(kScaleWidth(30));
    }];
    
    UIImageView *backImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"skill_back_white"]];
    [titleLab addSubview:backImg];
    [backImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(0);
        make.centerY.offset(0);
        make.width.height.offset(kScaleWidth(12));
    }];
    
    
    kCornerViewBorderRadius(self.contentView, kScaleWidth(12), 0, UIColor.clearColor);
}


-(void)setModel:(YZEHomePageBaseSkillListModel *)model{
    _model = model;
    
    [self.iconImg qyFunc_setImageWithUrl:model.skill_icon_v3];
    
    if ([model.skill_name isEqualToString:@"语聊"]) {
        self.gradientView.backgroundColor = [UIColor ls_colorWithHexString:@"000000" alpha:0.4];
    }else if ([model.skill_name isEqualToString:@"虚拟恋人"]){
        self.gradientView.backgroundColor = [UIColor ls_colorWithHexString:@"69E7FF" alpha:0.7];

    }else if ([model.skill_name isEqualToString:@"游戏"]){
        self.gradientView.backgroundColor = [UIColor ls_colorWithHexString:@"668FFF" alpha:0.7];

    }else if ([model.skill_name isEqualToString:@"点唱"]){
        self.gradientView.backgroundColor = [UIColor ls_colorWithHexString:@"FFD369" alpha:0.7];

    }else if ([model.skill_name isEqualToString:@"哄睡叫醒"]){
        self.gradientView.backgroundColor = [UIColor ls_colorWithHexString:@"FF6780" alpha:0.7];

    }else{
        self.gradientView.backgroundColor = [UIColor ls_colorWithHexString:@"ECFFCA" alpha:0.7];

    }
    
}
@end
