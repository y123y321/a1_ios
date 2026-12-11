//
//  TFBtwIconCollectionViewCell.m
//  QYPUCT
//
//  Created by panda on 12/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFBtwIconCollectionViewCell.h"

@interface TFBtwIconCollectionViewCell ()
@property (nonatomic,strong) UIImageView *iconImg;
@end

@implementation TFBtwIconCollectionViewCell
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.contentView.backgroundColor = [UIColor clearColor];
        
        self.iconImg = [[UIImageView alloc] init];
        [self.contentView addSubview:self.iconImg];
        [self.iconImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.offset(0);
            make.width.offset(kScaleWidth(56));
            make.height.offset(kScaleWidth(18));
        }];
        
        
    }
    return self;
}
-(void)setModel:(LeveLModel *)model{
    _model = model;
    [self.iconImg qyFunc_setImageWithUrl:model.icon];
}
@end
