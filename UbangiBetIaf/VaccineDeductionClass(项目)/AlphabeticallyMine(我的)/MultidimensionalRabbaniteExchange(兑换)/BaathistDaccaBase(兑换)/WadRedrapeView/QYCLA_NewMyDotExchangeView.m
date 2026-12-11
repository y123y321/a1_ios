//
//  QYCLA_NewMyDotExchangeView.m
//  QYPUCT
//
//  Created by mac on 2023/10/15.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_NewMyDotExchangeView.h"
#import "ShowMoneyViewController.h"

@interface QYCLA_NewMyDotExchangeView ()

@property (nonatomic, weak) UIImageView *qyParm_containerImageView;
@property (nonatomic, weak) UIImageView *coinImg;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UILabel *qyParm_earningLabel;
@property (nonatomic, weak) UILabel *qyParm_exchangeTitleLabel;

@property (nonatomic, weak) UILabel *exchangeTitleLab;
@property (nonatomic, weak) UILabel *exchangeRecordLab;


@property (nonatomic, weak) UIButton *showMoneyBtn;
@property (nonatomic, copy) NSString *earning;

@end

@implementation QYCLA_NewMyDotExchangeView

- (void)setIsGetCoin:(BOOL)isGetCoin{
    _isGetCoin = isGetCoin;
    
    if(isGetCoin){
        self.qyParm_containerImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_get_header_bg")];
        self.titleLabel.text = [NSString stringWithFormat:@"当前%@", kCoinName];
        self.coinImg.image = [QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")];
        self.exchangeTitleLab.text = @"充值方式";
        self.exchangeRecordLab.text = @"温馨提示：充值前请确认您已满18周岁哦~";
        self.showMoneyBtn.hidden = false;
        [self.showMoneyBtn setTitle:@"去兑换 >" forState:UIControlStateNormal];
        
    }else{
        if ((![[QYCLA_UserDefaults qyFunc_getUserModel].user_organization_id isEqualToString:@"0"]) || [[QYCLA_UserDefaults qyFunc_getUserModel].anchor_status isEqualToString:@"Y"]) {
            self.showMoneyBtn.hidden = false;
        }else{
            self.showMoneyBtn.hidden = true;
        }

    }
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self qyFunc_setUpView];
        
    
        
    }
    return self;
}


- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_containerImageView = [[UIImageView alloc] init];
    qyParm_containerImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("dot_exchange_header_bg")];

    [self addSubview:qyParm_containerImageView];
    self.qyParm_containerImageView = qyParm_containerImageView;
    
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textColor = kColor(0xFFFFFF);
    titleLabel.font = kGlobelRegularFont(14);
    titleLabel.text = [NSString stringWithFormat:@"当前%@", kDotName];
