
#import "QYCLA_SkillOnePeOrderView.h"
#import "QYCLA_SkillNewMarketModel.h"
#import "WHC_AutoLayout.h"
#import "UITextView+XZTextView.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_ConfirmPayPopView.h"
#import "QYCLA_ExchangeBaseController.h"
#import "QYCLA_MessagePrivateChatDetailController.h"

#import "HWPanModal.h"


@interface QYCLA_SkillOnePeOrderView()

@property (weak, nonatomic) UIImageView *qyParm_skillImg;
@property (nonatomic, weak) UILabel *qyParm_nameLab;


@property (strong, nonatomic) UITextView *remakeTextView;
@property (strong, nonatomic) UILabel *moenyLab;

@property(nonatomic, strong) NSArray <UILabel *> *labArray;
@end


@implementation QYCLA_SkillOnePeOrderView


- (instancetype)init
{
    self = [super init];
    if (self) {
        self.view.backgroundColor = kWhiteColor;
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UIButton *rightClose = [UIButton new];
    [rightClose setImage:kIMAGEMake(kHMD("quick_icon_close")) forState:UIControlStateNormal];

    [self.view addSubview:rightClose];
    [rightClose addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [self dismissViewControllerAnimated:true completion:^{
        }];
    }];
    rightClose.whc_SizeWH(kScaleWidth(12)).whc_RightSpace(kScaleWidth(20)).whc_TopSpace(kScaleWidth(20));
    
    UIImageView *skillImg = [UIImageView new];
    self.qyParm_skillImg = skillImg;
    [self.view addSubview:skillImg];
    skillImg.whc_SizeWH(kScaleWidth(40)).whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(32));
    [skillImg qyFunc_cornerAllCornersWithCornerRadius:5];
    
    UILabel *namela = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
    self.qyParm_nameLab = namela;
    [self.view addSubview:namela];
    namela.whc_LeftSpaceToView(kMargin16, skillImg).whc_CenterYToView(0, skillImg);
    
    NSMutableArray *labAra = [NSMutableArray array];

    
    NSArray *arr1 = @[@"订单数量",@"陪伴方式",@"陪伴时长",@"其他期望"];
    CGFloat y = kScaleWidth(102);
    UILabel *lab33 ;
    for (int i = 0; i<arr1.count; i++) {
        UILabel *lab1 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(14)];
        lab1.text = arr1[i];
        [self.view addSubview:lab1];
        lab1.whc_LeftSpace(kMargin16).whc_TopSpace(y);
        y += kScaleWidth(54);
        
        lab33 = lab1;
        
        if (i + 1 == arr1.count) {
            break;
        }
        UILabel *lab2 = [UILabel newLabByColor:i==0?kTitleColor222:kThemeColor font:kGlobelMediumFont(14)];
        [labAra addObject:lab2];
        
        if (i == 0) {
            UIView *view1 = [UIView new];
            view1.layer.cornerRadius = 6;
            view1.layer.borderColor = kLineColor.CGColor;
            view1.layer.borderWidth = 1;
            [self.view addSubview:view1];
            view1.whc_Size(kScaleWidth(66), kScaleWidth(32)).whc_CenterYToView(0, lab1).whc_RightSpace(kMargin16);
            [view1 addSubview:lab2];
            lab2.whc_Center(0, 0);
        }else{
            [self.view addSubview:lab2];
            lab2.whc_RightSpace(kMargin16).whc_CenterYToView(0, lab1);
        }
    }
    self.labArray = labAra;
    
    
    UIView *textViewCtView= [[UIView alloc] init];
    textViewCtView.backgroundColor = kLineColor;
    [self.view addSubview:textViewCtView];
    textViewCtView.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(8), lab33).whc_Height(kScaleWidth(100));
    
    [textViewCtView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    
    UITextView *textView = [[UITextView alloc] init];
    textView.backgroundColor = [UIColor clearColor];
    textView.placeholder = @"简单说下你的要求吧";
    textView.qyParm_placeholderAlignment = NSTextAlignmentLeft;
    textView.qyParm_limitLength = @50;
    textView.font = kGlobelRegularFont(12);
    [textViewCtView addSubview:textView];
    [textView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kScaleWidth(10));
        make.right.bottom.offset(-kScaleWidth(10));
    }];
    _remakeTextView = textView;
    
    UIImageView *coinImg = [UIImageView qyFunc_markImageByName:kHMD("coin_img")];
    [self.view addSubview:coinImg];
    
    _moenyLab = [UILabel newLabByColor:kRed3Color font:kGlobelMediumFont(20)];
    _moenyLab.text = kHMD("0.00");

    [self.view addSubview:_moenyLab];
    

    
    
    QYCLA_GradientButton *qyParm_exchangeButton = [[QYCLA_GradientButton alloc] init];
    qyParm_exchangeButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_exchangeButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_exchangeButton addTarget:self action:@selector(orderClick) forControlEvents:UIControlEventTouchUpInside];
    qyParm_exchangeButton.layer.masksToBounds = true;
    qyParm_exchangeButton.layer.cornerRadius = kScaleWidth(20);
    [qyParm_exchangeButton setTitle:@"支付" forState:UIControlStateNormal];
    [qyParm_exchangeButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [self.view addSubview:qyParm_exchangeButton];
    qyParm_exchangeButton.whc_Size(kScaleWidth(120), kScaleWidth(40)).whc_RightSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(28), textViewCtView);
    
    coinImg.whc_SizeWH(kScaleWidth(20)).whc_LeftSpace(kMargin16).whc_CenterYToView(0, qyParm_exchangeButton);
    _moenyLab.whc_LeftSpaceToView(5, coinImg).whc_CenterYToView(0, qyParm_exchangeButton);

    
}


