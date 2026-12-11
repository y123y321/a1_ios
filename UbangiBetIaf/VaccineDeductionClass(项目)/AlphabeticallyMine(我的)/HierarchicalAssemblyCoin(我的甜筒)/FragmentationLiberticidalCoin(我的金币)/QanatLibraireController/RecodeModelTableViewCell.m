//
//  RecodeModelTableViewCell.m
//  QYPUCT
//
//  Created by panda on 26/7/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "RecodeModelTableViewCell.h"

@interface RecodeModelTableViewCell ()
@property (weak, nonatomic) IBOutlet UILabel *consume;
@property (weak, nonatomic) IBOutlet UILabel *serviceCharge;
@property (weak, nonatomic) IBOutlet UILabel *category;
@property (weak, nonatomic) IBOutlet UILabel *creatDate;
@property (weak, nonatomic) IBOutlet UILabel *checkTime;
@property (weak, nonatomic) IBOutlet UILabel *checkTimeTitle;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *checkLayoutHeight;

@property (weak, nonatomic) IBOutlet UILabel *account;
@property (weak, nonatomic) IBOutlet UILabel *detail;
@property (weak, nonatomic) IBOutlet UILabel *remark;
@property (weak, nonatomic) IBOutlet UILabel *remarkLab;


@end

@implementation RecodeModelTableViewCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

-(void)setModel:(RecodeModel *)model{
    _model = model;
    
    
    CGFloat consume = model.consume.floatValue - model.service_charge.floatValue;
    self.consume.text = [NSString stringWithFormat:@"￥%.2lf",consume];
    self.serviceCharge.text = [NSString stringWithFormat:@"￥%@",model.service_charge];
    if([model.category isEqualToString:@"dot"]){
        self.category.text = @"礼物收益提现";
    }else{
        self.category.text = @"推广收益提现";
    }
    self.creatDate.text = [NSDate dateStrFromCstampTime:model.create_time.intValue withDateFormat:@"yyyy-MM-dd HH:mm:ss"];
    
    if ([model.check_time isEqualToString:model.create_time]) {
        self.checkTime.text = @"";
        self.checkTimeTitle.text = @"";
        self.checkLayoutHeight.constant = 0;
    }else{
        self.checkTime.text = [NSDate dateStrFromCstampTime:model.check_time.intValue withDateFormat:@"yyyy-MM-dd HH:mm:ss"];
        self.checkTimeTitle.text = @"处理时间";
        self.checkLayoutHeight.constant = 20;
    }
    
    if ([model.account_category isEqualToString:@"bank"]) {
        self.account.text = [NSString stringWithFormat:@"%@(%@)",model.account_category_name,model.cardNo];
    }else{
        self.account.text = [NSString stringWithFormat:@"%@(%@)",model.account_category_name,model.user_realname];
    }
    self.detail.text = model.detail;
    if ([NSString isBlankString:model.remark]) {
        self.remark.text = @"";
        self.remarkLab.text = @"";
    }else{
        self.remark.text = model.remark;
        self.remarkLab.text = @"拒绝原因";
    }
}
@end
