//
//  QYCLA_MyTixianDetailCell.m
//  QYPUCT
//
//  Created by xgy on 7/11/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_MyTixianDetailCell.h"

#import "WHC_AutoLayout.h"


@interface QYCLA_MyTixianDetailCell ()

@property (nonatomic, weak) UILabel *coinLab;
@property (nonatomic, weak) UILabel *coinLab2;
@property (nonatomic, weak) UILabel *typeLab;
@property (nonatomic, weak) UILabel *timeLab;
@property (nonatomic, weak) UILabel *acountLab;
@property (nonatomic, weak) UILabel *statusLab;


@property (nonatomic, weak) UILabel *actimeLab1;
@property (nonatomic, weak) UILabel *actimeLab2;
@property (nonatomic, weak) UILabel *reasonLab1;
@property (nonatomic, weak) UILabel *reasonLab2;


@end


static NSString * const reuseId = @"QYCLA_MyTixianDetailCell";
@implementation QYCLA_MyTixianDetailCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_MyTixianDetailCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_MyTixianDetailCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    self.backgroundColor = [UIColor clearColor];
    
    
    UIView *bgView = [UIView new];
    bgView.backgroundColor = UIColor.whiteColor;
    
    [self.contentView addSubview:bgView];
    bgView.layer.cornerRadius = 10;
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(14)];
    lab1.text = @"提现金额";
    [self.contentView addSubview:lab1];
    

    
    UILabel *lab2 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(18)];
    [self.contentView addSubview:lab2];
    self.coinLab = lab2;
    
    
    lab1.whc_TopSpace(kMargin20).whc_CenterX(0);
    lab2.whc_CenterX(0).whc_TopSpaceToView(8, lab1);
    
    
    
    UILabel *topLab = lab2;
    
    UIFont *font = kGlobelRegularFont(14);
    NSArray *arr = @[@"服务费用",@"提现类型",@"提现时间",@"处理时间",@"提现账户",@"拒绝原因",@"提现状态"];
    for (int i = 0;  i< arr.count;i++) {
        UILabel *labb = [UILabel newLabByColor:kTitleColor666 font:font];
        labb.text = arr[i];
        [self.contentView addSubview:labb];

        UILabel *labrig = [UILabel newLabByColor:kTitleColor222 font:font];
        [self.contentView addSubview:labrig];

        
        [labb mas_makeConstraints:^(MASConstraintMaker *make) {
            if(i == 0){
                make.top.mas_equalTo(topLab.mas_bottom).offset(15);
            }else{
                make.top.mas_equalTo(topLab.mas_bottom).offset(0);
            }
            make.left.offset(kMargin16 * 2);
            make.height.offset(kScaleWidth(35));
        }];
        
        
        labrig.whc_LeftSpace(kScaleWidth(110)).whc_TopSpaceEqualViewOffset(labb, kScaleWidth(7)).whc_RightSpace(kMargin16*2).whc_HeightAuto();

        
        switch (i) {
            case 0:
                self.coinLab2 = labrig;
                break;
            case 1:
                self.typeLab = labrig;
                break;
            case 2:
                self.timeLab = labrig;
                break;
            case 3:{
                self.actimeLab1 = labrig;
                self.actimeLab2 = labb;
            }
                break;
            case 4:
                self.acountLab = labrig;
                break;
            case 6:{
                labrig.numberOfLines = 0;
                self.statusLab = labrig;
            }
                break;
            case 5:{
                self.reasonLab1 = labrig;
                self.reasonLab2 = labb;
            }
                break;
            default:
                break;
        }
        topLab = labb;
    }
    
    bgView.whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16/2).whc_RightSpace(kMargin16).whc_BottomSpaceEqualViewOffset(self.statusLab, -kMargin16);
    

}


- (void)qyFunc_setCellDataWithModel:(QYCLA_MyGiftEarningTixianModel *)model{
    //    self.model = model;

    
    self.coinLab.text = [NSString stringWithFormat:@"￥%@",model.money];
    self.coinLab2.text = [NSString stringWithFormat:@"￥%@",model.service_charge];
    
    if([model.category isEqualToString:@"dot"]){
        self.typeLab.text = @"礼物收益提现";
    }else{
        self.typeLab.text = @"推广收益提现";
    }

    
    self.timeLab.text = [@(model.create_time).stringValue qyFunc_returnDateFromTimeStamp];
    
    self.acountLab.text = [NSString stringWithFormat:@"%@(%@)",model.account_category_name,model.user_realname];
    
    self.statusLab.text = model.detail;
    
    self.actimeLab1.text = self.reasonLab1.text = @"";
    if([model.status isEqualToString:@"Y"]){
        [self.actimeLab2 mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(35));
        }];
        [self.reasonLab2 mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(0);
        }];

        self.actimeLab1.text = [@(model.check_time).stringValue qyFunc_returnDateFromTimeStamp];

    }else if([model.status isEqualToString:@"N"]){
        [self.actimeLab2 mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(35));
        }];
        [self.reasonLab2 mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(kScaleWidth(35));
        }];

        self.actimeLab1.text = [@(model.check_time).stringValue qyFunc_returnDateFromTimeStamp];
        self.reasonLab1.text = model.remark;
        
    }else if ([model.status isEqualToString:@"C"]){
        [self.actimeLab2 mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(0);
        }];
        [self.reasonLab2 mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.offset(0);
        }];
        
    }

}





@end