- (void)setInfoModel:(NewMarketSkillList *)infoModel{
    _infoModel = infoModel;
    
    [self.qyParm_skillImg qyFunc_setImageWithUrl:infoModel.skill_icon];
    self.qyParm_nameLab.text = infoModel.skill_name;
    
    
    self.labArray[0].text = @"1";

    self.labArray[1].text = infoModel.skill_market_accompany;
    self.labArray[2].text = infoModel.skill_market_unit;
    


    NSMutableAttributedString *base = [[NSMutableAttributedString alloc] initWithString:infoModel.skill_market_coin];
    base.yy_font = kGlobelMediumFont(20);
    base.yy_color = kRed3Color;
    NSMutableAttributedString *base2 = [[NSMutableAttributedString alloc] initWithString:kCoinNameTechnician];
    base2.yy_font = kGlobelRegularFont(12);
    base2.yy_color = kRed3Color;
    [base yy_appendString:@" "];

    [base appendAttributedString:base2];
    self.moenyLab.attributedText = base;
}

- (void)orderClick {
    if ([QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin.intValue < self.infoModel.skill_market_unit.intValue) {
        MJWeakSelf;
        QYCLA_ConfirmPayPopView *view = [[QYCLA_ConfirmPayPopView alloc] initChangeCoin:true];
        view.coinName = self.infoModel.skill_market_coin;
        view.sumBitAciton = ^{
            [weakSelf payisChange:true];
        };
        [view presentInView:nil];
        
    } else {
        MJWeakSelf;
        QYCLA_ConfirmPayPopView *view = [[QYCLA_ConfirmPayPopView alloc] initChangeCoin:false];
        view.coinName = self.infoModel.skill_market_coin;
        view.sumBitAciton = ^{
            [weakSelf payisChange:false];
        };
        [view presentInView:nil];
    }
}

- (void)payisChange:(BOOL)isChange {
    
    NSDictionary *pamameters =  @{
        @"technician_id" : self.infoModel.technician_id,
        @"exchange_coin_flg" : isChange ? @"Y" : @"N",
        @"new_market_order" : @"Y",
        @"remark" : _remakeTextView.text
    };
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/add") pamameters:pamameters qySucHandler:^(id  _Nonnull responseObject) {
        NSString *coin = responseObject[@"d"][kHMD("diff_coin")];


        
        if (coin.intValue > 0) {
            NSString *string = [NSString stringWithFormat:@"还需%@%@，是否去兑换？",responseObject[@"d"][@"diff_coin"],kCoinNameTechnician];
            
            [QYCLA_YZEGlobalTool qyFunc_showTitle:@"" content:string leftTitle:@"取消" rightRititle:@"去兑换" rightAction:^{
                
                QYCLA_ExchangeBaseController *vc = [QYCLA_ExchangeBaseController new];
                vc.qyParm_exchangeType = YZEExchangeCoinToTechnician;
                [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController pushViewController:vc animated:true];
                
            }];
        } else {
            [Toast showTipsViewWithString:@"下单成功"];
            
            [QYCLA_CommonRequestManager qyFunc_getSelfUserInfoWithSuccessHandler:^{
                
            }];
        }
        [self dismissViewControllerAnimated:true completion:nil];
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self pushPrivateVC];
        });
        
    }otherCodeHandler:^(id  _Nonnull responseObject) {
        
        if ([responseObject[@"c"] intValue] == 10027) {


            [self dismissViewControllerAnimated:true completion:nil];
        }
        
        
    }  qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
        
    } showLoading:YES];
}

- (void)pushPrivateVC {
    
    [QYCLA_MGJRouter openURL:@"reload_newman_order"];
    QYCLA_MessagePrivateChatDetailController *qyParm_chat = nil;
    for (UIViewController *vc in [QYCLA_YZEGlobalTool getCurrentUIVC].navigationController.viewControllers) {
        if ([vc isKindOfClass:[QYCLA_MessagePrivateChatDetailController class]]) {
            QYCLA_MessagePrivateChatDetailController *chat1 = (QYCLA_MessagePrivateChatDetailController *)vc;
            if ([chat1.user_id isEqualToString:self.skillModel.user_id]) {
                qyParm_chat = chat1;
                break;
            }
        }
    }
    if (qyParm_chat) {
        [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController popToViewController:qyParm_chat animated:YES];
    } else {
        [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:self.skillModel.user_id];

    }
}



- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(480));
}

- (BOOL)shouldAnimatePresentingVC {
    return YES;
}

- (BOOL)showDragIndicator {
    return NO;
}

- (NSTimeInterval)transitionDuration {
    return 1.0;
}

- (CGFloat)springDamping {
    return 1;
}




@end
