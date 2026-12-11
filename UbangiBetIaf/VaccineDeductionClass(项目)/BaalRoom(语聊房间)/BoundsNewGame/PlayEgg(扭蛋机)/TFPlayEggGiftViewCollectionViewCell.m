//
//  TFRabbitGiftViewCollectionViewCell.m
//  QYPUCT
//
//  Created by panda on 8/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFPlayEggGiftViewCollectionViewCell.h"

@interface TFPlayEggGiftViewCollectionViewCell ()
@property (nonatomic, weak) UIImageView *qyParm_giftImageView;
@property (nonatomic, weak) UILabel *qyParm_giftName;
@end
@implementation TFPlayEggGiftViewCollectionViewCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self initView];
    }
    return self;
}

-(void)initView{
    
    self.contentView.backgroundColor = [UIColor whiteColor];
    self.contentView.layer.cornerRadius = kScaleWidth(5);
    self.contentView.layer.masksToBounds = true;
    
    UIImageView *qyParm_giftImageView = [[UIImageView alloc] init];
    qyParm_giftImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_giftImageView];
    self.qyParm_giftImageView = qyParm_giftImageView;
    [self.qyParm_giftImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(kScaleWidth(4));
        make.centerX.equalTo(self.contentView);
        make.height.width.offset(kScaleWidth(64));
    }];
    
    UILabel *qyParm_giftName = [[UILabel alloc] init];
    qyParm_giftName.textColor = [UIColor whiteColor];
    qyParm_giftName.font = kGlobelSemiboldFont(12);
    qyParm_giftName.backgroundColor = kColor(0xE88290);
    qyParm_giftName.textAlignment = NSTextAlignmentCenter;
    [self.contentView addSubview:qyParm_giftName];
    self.qyParm_giftName = qyParm_giftName;
    [self.qyParm_giftName mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.offset(0);
        make.height.offset(kScaleWidth(24));
    }];
    
  
    
 
}

-(void)setModel:(PlayEggModel *)model{
    _model = model;
    
    [self.qyParm_giftImageView showImageWithGift_id:model.user_capsule_toys_log_id qyParm_gift_name:model.user_capsule_toys_extra_name qyParm_gift_logo:model.user_capsule_toys_extra_icon];
    self.qyParm_giftName.text = [NSString stringWithFormat:@"%@ x%@", model.user_capsule_toys_extra_name,model.user_capsule_toys_extra_number];
    
}

@end
