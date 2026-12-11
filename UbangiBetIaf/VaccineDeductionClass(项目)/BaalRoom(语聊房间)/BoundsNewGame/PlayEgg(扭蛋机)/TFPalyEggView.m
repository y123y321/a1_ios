//
//  TFRabbitView.m
//  QYPUCT
//
//  Created by panda on 7/11/2024.
//  Copyright © 2024 xuegao. All rights reserved.
//

#import "TFPalyEggView.h"
#import "QYCLA_SVGPas.h"
#import "TFPlayEggRecodeView.h"
#import "TFPlayEggRuleView.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_BaseGiftDetailModel.h"
#import "TFPlayEggGiftView.h"
#import "PlayEggModel.h"
#import "TFPlayEggGiftView.h"


@interface TFPalyEggView ()<UIGestureRecognizerDelegate,SVGAPlayerDelegate>

@property (nonatomic, strong) UIImageView *imageBg;
@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, strong) SVGAVideoEntity *qyParm_waitItem;

@property (nonatomic, strong) UIButton * luckbtn;
@property (nonatomic, strong) UIButton * miningBtn;

@property (nonatomic, strong) NSArray *qyParm_giftArray;
@property (nonatomic, copy) NSString *category;
@property(nonatomic, copy) NSString *room_id;
@property (nonatomic, assign) BOOL qyParm_isHitingEgg;


@property (nonatomic, strong) YYLabel * oneCount;
@property (nonatomic, strong) YYLabel * tenCount;
@property (nonatomic, strong) YYLabel * thirtyCount;

@property (nonatomic, copy) NSString *singleCouponCoinM;
@property (nonatomic, copy) NSString *singleCouponCoinS;

@property (nonatomic, strong) YYLabel * priceLab;

@property (nonatomic, copy) NSString *rule_url;



@end

@implementation TFPalyEggView


- (instancetype)initWithFrame:(CGRect)frame roomId:(NSString *)roomId{
    
    if (self = [super initWithFrame:frame]) {
        self.room_id = roomId;
        self.qyParm_giftArray = [NSArray array];
        self.category = @"S";
        [self qyFunc_setUpView];
        [self qyFunc_showView];
        [self qyFunc_addGesture];
        [self requestData];
    }
    return self;
}
- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    if (self.qyParm_isHitingEgg) {
        return NO;
    }
    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    return YES;
}


-(void)requestData{
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.room_id;
    
    kWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/capsule_toys/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];
        
        weakSelf.singleCouponCoinM = [NSString stringWithFormat:@"%@",data[@"singleCouponCoinM"]];
        weakSelf.singleCouponCoinS = [NSString stringWithFormat:@"%@",data[@"singleCouponCoinS"]];
        
        NSString *price = [NSString stringWithFormat:@"%@",data[@"oUserStatProfile"][@"user_coin"]];

        weakSelf.category = @"S";
        NSInteger count = weakSelf.singleCouponCoinS.integerValue;
        weakSelf.oneCount.attributedText = [weakSelf cointPrice:count];
        weakSelf.tenCount.attributedText = [weakSelf cointPrice:count * 10];
        weakSelf.thirtyCount.attributedText = [weakSelf cointPrice:count * 30];
        
        weakSelf.priceLab.attributedText = [weakSelf cointAllPrice:price.integerValue];

        weakSelf.rule_url = [NSString stringWithFormat:@"%@",data[@"rule_url"]];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
}
#pragma mark 懒加载
-(UIView *)containerView{
    if (!_containerView) {
        CGFloat height = kScaleWidth(475) + kScaleWidth(70);
        _containerView = [[UIView alloc] initWithFrame:CGRectMake(0,kHeight, kWidth, height)];
        _containerView.backgroundColor = [UIColor clearColor];
        [self addSubview:self.containerView];
    }
    return _containerView;
}

