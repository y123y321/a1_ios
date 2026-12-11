//
//  WithdrawCollectionViewCell.m
//  QYPUCT
//
//  Created by panda on 30/12/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "WithdrawCollectionViewCell.h"

@interface WithdrawCollectionViewCell ()
@property (weak, nonatomic) IBOutlet UILabel *title;
@property (weak, nonatomic) IBOutlet UILabel *desTitle;
@property (weak, nonatomic) IBOutlet UIButton *seleteBtn;
@property (weak, nonatomic) IBOutlet UILabel *recommendLab;

@end

@implementation WithdrawCollectionViewCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    self.contentView.backgroundColor = [UIColor clearColor];
    self.backgroundColor = [UIColor clearColor];
}
-(void)setModel:(WithdrawTypesModel *)model{
    _model = model;
    
    self.title.text = model.name;
    self.desTitle.text = model.des;
    self.seleteBtn.selected = model.isSelete;
    
    if ([model.recommended isEqualToString:@"Y"]) {
        self.recommendLab.hidden = false;
    }else{
        self.recommendLab.hidden = true;
    }
}

- (IBAction)typeClick:(UIButton *)sender {
    if (self.seleteTypeClick) {
        self.seleteTypeClick();
    }
}

@end
