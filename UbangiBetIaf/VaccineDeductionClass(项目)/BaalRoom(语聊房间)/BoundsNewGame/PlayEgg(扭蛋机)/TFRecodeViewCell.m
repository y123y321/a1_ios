//
//  TFRecodeViewCell.m
//  QYPUCT
//
//  Created by panda on 20/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFRecodeViewCell.h"

@interface TFRecodeViewCell ()
@property (nonatomic, weak) UIImageView *qyParm_giftImageView;
@property (nonatomic, weak) UILabel *qyParm_giftName;
@end

@implementation TFRecodeViewCell

-(instancetype)initWithFrame:(CGRect)frame{
    if (self = [super initWithFrame:frame]) {
        [self initView];

    }
    return self;
}

-(void)initView{
    
    
    UIImageView *qyParm_giftImageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"playegg_cell_recode_bg"]];
    qyParm_giftImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_giftImageView];
    self.qyParm_giftImageView = qyParm_giftImageView;
    [self.qyParm_giftImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.centerX.equalTo(self.contentView);
        make.height.width.offset(kScaleWidth(45));
    }];
    
    UILabel *qyParm_giftName = [[UILabel alloc] init];
    qyParm_giftName.textColor = kColor(0xC15D6A);
    qyParm_giftName.font = kGlobelSemiboldFont(10);
    qyParm_giftName.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:qyParm_giftName];
    self.qyParm_giftName = qyParm_giftName;
    [self.qyParm_giftName mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.offset(0);
        make.height.offset(kScaleWidth(20));
        make.top.equalTo(qyParm_giftImageView.mas_bottom);
    }];
}

-(void)setModel:(CapsuleToysStartResult *)model{
    _model = model;
    
    [self.qyParm_giftImageView qyFunc_setImageWithUrl:model.user_capsule_toys_extra_icon placeholder:[UIImage imageNamed:@"playegg_cell_recode_bg"]];
    
    self.qyParm_giftName.text = [NSString stringWithFormat:@"%@ x%@", model.user_capsule_toys_extra_name,model.user_capsule_toys_extra_number];
}
@end