-(SVGAPlayer *)player{
    if (!_player) {
        _player = [[SVGAPlayer alloc] initWithFrame:CGRectZero];
        _player.userInteractionEnabled = false;
        _player.contentMode = UIViewContentModeScaleToFill;
        _player.loops = 1;
        _player.delegate= self;
        _player.clearsAfterStop = true;
    }
    return _player;
}
-(void)qyFunc_setUpView{

    self.imageBg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"play_egg_bg"]];
    self.imageBg.contentMode = UIViewContentModeScaleToFill;

    [self.containerView addSubview:self.imageBg];
    [self.imageBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(475));
        make.left.right.bottom.equalTo(self.containerView);
    }];
    
    
    [self.containerView addSubview:self.player];
    [self.player mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(475));
        make.left.right.bottom.equalTo(self.containerView);
    }];
    
    
    UIImageView *titleimageBg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"playegg_title_bg"]];
    [self.containerView addSubview:titleimageBg];
    [titleimageBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.containerView);
        make.height.offset(kScaleWidth(140));
        make.width.offset(kScaleWidth(332));
        make.centerX.offset(0);
    }];
    
    
    UIButton *recodeBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [recodeBtn setImage:[UIImage imageNamed:@"playegg_recode"] forState:UIControlStateNormal];
    [self.containerView addSubview:recodeBtn];
    [recodeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(titleimageBg).offset(kScaleWidth(10));
        make.left.equalTo(titleimageBg);
    }];

    
    UIButton *ruleBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    [ruleBtn setImage:[UIImage imageNamed:@"playegg_rule"] forState:UIControlStateNormal];
    [self.containerView addSubview:ruleBtn];
    [ruleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(recodeBtn);
        make.right.equalTo(titleimageBg).offset(kScaleWidth(15));
    }];
    
    
    
    UIView *centerView = [[UIView alloc] init];
    [self.containerView addSubview:centerView];
    [centerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(32));
        make.width.offset(kScaleWidth(220));
        make.centerX.equalTo(self.containerView);
        make.top.offset(kScaleWidth(120));
    }];
    
    
    UIImageView *centerImg = [[UIImageView alloc] init];
    centerImg.image = [UIImage imageNamed:@"playegg_selete_bg"];
    [centerView addSubview:centerImg];
    [centerImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(centerView);
    }];
    
    
    self.luckbtn  = [[UIButton alloc] init];
    [self.luckbtn setImage:[UIImage imageNamed:@"playegg_default_other"] forState:UIControlStateNormal];
    [self.luckbtn setImage:[UIImage imageNamed:@"playegg_selete_other"] forState:UIControlStateSelected];
    [self.luckbtn addTarget:self action:@selector(luckClick:) forControlEvents:UIControlEventTouchUpInside];
    [centerView addSubview:self.luckbtn];
    [self.luckbtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(3));
        make.top.offset(kScaleWidth(3));
        make.bottom.offset(0);
    }];
    
    self.miningBtn  = [[UIButton alloc] init];
    [self.miningBtn setImage:[UIImage imageNamed:@"playegg_default"] forState:UIControlStateNormal];
    [self.miningBtn setImage:[UIImage imageNamed:@"playegg_selete"] forState:UIControlStateSelected];
    [self.miningBtn addTarget:self action:@selector(miningClick:) forControlEvents:UIControlEventTouchUpInside];
    [centerView addSubview:self.miningBtn];
    [self.miningBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(3));
        make.top.offset(kScaleWidth(3));
        make.bottom.offset(0);
        make.left.equalTo(self.luckbtn.mas_right).offset(kScaleWidth(12));
        make.width.equalTo(self.luckbtn);
    }];
    
    
    UIButton *countBtn01 = [UIButton buttonWithType:UIButtonTypeCustom];
    countBtn01.tag = 1001;
    [countBtn01 setImage:[UIImage imageNamed:@"playegg_1"] forState:UIControlStateNormal];
    [self.containerView addSubview:countBtn01];
    [countBtn01 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.offset(-kScaleWidth(40));
        make.left.mas_greaterThanOrEqualTo(kScaleWidth(0));
        make.height.offset(kScaleWidth(42));
        make.width.offset(kScaleWidth(105));
    }];

    self.oneCount = [[YYLabel alloc] init];
    [self.containerView addSubview:self.oneCount];
    [self.oneCount mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(countBtn01);
        make.top.equalTo(countBtn01.mas_bottom);
    }];
    
    
    UIButton *countBtn30 = [UIButton buttonWithType:UIButtonTypeCustom];
    countBtn30.tag = 1030;
    [countBtn30 setImage:[UIImage imageNamed:@"playegg_30"] forState:UIControlStateNormal];
    [self.containerView addSubview:countBtn30];
    [countBtn30 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(countBtn01);
        make.left.mas_greaterThanOrEqualTo(kScaleWidth(0));
        make.height.offset(kScaleWidth(42));
        make.width.offset(kScaleWidth(105));
    }];
    
    self.thirtyCount = [[YYLabel alloc] init];
    [self.containerView addSubview:self.thirtyCount];
    [self.thirtyCount mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(countBtn30);
        make.top.equalTo(countBtn30.mas_bottom);
    }];
    
    
    
    UIButton *countBtn10 = [UIButton buttonWithType:UIButtonTypeCustom];
    countBtn10.tag = 1010;
    [countBtn10 setImage:[UIImage imageNamed:@"playegg_10"] forState:UIControlStateNormal];
    [self.containerView addSubview:countBtn10];
    [countBtn10 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(countBtn01);
        make.left.equalTo(countBtn01.mas_right).offset(kScaleWidth(20));
        make.right.equalTo(countBtn30.mas_left).offset(-kScaleWidth(20));
        make.height.offset(kScaleWidth(42));
        make.width.offset(kScaleWidth(105));
        make.centerX.offset(0);
    }];
    
    self.tenCount = [[YYLabel alloc] init];
    [self.containerView addSubview:self.tenCount];
    [self.tenCount mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(countBtn10);
        make.top.equalTo(countBtn10.mas_bottom);
    }];
    

    [recodeBtn addTarget:self action:@selector(recodeClick) forControlEvents:UIControlEventTouchUpInside];
    [ruleBtn addTarget:self action:@selector(ruleClick) forControlEvents:UIControlEventTouchUpInside];
    [countBtn01 addTarget:self action:@selector(countClick:) forControlEvents:UIControlEventTouchUpInside];
    [countBtn10 addTarget:self action:@selector(countClick:) forControlEvents:UIControlEventTouchUpInside];
    [countBtn30 addTarget:self action:@selector(countClick:) forControlEvents:UIControlEventTouchUpInside];

    UIView *priceBg = [[UIView alloc] init];
    priceBg.backgroundColor = kRGBColor(0xffffff, 0.7);
    priceBg.layer.cornerRadius = kScaleWidth(8);
    priceBg.layer.masksToBounds = true;
    [self.containerView addSubview:priceBg];
    [priceBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(countBtn01.mas_top).offset(-kScaleWidth(20));
        make.left.offset(kScaleWidth(12));
    }];
    
    self.priceLab = [[YYLabel alloc] init];
    self.priceLab.numberOfLines  = 0;
    [priceBg addSubview:self.priceLab];
    [self.priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(4));
        make.left.offset(kScaleWidth(8));
        make.right.offset(-kScaleWidth(6));
        make.bottom.offset(-kScaleWidth(4));
    }];
    
  
    
    self.luckbtn.selected = true;
    self.miningBtn.selected = false;
}

