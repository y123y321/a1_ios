
#import "QYCLA_WQWRotaryBuyRaffleView.h"

@implementation QYCLA_WQWRotaryBuyRaffleView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.cin = 10;
        
        
        self.containerView.whc_Width(kScaleWidth(260)).whc_Height(kScaleWidth(260)).whc_Center(0, 0);
        self.containerTopImg.image = kIMAGEMake(kHMD("rotary_buy_tp1"));

        [self.buyBtn setTitle:@"立即购买" forState:UIControlStateNormal];
        
        UILabel *userCoinLab = [UILabel newLabByColor:kBlue2Color font:kGlobelRegularFont(12)];
        userCoinLab.text = [NSString stringWithFormat:@"%@余额：%@",kCoinName,[QYCLA_UserDefaults qyFunc_getUserModel].user_coin];
        userCoinLab.tag = 999;
        UIButton *buttt1 = [UIButton newBtnByPram:kColor(0xFFF600) font:kGlobelRegularFont(12) title:@"充值"];
        [buttt1 addTarget:self action:@selector(clickRech) forControlEvents:UIControlEventTouchUpInside];
        [self.containerView addSubview:userCoinLab];
        [self.containerView addSubview:buttt1];
        userCoinLab.whc_CenterX(-10).whc_TopSpaceToView(kScaleWidth(20), self.buyBtn);
        buttt1.whc_LeftSpaceToView(3, userCoinLab).whc_CenterYToView(0, userCoinLab);
        
    }
    return self;
}

- (void)touchBuy {
    [self endEditing:true];
    if (self.cotCoinLab.text.integerValue >[QYCLA_UserDefaults qyFunc_getUserModel].user_coin.integerValue) {
        MJWeakSelf
        [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithTitle:@"余额不足,请充值" message:@"" cancelHandler:^{
        } sureHandler:^{
            [weakSelf clickRech];
        }];
    }else{
        if (self.clickExc) {
            self.clickExc(self.qyParm_countLab.text);
        }
        [self qyFunc_hideView];
    }
}

- (void)clickRech {
    UILabel *userCoinLab = [self.containerView viewWithTag:999];
    [QYCLA_YZEGlobalTool qyFunc_gotoRechargeWithRechargeSuccessHandler:^{
        userCoinLab.text = [NSString stringWithFormat:@"%@余额：%@",kCoinName,[QYCLA_UserDefaults qyFunc_getUserModel].user_coin];
    }];

}

@end
