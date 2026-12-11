//
//  QYCLA_PatterRelationCell.m
//  QYPUCT
//
//  Created by panda on 20/8/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "QYCLA_PatterRelationCell.h"

@interface QYCLA_PatterRelationCell ()
@property (weak, nonatomic) IBOutlet UILabel *name;

@end
@implementation QYCLA_PatterRelationCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    self.name.font = kGlobelMediumFont(13);
    self.name.layer.borderWidth = kScaleWidth(0.5);
    self.name.layer.masksToBounds = true;
    self.name.layer.cornerRadius = kScaleWidth(5);
}

-(void)setModel:(PatterCategory *)model{
    _model = model;
    
    if (model.selete){
        self.name.layer.borderColor = kColor(0xFF9937).CGColor;
    }else{
        self.name.layer.borderColor = kColor(0x292676).CGColor;
    }
    
    if ([model.intimacy_category_id isEqualToString:@"0"]){
        self.name.text = model.intimacy_category_name;
    }else{
        self.name.text = [NSString stringWithFormat:@"%@%@天",model.intimacy_category_name,self.day];
    }
    
}


@end