-(NSMutableAttributedString *)cointPrice:(NSInteger)num{
  
    NSMutableAttributedString *img = [NSMutableAttributedString yy_attachmentStringWithContent:[UIImage imageNamed:@"mine_icon_diamond"] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kScaleWidth(14), kScaleWidth(14)) alignToFont:kGlobelMediumFont(13) alignment:YYTextVerticalAlignmentCenter];
    NSMutableAttributedString * price = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@" %ld",num]];
    price.yy_font = kGlobelMediumFont(13);
    price.yy_color = kWhiteColor;
    [img appendAttributedString:price];
    return img;
}
-(NSMutableAttributedString *)cointAllPrice:(NSInteger)num{
  
    NSMutableAttributedString * text = [[NSMutableAttributedString alloc] initWithString:@"余额:\n"];
    text.yy_font = kGlobelSemiboldFont(13);
    text.yy_color = kColor(0x242424);
    
    NSMutableAttributedString *img = [NSMutableAttributedString yy_attachmentStringWithContent:[UIImage imageNamed:@"mine_icon_diamond"] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kScaleWidth(12), kScaleWidth(12)) alignToFont:kGlobelMediumFont(15) alignment:YYTextVerticalAlignmentCenter];
    
    
    NSMutableAttributedString * price = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@" %ld",num]];
    price.yy_font = kGlobelSemiboldFont(13);
    price.yy_color = kColor(0x242424);
    
    [text appendAttributedString:img];
    [text appendAttributedString:price];
    return text;
}
-(void)luckClick:(UIButton *)sender{
    self.luckbtn.selected = true;
    self.miningBtn.selected = false;
    self.category = @"S";
    
    NSInteger count = self.singleCouponCoinS.integerValue;
    self.oneCount.attributedText = [self cointPrice:count];
    self.tenCount.attributedText = [self cointPrice:count * 10];
    self.thirtyCount.attributedText = [self cointPrice:count * 30];
}
-(void)miningClick:(UIButton *)sender{
    self.luckbtn.selected = false;
    self.miningBtn.selected = true;
    self.category = @"M";
    NSInteger count = self.singleCouponCoinM.integerValue;
    self.oneCount.attributedText = [self cointPrice:count];
    self.tenCount.attributedText = [self cointPrice:count * 10];
    self.thirtyCount.attributedText = [self cointPrice:count * 30];

}

