//
//  PatterRuleGameCollectionViewCell.m
//  QYPUCT
//
//  Created by panda on 22/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "PatterRuleGameCollectionViewCell.h"

@interface PatterRuleGameCollectionViewCell ()
@property (weak, nonatomic) IBOutlet UILabel *name;
@property (weak, nonatomic) IBOutlet UIImageView *imgBg;
@property (weak, nonatomic) IBOutlet UILabel *remark;

@end
@implementation PatterRuleGameCollectionViewCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

-(void)setModel:(QYCLA_WHPBtwCategoryModel *)model
{
    _model = model;
    self.name.text = model.intimacy_category_name;
    [self.imgBg qyFunc_setImageWithUrl:model.intimacy_category_icon_3];
    self.remark.text = model.intimacy_category_declaration;
    
}
@end
