//
//  TFRelationCollectionViewCell.m
//  QYPUCT
//
//  Created by panda on 11/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFRelationCollectionViewCell.h"
#import "QYCLA_GradientLabel.h"

@interface TFRelationCollectionViewCell ()
@property (nonatomic, strong) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, strong) QYCLA_GradientLabel *gradeLab;

@end

@implementation TFRelationCollectionViewCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.qyParm_avatarImageView = [QYCLA_BUserImageView new];
        self.qyParm_avatarImageView.layer.cornerRadius = kScaleWidth(15);
        self.qyParm_avatarImageView.layer.masksToBounds = true;
        self.qyParm_avatarImageView.layer.borderColor = kColor(0x0F0404).CGColor;
        self.qyParm_avatarImageView.layer.borderWidth = kScaleWidth(1);
        [self.contentView addSubview:self.qyParm_avatarImageView];
        [self.qyParm_avatarImageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.width.offset(kScaleWidth(30));
            make.centerX.offset(0);
            make.bottom.offset(-kScaleWidth(6));
        }];
        
    
        
        self.gradeLab = [[QYCLA_GradientLabel alloc] init];
        self.gradeLab.qyParm_gradientType = YZEGradientTypeTopToBottom;
        self.gradeLab.textAlignment = NSTextAlignmentCenter;
        self.gradeLab.font = kGlobelSemiboldFont(8);
        self.gradeLab.textColor = kColor(0xffffff);
        self.gradeLab.layer.cornerRadius = kScaleWidth(6);
        self.gradeLab.layer.masksToBounds = true;
        self.gradeLab.layer.borderColor = kColor(0xFF9937).CGColor;
        self.gradeLab.layer.borderWidth = kScaleWidth(0.5);
        
        [self addSubview:self.gradeLab];
        [self.gradeLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(12));
            make.left.right.equalTo(self.qyParm_avatarImageView);
            make.bottom.equalTo(self.contentView).offset(-kScaleWidth(2));
        }];
        
    }
    return self;
}
-(void)setModel:(UserIntimacys *)model{
    _model = model;
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
    self.gradeLab.text = [NSString stringWithFormat:@"LV.%@",model.user_level];
    
    UIColor *color = [UIColor colorWithHex:model.intimacy_category_bg_color];
    UIColor *textColor = [UIColor colorWithHex:model.intimacy_category_text_color];
    self.gradeLab.textColor = textColor;
    self.gradeLab.qyParm_gradientColorArrays = @[color, color];
    self.gradeLab.layer.borderColor = textColor.CGColor;
}
@end