//    titleLabel.textAlignment = NSTextAlignmentCenter;
    [qyParm_containerImageView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    UIImageView *coinImg = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("coin_dot")]];
    [qyParm_containerImageView addSubview:coinImg];
    self.coinImg = coinImg;
    
    UILabel *qyParm_earningLabel = [[UILabel alloc] init];
    qyParm_earningLabel.textColor = kColor(0xFFFFFF);
    qyParm_earningLabel.font = kGlobelMediumFont(40);
    [qyParm_containerImageView addSubview:qyParm_earningLabel];
    self.qyParm_earningLabel = qyParm_earningLabel;
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = 0;
    CGFloat containerViewW = self.width;
    CGFloat containerViewH = kScaleWidth(232.5);
    self.qyParm_containerImageView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
   
    CGFloat titleLabelH = kScaleWidth(20);
    CGFloat margin = kScaleWidth(6.5);
    CGFloat earningLabelH = kScaleWidth(48.5);
    CGFloat bottom = kScaleWidth(39.5);
    
    CGFloat titleLabelX = kScaleWidth(30);
    CGFloat titleLabelY = containerViewH - (titleLabelH + margin + earningLabelH + bottom);
    CGFloat titleLabelW = containerViewW - titleLabelX * 2;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat coinImgH = kScaleWidth(21);
    CGFloat coinImgY = containerViewH - (coinImgH + kScaleWidth(46.5));
    self.coinImg.frame = CGRectMake(titleLabelX, coinImgY, coinImgH, coinImgH);
    
    CGFloat earningLabelX = kScaleWidth(59);
    CGFloat earningLabelY = self.titleLabel.bottom + margin;
    CGFloat earningLabelW = containerViewW - earningLabelX * 2;
    self.qyParm_earningLabel.frame = CGRectMake(earningLabelX, earningLabelY, earningLabelW, earningLabelH);
    
    
    //提现的按钮
    UIButton *showMoneyBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [showMoneyBtn setTitle:@"提现 >" forState:UIControlStateNormal];
    [showMoneyBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    showMoneyBtn.titleLabel.textAlignment = NSTextAlignmentLeft;
    showMoneyBtn.titleLabel.font = kGlobelMediumFont(14);
    [showMoneyBtn addTarget:self action:@selector(pushToVC) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:showMoneyBtn];
    
    [showMoneyBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.qyParm_earningLabel.mas_bottom);
        make.left.mas_equalTo(self.coinImg);
        make.width.mas_equalTo(kScaleWidth(60));
        make.height.mas_equalTo(kScaleWidth(30));
    }];
    self.showMoneyBtn = showMoneyBtn;
    
    UILabel *exchangeTitleLab = [[UILabel alloc] init];
    exchangeTitleLab.textColor = kColor(0x2B273A);
    exchangeTitleLab.font = kGlobelMediumFont(17);
    exchangeTitleLab.text = [NSString stringWithFormat:@"%@兑换%@",kDotName,kCoinName];
//    titleLabel.textAlignment = NSTextAlignmentCenter;
    [self addSubview:exchangeTitleLab];
    self.exchangeTitleLab = exchangeTitleLab;
    [self.exchangeTitleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self).offset(kScaleWidth(15));
        make.top.equalTo(self).offset(containerViewH);
        make.height.mas_equalTo(kScaleWidth(54));
    }];
    
    
    UILabel *exchangeRecordLab = [[UILabel alloc] init];
    exchangeRecordLab.textColor = kColor(0xACACAC);
    exchangeRecordLab.font = kGlobelRegularFont(13);
    exchangeRecordLab.textAlignment = NSTextAlignmentRight;
    exchangeRecordLab.text = @"兑换记录 >";
    [self addSubview:exchangeRecordLab];
    self.exchangeRecordLab = exchangeRecordLab;
    
    [self.exchangeRecordLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self).offset(-kScaleWidth(15));
        make.centerY.equalTo(exchangeTitleLab);
        make.height.mas_equalTo(kScaleWidth(18.5));
    }];
    
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    [btn addTarget:self action:@selector(recordBtnClick) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:btn];
    
    [btn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self).offset(-kScaleWidth(10));
        make.left.equalTo(self.exchangeRecordLab).offset(-kScaleWidth(22));
        make.centerY.equalTo(exchangeTitleLab);
        make.height.mas_equalTo(kScaleWidth(54));
    }];
}

-(void)pushToVC{
    if (self.qyParm_pushHandler){
        self.qyParm_pushHandler(self.earning);
    }
}

- (void)recordBtnClick{
    if(self.qyParm_toRecordHandler){
        self.qyParm_toRecordHandler();
    }
}

- (void)qyFunc_updateShareEarningWithEarning:(NSString *)earning {

    if (self.isGetCoin) {
        self.qyParm_earningLabel.text = [NSString stringWithFormat:@"%.0f",floor([earning doubleValue])];
        self.earning =[NSString stringWithFormat:@"%.0f",floor([earning doubleValue])];
    }else{
        self.qyParm_earningLabel.text = [NSString stringWithFormat:@"%.2f",[earning doubleValue]];
        self.earning = [NSString stringWithFormat:@"%.2f",[earning doubleValue]];
    }
}

@end
