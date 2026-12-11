//
//  SaleRelationCollectionViewCell.m
//  QYPUCT
//
//  Created by panda on 2/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "SaleRelationCollectionViewCell.h"

@interface SaleRelationCollectionViewCell ()
@property (nonatomic,strong) UILabel * relationLab;

@end

@implementation SaleRelationCollectionViewCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self.contentView addSubview:self.relationLab];
    
        [self.relationLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self.contentView);
            make.height.offset(kScaleWidth(28));
            make.centerY.offset(0);
        }];
    }
    return self;
}


-(void)setCategoryModel:(IntimacyCategorys *)categoryModel{
    _categoryModel = categoryModel;
    
 
   

    
    if (categoryModel.disable) {
        self.relationLab.backgroundColor = kColor(0x504C4B);
        self.relationLab.textColor = kColor(0x6B6B6B);
        self.relationLab.layer.borderColor = kColor(0x6B6B6B).CGColor;

    }else{
        
        if (categoryModel.seleted){
            self.relationLab.backgroundColor = [UIColor clearColor];
            self.relationLab.textColor = kColor(0xffffff);
            self.relationLab.layer.borderColor = kColor(0xFF9937).CGColor;
            
        }else{
            self.relationLab.backgroundColor = kRGBColor(0xFFFFFF, 0.5);
            self.relationLab.textColor = kColor(0xD6D6D6);
            self.relationLab.layer.borderColor = kColor(0xAEAEAE).CGColor;

        }
    }
    
    
    self.relationLab.text = categoryModel.intimacy_category_name;
    
}
-(void)setDayModel:(IntimacyDays *)dayModel{
    _dayModel = dayModel;
    
 
    if (dayModel.seleted){
        self.relationLab.backgroundColor = [UIColor clearColor];
        self.relationLab.textColor = kColor(0xffffff);
        self.relationLab.layer.borderColor = kColor(0xFF9937).CGColor;
    }else{
        self.relationLab.backgroundColor = kRGBColor(0xFFFFFF, 0.5);
        self.relationLab.textColor = kColor(0xD6D6D6);
        self.relationLab.layer.borderColor = kColor(0xAEAEAE).CGColor;
    }
    self.relationLab.text = dayModel.days;
}


-(UILabel *)relationLab{
    if (!_relationLab){
        _relationLab = [[UILabel alloc] init];
        _relationLab.font = kGlobelMediumFont(13);
        _relationLab.textColor = kWhiteColor;
        _relationLab.backgroundColor = kRGBColor(0xFFFFFF, 0.5);
        _relationLab.layer.cornerRadius = kScaleWidth(5);
        _relationLab.layer.masksToBounds = true;
        _relationLab.layer.borderWidth = kScaleWidth(0.5);
        _relationLab.textAlignment = NSTextAlignmentCenter;
    }
    return _relationLab;
}
@end