- (void)qyFunc_hideView {
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (void)qyFunc_showView {
    self.containerView.top = self.height;
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
    }];
}


- (void)recodeClick {
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    TFPlayEggRecodeView *view = [[TFPlayEggRecodeView alloc] initWithFrame:vc.view.bounds];
    [vc.view addSubview:view];
}

- (void)ruleClick {
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    TFPlayEggRuleView *view = [[TFPlayEggRuleView alloc] initWithFrame:vc.view.bounds url:self.rule_url];
    [vc.view addSubview:view];
}

- (void)countClick:(UIButton *)sender {
    
    if (self.qyParm_isHitingEgg == true) {
        return;
    }
    [self requestData:sender.tag - 1000];
}

-(void)requestData:(NSInteger)count{
    
    
    self.qyParm_isHitingEgg = true;

    kWeakSelf
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.room_id;
    parameters[kHMD("number")] = @(count);
    parameters[@"category"] = self.category;

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/capsule_toys/start") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *data = [responseObject valueForKey:@"d"];

        if (data[kPushData]) {
            [[QYCLA_YZEUIKit sharedInstance] sendLocalIMData:data[kPushData] groupId:weakSelf.room_id];
        }
        weakSelf.qyParm_giftArray = [NSArray yy_modelArrayWithClass:[PlayEggModel class] json:data[@"reward"]];
        
        [KKPSVG playByName2:@"playegg_bg" completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            weakSelf.player.videoItem = videoItem;
            [weakSelf.player startAnimation];
        }];
        
        NSString *user_coin = [NSString stringWithFormat:@"%@",data[@"user_coin"]];

        QYCLA_UserModel *userInfo = [QYCLA_UserDefaults qyFunc_getUserModel];
        userInfo.user_coin = user_coin;
        [QYCLA_UserDefaults qyFunc_storeUserModel:userInfo];
        
        weakSelf.priceLab.attributedText = [weakSelf cointAllPrice:user_coin.integerValue];

//        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
//        TFPlayEggGiftView *recordView = [[TFPlayEggGiftView alloc] initWithFrame:vc.view.bounds];
//        [recordView qyFunc_setViewDataWithArray:weakSelf.qyParm_giftArray];
//        [vc.view addSubview:recordView];
//        weakSelf.qyParm_isHitingEgg = false;

        AsyncRunAfter(^{
            weakSelf.qyParm_isHitingEgg = false;
        }, 2);
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        self.qyParm_isHitingEgg = false;
    } qyFiaHandler:^(NSError * _Nonnull error) {
        self.qyParm_isHitingEgg = false;
        [Toast showTipsViewWithString:@"网络异常"];
    } qyParm_endRefresh:^{
        
    } showLoading:NO];
}



- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player{
    self.qyParm_isHitingEgg = false;

    NSLog(@"动画完成");
    if (self.qyParm_giftArray.count >0){
        UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
        TFPlayEggGiftView *recordView = [[TFPlayEggGiftView alloc] initWithFrame:vc.view.bounds];
        [recordView qyFunc_setViewDataWithArray:self.qyParm_giftArray];
        [vc.view addSubview:recordView];
    }else{
        [Toast showTipsViewWithString:@"再接再厉，加油哦"];
    }
 
}

-(void)dealloc{
    NSLog(@"扭蛋机销毁");
}

@end
