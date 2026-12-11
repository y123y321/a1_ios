//
//  MyCointHeadView.m
//  QYPUCT
//
//  Created by panda on 11/5/2025.
//  Copyright © 2025 xuegao. All rights reserved.
//

#import "MyCointHeadView.h"
#import "QYCLA_CommonProblemController.h"

@interface MyCointHeadView ()

@property (nonatomic, strong) UILabel *title;


@property (nonatomic, strong) UIButton *customerBtn;

//提现按钮
@property (nonatomic, weak) UIButton *showMoneyBtn;
@end

@implementation MyCointHeadView

-(void)awakeFromNib{
    [super awakeFromNib];
    
    UIImageView *showMoneyBtnImg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("right_new"))];
    [self.showMoneyBtn addSubview:showMoneyBtnImg];
    [showMoneyBtnImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.right.offset(0);
        make.width.mas_equalTo(kScaleWidth(12));
        make.height.mas_equalTo(kScaleWidth(12));
    }];
}



-(void)reafreshTitleType:(NSString *)type section:(NSInteger)section{
    
    self.customerBtn.hidden = true;
    self.showMoneyBtn.hidden = true;
    
    if ([type isEqualToString:@"coint"]) {
        if (section ==0) {
            self.title.text = @"充值方式";
        }else{
            self.title.text = @"充值钻石";
        }
    }else if ([type isEqualToString:@"dot"]) {
        if (section ==0) {
            
            if ((![[QYCLA_UserDefaults qyFunc_getUserModel].user_organization_id isEqualToString:@"0"]) || [[QYCLA_UserDefaults qyFunc_getUserModel].anchor_status isEqualToString:@"Y"]) {
                self.showMoneyBtn.hidden = false;
            }else{
                self.showMoneyBtn.hidden = true;
            }
            
            self.title.text = @"兑换钻石";
        }else{
            self.title.text = @"自定义兑换钻石";
        }
    }
}

- (UILabel *)title{
    if (!_title) {
        _title = [[UILabel alloc] init];
        _title.text = @"充值方式";
        _title.textColor = kColor(0x333333);
        _title.font = kGlobelSemiboldFont(16);
        [self addSubview:_title];
        [_title mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.offset(0);
            make.left.offset(kScaleWidth(0));
        }];
    }
    return _title;
}

- (UIButton *)customerBtn{
    if (!_customerBtn) {
        _customerBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_customerBtn setImage:[UIImage imageNamed:@"custom_money"] forState:UIControlStateNormal];
        [_customerBtn addTarget:self action:@selector(pushCustomerVC) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:_customerBtn];
        [_customerBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.title);
            make.width.offset(kScaleWidth(90));
            make.height.offset(kScaleWidth(30));
            make.right.offset(0);
        }];
    }
    return _customerBtn;
}
-(void)pushCustomerVC{
  
    QYCLA_CommonProblemController *vc = [[QYCLA_CommonProblemController alloc] init];
//    vc.type = @"money";
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc animated:YES];
}

- (UIButton *)showMoneyBtn{
    if (!_showMoneyBtn) {
        _showMoneyBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_showMoneyBtn setTitle:@"提现" forState:UIControlStateNormal];
        [_showMoneyBtn setTitleColor:kColor(0x9595A3) forState:UIControlStateNormal];
        _showMoneyBtn.titleLabel.font = kGlobelMediumFont(12);
        [_showMoneyBtn addTarget:self action:@selector(pushToVC) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:_showMoneyBtn];
        [_showMoneyBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.title);
            make.width.offset(kScaleWidth(70));
            make.height.offset(kScaleWidth(30));
            make.right.offset(-kScaleWidth(4));
        }];

       
    }
    return _showMoneyBtn;
}
-(void)pushToVC{
    
    NSString *coint = [QYCLA_UserDefaults qyFunc_getUserModel].user_dot;
    if (self.qyParm_pushHandler){
        self.qyParm_pushHandler(coint);
    }
}


@end
