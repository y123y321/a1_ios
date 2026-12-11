//
//  AccountTableViewCell.m
//  QYPUCT
//
//  Created by panda on 9/9/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "AccountTableViewCell.h"


@interface AccountTableViewCell ()
@property (weak, nonatomic) IBOutlet UIImageView *avatar;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *phone;
@property (weak, nonatomic) IBOutlet UIView *accountBg;
@property (weak, nonatomic) IBOutlet UIButton *deleteBtn;
@property (weak, nonatomic) IBOutlet UIView *dot;
@property (weak, nonatomic) IBOutlet UILabel *currentLab;

@end

@implementation AccountTableViewCell


-(void)awakeFromNib{
    [super awakeFromNib];
    self.nameLab.font = kGlobelMediumFont(15);
    self.phone.font = kGlobelMediumFont(12);
    
    self.currentLab.font = kGlobelMediumFont(12);
}

-(void)setModel:(QYCLA_UserModel *)model{
    _model = model;
    
    [self.avatar qyFunc_setImageUserWithUrl:model.user_avatar];
    self.nameLab.text = model.user_nickname;
    self.phone.text = model.user_phone;
    
    if (model.selete){
        self.accountBg.backgroundColor = kColor(0x3D78FF);
        self.nameLab.textColor = kWhiteColor;
        self.phone.textColor = kWhiteColor;
        self.dot.hidden = false;
        self.currentLab.hidden = false;
    }else{
        self.accountBg.backgroundColor = kColor(0xF4F5FA);
        self.nameLab.textColor = kColor(0x0B0B0B);
        self.phone.textColor = kColor(0x909090);
        self.dot.hidden = true;
        self.currentLab.hidden = true;
    }
    
    if (model.isDelete){
        self.deleteBtn.hidden = false;
    }else{
        self.deleteBtn.hidden = true;
    }
    
}
- (IBAction)deleteClick:(id)sender {
    if (self.deleteClick){
        self.deleteClick();
    }
}

@end

