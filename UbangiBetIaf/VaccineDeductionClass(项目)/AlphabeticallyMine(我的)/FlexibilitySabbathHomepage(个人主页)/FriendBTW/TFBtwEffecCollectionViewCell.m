//
//  TFBtwEffecCollectionViewCell.m
//  QYPUCT
//
//  Created by panda on 12/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFBtwEffecCollectionViewCell.h"

@interface TFBtwEffecCollectionViewCell ()
@property (nonatomic,strong) UIImageView *iconImg;
@property (nonatomic,strong) UILabel *name;
@property (nonatomic,strong) UILabel *relation;
@end

@implementation TFBtwEffecCollectionViewCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.contentView.backgroundColor = [UIColor clearColor];
        
        self.iconImg = [[UIImageView alloc] init];
        [self.contentView addSubview:self.iconImg];
        [self.iconImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.height.offset(kScaleWidth(56));
            make.top.offset(4);
            make.centerX.offset(0);
        }];
        
        self.name = [UILabel newLabByColor:kColor(0xffffff) font:kGlobelMediumFont(11)];
        self.name.text = @"进场特效名称";
        [self.contentView addSubview:self.name];
        [self.name mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(18));
            make.top.equalTo(self.iconImg.mas_bottom).offset(kScaleWidth(2));
            make.centerX.offset(0);
        }];
        
        self.relation = [UILabel newLabByColor:kColor(0x8C7255) font:kGlobelRegularFont(11)];
        self.relation.text = @"(情侣Lv.5)";
        [self.contentView addSubview:self.relation];
        [self.relation mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(18));
            make.top.equalTo(self.name.mas_bottom);
            make.centerX.offset(0);
        }];
    }
    return self;
}

-(void)initWithCateModel:(IntimacyCategoryModel *)cateModel model:(OrnamentsModel *)model{
    
    [self.iconImg qyFunc_setImageWithUrl:model.ornament_static_img];
    self.name.text = model.ornament_name;
    self.relation.text = [NSString stringWithFormat:@"(%@Lv.%@)",cateModel.intimacy_category_name,model.level];
}


@end
