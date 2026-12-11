
#import "QYCLA_WQWRotaryExcGiftView.h"


@interface QYCLA_WQWRotaryExcGiftView()

@end

@implementation QYCLA_WQWRotaryExcGiftView

- (instancetype)initExc:(BOOL)isGift{
    self = [super initWithFrame:CGRectMake(0, 0, kWidth, kHeight)];
    if (self) {
        [self qyFunc_setupUI2:isGift];
        self.cin = 1;
    }
    return self;

}

- (void)qyFunc_setupUI2:(BOOL)isGift {
    self.containerView.whc_Width(kScaleWidth(260)).whc_Height(kScaleWidth(260)).whc_Center(0, 0);
    self.containerTopImg.image = kIMAGEMake(isGift?kHMD("rotary_buy_tp2"):kHMD("rotary_buy_tp3"));

    self.containerLeftLab.text = @"碎片";
    
    self.cotCoinImg.image = kIMAGEMake(isGift?kHMD("rot_suip1"):kHMD("rot_suip2"));

    

}

- (void)setExcBlock:(void (^)(void))yue :(NSString *)coin{
    UILabel *userCoinLab = [UILabel newLabByColor:kBlue2Color font:kGlobelRegularFont(12)];
    userCoinLab.text = [NSString stringWithFormat:@"礼物碎片余额：%@",coin];
    userCoinLab.tag = 999;
    UIButton *buttt1 = [UIButton newBtnByPram:kColor(0xFFF600) font:kGlobelRegularFont(12) title:@"去抽奖"];
    [buttt1 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [self endEditing:true];
        [self qyFunc_hideView];
        if (yue) {
            yue();
        }
    }];
    [self.containerView addSubview:userCoinLab];
    [self.containerView addSubview:buttt1];
    userCoinLab.whc_CenterX(-15).whc_TopSpaceToView(kScaleWidth(20), self.buyBtn);
    buttt1.whc_LeftSpaceToView(3, userCoinLab).whc_CenterYToView(0, userCoinLab);
}


- (void)touchBuy {
    [self endEditing:true];
    if (self.clickExc) {
        self.clickExc(self.qyParm_countLab.text);
    }
    [self qyFunc_hideView];
}


@end
