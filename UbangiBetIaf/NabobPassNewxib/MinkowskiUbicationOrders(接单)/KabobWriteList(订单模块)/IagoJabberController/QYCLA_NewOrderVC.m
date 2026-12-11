
#import "QYCLA_NewOrderVC.h"

#import "QYCLA_SkillSharingHomeModel.h"
#import "QYCLA_SPButton.h"
#import "TTTagView.h"
#import "UITextView+XZTextView.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_NewSeletedView.h"
#import "QYCLA_OrderModel.h"
#import "QYCLA_SkillModel.h"
#import "QYCLA_MessagePrivateChatDetailController.h"
#import "QYCLA_ExchangeBaseController.h"
#import "QYCLA_ConfirmPayPopView.h"
#import "WHC_AutoLayout.h"
#import "UIButton+Global.h"

@interface QYCLA_NewOrderVC ()<HWPanModalPresentable>

@property (strong, nonatomic) UILabel *tiplab;

@property (strong, nonatomic) QYCLA_SPButton *skillBtn;

@property (strong, nonatomic) TTTagView *tagView;
@property (strong, nonatomic) TTTagView *tag1View;

@property (strong, nonatomic) UILabel *moenyLab;
@property (strong, nonatomic) UILabel *tiplab1;

@property (strong, nonatomic) UIButton *payBtn;

@property (strong, nonatomic) UITextView *remakeTextView;


@property (nonatomic, copy) NSString *qyParm_user_Id;
@property (nonatomic, copy) NSString *qyParm_skill_Id;
@property (nonatomic, copy) NSString *skill_price_id;

@property (strong, nonatomic) QYCLA_OrderModel *orderModel;

@property (strong, nonatomic) NSArray *allSkills;
@property (strong, nonatomic) QYCLA_SkillModel *seletedModel;

@property (nonatomic, strong) QYCLA_UserModel *qyParm_userModel;

@property (nonatomic, strong) NSString *skill_price;


@property (strong, nonatomic) UILabel *countLab;
@property (strong, nonatomic) UIButton *lefbtn;
@property (strong, nonatomic) UIButton *rigbtn;

@end

@implementation QYCLA_NewOrderVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self initDataSource];
    
    [self getInfo];
}

- (void)getInfo {
    
    kWeakObj(self);
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/prepare") pamameters:@{kHMD("technician_id") : _qyParm_skillModel.technician_id} qySucHandler:^(id  _Nonnull responseObject) {

        kStrongObj(self);
        NSDictionary *qyParm_dict = responseObject[@"d"];
        
        QYCLA_UserModel *model = [QYCLA_UserModel yy_modelWithDictionary:qyParm_dict];
        self.qyParm_userModel = model;
        
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        if ([responseObject[@"c"] intValue] == 10004) {




            [self.navigationController popViewControllerAnimated:YES];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];
    
    
    
}

- (void)setupUI {
    [super setupUI];
    
    self.view.backgroundColor = kWhiteColor;
    
    _tiplab = [UILabel new];
    _tiplab.text = @"确认订单";
    _tiplab.textColor = kTitleColor222;
    _tiplab.font = kGlobelMediumFont(16);
    [self.view addSubview:_tiplab];

    [_tiplab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kMargin16);
        make.centerX.equalTo(self.view);
    }];
    
    
    UILabel *tip1lab = [UILabel new];
    tip1lab.text = @"技能";
    tip1lab.textColor = kTitleColor222;
    tip1lab.font = kGlobelMediumFont(14);
    [self.view addSubview:tip1lab];
    
    [tip1lab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_tiplab.mas_bottom).offset(kScaleWidth(24));
        make.left.offset(kScaleWidth(24));
    }];
    
    UILabel *tip2lab = [UILabel new];
    tip2lab.text = @"陪伴方式";
    tip2lab.textColor = kTitleColor222;
    tip2lab.font = kGlobelMediumFont(14);
    [self.view addSubview:tip2lab];

    [tip2lab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tip1lab.mas_bottom).offset(kScaleWidth(33));
        make.left.equalTo(tip1lab);
    }];
    
    
    _skillBtn = [[QYCLA_SPButton alloc] init];
    _skillBtn.imagePosition = SPButtonImagePositionRight;
    _skillBtn.imageTitleSpace = 5;
    [_skillBtn setImage:kIMAGEMake(kHMD("app_left")) forState:(UIControlStateNormal)];

    [_skillBtn setTitle:@"虚拟恋人" forState:(UIControlStateNormal)];
    [_skillBtn setTitleColor:kTitleColor999 forState:(UIControlStateNormal)];
    _skillBtn.titleLabel.font = kGlobelRegularFont(12);
    [self.view addSubview:_skillBtn];
    
    MJWeakSelf;
    [_skillBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [weakSelf getSkill];
    }];
    
    [_skillBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(tip1lab);
        make.right.offset(-kScaleWidth(24));
    }];
    

    self.tagView = [[TTTagView alloc] init];
    self.tagView.allowsSelection = true;
    self.tagView.ffPF_isCilk = true;
    self.tagView.cornerRadius = kScaleWidth(14);
    self.tagView.ffPF_tagTextColor = kThemeColor;
    self.tagView.ffPF_tagSelectedTextColor = kWhiteColor;
    self.tagView.ffPF_tagFont = kGlobelRegularFont(11);
    self.tagView.ffPF_tagSelectedFont = kGlobelRegularFont(11);
    self.tagView.ffPF_tagsArray = @[];
    self.tagView.lineSpacing = kScaleWidth(12);
    self.tagView.ffPF_itemSpacing = kScaleWidth(12);
    self.tagView.ffPF_tagBorderColor = kThemeColor;
    self.tagView.ffPF_tagSelectedBorderColor = [UIColor clearColor];
    self.tagView.ffPF_tagBackgroundColor = kWhiteColor;
    self.tagView.ffPF_tagSelectedBackgroundColor = kThemeColor;
    [self.view addSubview:self.tagView];
    
    [self.tagView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tip2lab.mas_bottom);
        make.left.offset(kScaleWidth(12));
        make.right.offset(-kScaleWidth(12));
    }];
    
    
    UILabel *tip3lab = [UILabel new];
    tip3lab.text = @"陪伴时长";
    tip3lab.textColor = kTitleColor222;
    tip3lab.font = kGlobelMediumFont(14);
    [self.view addSubview:tip3lab];

    [tip3lab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.tagView.mas_bottom).offset(kScaleWidth(20));
        make.left.equalTo(tip1lab);
    }];
    
    _tiplab1 = [UILabel new];
    _tiplab1.text = @"";


    _tiplab1.textColor = kTitleColor999;
    _tiplab1.font = kGlobelRegularFont(12);
    [self.view addSubview:_tiplab1];
    
    [_tiplab1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(tip3lab.mas_bottom).offset(4);
        make.left.equalTo(tip3lab);
        make.right.offset(-kMargin16);
    }];
    
    
    self.tag1View = [[TTTagView alloc] init];
    self.tag1View.ffPF_isCilk = true;
    self.tag1View.allowsSelection = true;
    self.tag1View.cornerRadius = kScaleWidth(14);
    self.tag1View.ffPF_tagTextColor = kThemeColor;
    self.tag1View.ffPF_tagSelectedTextColor = kWhiteColor;
    self.tag1View.ffPF_tagFont = kGlobelRegularFont(11);
    self.tag1View.ffPF_tagSelectedFont = kGlobelRegularFont(11);
    self.tag1View.ffPF_tagsArray = @[];
    self.tag1View.lineSpacing = kScaleWidth(12);
    self.tag1View.ffPF_itemSpacing = kScaleWidth(12);
    self.tag1View.ffPF_tagBorderColor = kThemeColor;
    self.tag1View.ffPF_tagSelectedBorderColor = [UIColor clearColor];
    self.tag1View.ffPF_tagBackgroundColor = kWhiteColor;
    self.tag1View.ffPF_tagSelectedBackgroundColor = kThemeColor;
    [self.view addSubview:self.tag1View];
    
    [self.tag1View mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(_tiplab1.mas_bottom);
        make.left.offset(kScaleWidth(12));
        make.right.offset(-kScaleWidth(12));
    }];
    
    
    UILabel *tip5lab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
    tip5lab.text = @"订单数量";
    [self.view addSubview:tip5lab];

    [tip5lab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.tag1View.mas_bottom).offset(kScaleWidth(20));
        make.left.equalTo(tip1lab);
    }];

    UILabel *countlab = [UILabel newLabByColor:kThemeColor font:kGlobelRegularFont(14)];
    [countlab setBackgroundColor:kThemeAlphaColor(0.1)];
    countlab.layer.cornerRadius = kScaleWidth(14);
    countlab.layer.masksToBounds = true;
    countlab.textAlignment = NSTextAlignmentCenter;
    countlab.text = @"1";

    [self.view addSubview:countlab];
    countlab.whc_TopSpaceToView(kMargin16, tip5lab).whc_LeftSpaceEqualView(tip1lab).whc_Size(kScaleWidth(90), kScaleWidth(28));
    countlab.userInteractionEnabled = true;
    
    UIButton *leLab = [UIButton new];
    [leLab setImage:[kIMAGEMake(kHMD("allnotc_coin-")) kkkimageWithTintColor:kThemeColor] forState:UIControlStateNormal];

    [self.view addSubview:leLab];
    UIButton *leLab2 = [UIButton new];
    [leLab2 setImage:[kIMAGEMake(kHMD("allnotc_coin+"))kkkimageWithTintColor:kThemeColor] forState:UIControlStateNormal];

    [self.view addSubview:leLab2];

    leLab.whc_CenterYToView(0, countlab).whc_LeftSpaceEqualViewOffset(countlab, kScaleWidth(8)).whc_SizeWH(kScaleWidth(12));
    leLab2.whc_CenterYToView(0, countlab).whc_RightSpaceEqualViewOffset(countlab, kScaleWidth(8)).whc_SizeWH(kScaleWidth(12));

    self.countLab = countlab;
    self.lefbtn = leLab;
    self.rigbtn = leLab2;
    
    leLab.enabled = false;
    
    [leLab addTarget:self action:@selector(touchLeft) forControlEvents:UIControlEventTouchUpInside];
    [leLab2 addTarget:self action:@selector(touchRight) forControlEvents:UIControlEventTouchUpInside];
    [leLab setEnlargeEdgeWithTop:10 right:10 bottom:10 left:10];
    [leLab2 setEnlargeEdgeWithTop:10 right:10 bottom:10 left:10];

    UILabel *tip4lab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(14)];
    tip4lab.text = @"其他期望";
    [self.view addSubview:tip4lab];

    [tip4lab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(countlab.mas_bottom).offset(kScaleWidth(32));
        make.left.equalTo(tip1lab);
    }];
    
    
    UIView *textViewCtView= [[UIView alloc] init];
    textViewCtView.backgroundColor = kLineColor;
    [self.view addSubview:textViewCtView];
    
    [textViewCtView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(tip4lab);
        make.right.equalTo(self.skillBtn);
        make.top.equalTo(tip4lab.mas_bottom).offset(kMargin16);
        make.height.offset(kScaleWidth(100));
    }];
    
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
    
    
    UIImageView *coimImg = [UIImageView qyFunc_markImageByName:kHMD("technician_coin_icon")];
    [self.view addSubview:coimImg];

    _moenyLab = [UILabel newLabByColor:kRed3Color font:kGlobelMediumFont(20)];
    _moenyLab.text = kHMD("0.00");

    [self.view addSubview:_moenyLab];
    

    
    
    QYCLA_GradientButton *qyParm_exchangeButton = [[QYCLA_GradientButton alloc] init];
    qyParm_exchangeButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_exchangeButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_exchangeButton addTarget:self action:@selector(sumbit) forControlEvents:UIControlEventTouchUpInside];
    qyParm_exchangeButton.layer.masksToBounds = true;
    qyParm_exchangeButton.layer.cornerRadius = kScaleWidth(20);
    [qyParm_exchangeButton setTitle:@"支付" forState:UIControlStateNormal];
    [qyParm_exchangeButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [self.view addSubview:qyParm_exchangeButton];
    
    [qyParm_exchangeButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(textViewCtView.mas_bottom).offset(kScaleWidth(20));
        make.right.equalTo(_skillBtn);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(98), kScaleWidth(40)));
    }];
    
    coimImg.whc_SizeWH(kScaleWidth(20)).whc_CenterYToView(0, qyParm_exchangeButton).whc_LeftSpaceEqualView(textViewCtView);
    _moenyLab.whc_CenterYToView(0, qyParm_exchangeButton).whc_LeftSpaceToView(5, coimImg);

    self.tag1View.ffPF_cilkAction = ^(NSString * _Nonnull text) {
        [weakSelf getPrice];
    };
    
    self.tagView.ffPF_cilkAction = ^(NSString * _Nonnull text) {
        
        NSInteger indx = 0;
        for (int i = 0; i<weakSelf.orderModel.accompany_type.count; i++) {
            NSDictionary *dic = weakSelf.orderModel.accompany_type[i];
            if ([text isEqualToString:dic[kHMD("name")]]) {

                indx = i;
                break;
            }
        }
        weakSelf.tag1View.ffPF_tagsArray = @[];
        NSDictionary *dic2 = weakSelf.orderModel.accompany_type[indx];
        [[dic2 objectForKey:kHMD("skill_unit")] enumerateObjectsUsingBlock:^(NSDictionary * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {

            NSMutableDictionary *dict = [NSMutableDictionary dictionaryWithDictionary:obj];
            [dict setObject:obj[kHMD("skill_unit_name")] forKey:kHMD("name")];


            if(idx == 0) weakSelf.tag1View.ffPF_defaultSelectTags = @[dict];
            [weakSelf.tag1View FFPf_addTag:dict];
        }];

        
        [weakSelf getPrice];
    };
    
}

- (void)payisChange:(BOOL)isChange {
    
    NSDictionary *pamameters =  @{
        @"technician_id" : _seletedModel.skill_id.isNotBlank ? _seletedModel.skill_id : _qyParm_skillModel.technician_id,
        @"remark" : _remakeTextView.text,
        @"skill_price_id" : self.skill_price_id,
        @"exchange_coin_flg" : isChange ? @"Y" : @"N",
        @"order_count" : self.countLab.text
    };
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/commitOrder") pamameters:pamameters qySucHandler:^(id  _Nonnull responseObject) {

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
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:YES];
}

- (void)sumbit {
    
    
    if (!self.skill_price_id.isNotBlank) {
        [Toast showTipsViewWithString:@"请完善订单信息哦~"];
        return;
    }
    
    BOOL isChnage = [QYCLA_UserDefaults qyFunc_getUserModel].user_technician_coin.intValue < self.skill_price.intValue;
    
    MJWeakSelf;
    QYCLA_ConfirmPayPopView *view = [[QYCLA_ConfirmPayPopView alloc] initChangeCoin:isChnage];
    view.coinName = self.skill_price;
    view.sumBitAciton = ^{
        [weakSelf payisChange:isChnage];
    };
    [view presentInView:nil];
    
    
}

- (void)pushPrivateVC {
    QYCLA_MessagePrivateChatDetailController *qyParm_chat = nil;
    for (UIViewController *vc in [QYCLA_YZEGlobalTool getCurrentUIVC].navigationController.viewControllers) {
        if ([vc isKindOfClass:[QYCLA_MessagePrivateChatDetailController class]]) {
            QYCLA_MessagePrivateChatDetailController *chat1 = (QYCLA_MessagePrivateChatDetailController *)vc;
            if ([chat1.user_id isEqualToString:self.qyParm_userModel.user_id]) {
                qyParm_chat = chat1;
                break;
            }
        }
    }
    if (qyParm_chat) {
        [[QYCLA_YZEGlobalTool getCurrentUIVC].navigationController popToViewController:qyParm_chat animated:YES];
    } else {
        [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:self.qyParm_userModel.user_id];
    }
}


- (void)initDataSource {
    
    NSString *skill_id = _seletedModel.skill_id.isNotBlank ? _seletedModel.skill_id : _qyParm_skillModel.technician_id;
    if (skill_id == nil || !skill_id.isNotBlank) {
        return;;
    }
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/order/prepare") pamameters:@{kHMD("technician_id") : skill_id} qySucHandler:^(id  _Nonnull responseObject) {


        
        QYCLA_OrderModel *model = [QYCLA_OrderModel yy_modelWithDictionary:responseObject[@"d"]];



        self.orderModel = model;
        self.qyParm_user_Id = model.user_id;
        
        self.tagView.ffPF_tagsArray = @[];
        self.tag1View.ffPF_tagsArray = @[];
        
        self.tiplab1.text = model.duration_desc;
        
        [model.accompany_type enumerateObjectsUsingBlock:^(NSDictionary * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if(idx == 0) self.tagView.ffPF_defaultSelectTags = @[obj];
            [self.tagView FFPf_addTag:obj];
        }];
        
        [[model.accompany_type.firstObject objectForKey:kHMD("skill_unit")] enumerateObjectsUsingBlock:^(NSDictionary * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {

            NSMutableDictionary *dict = [NSMutableDictionary dictionaryWithDictionary:obj];
            [dict setObject:obj[kHMD("skill_unit_name")] forKey:kHMD("name")];


            if(idx == 0) self.tag1View.ffPF_defaultSelectTags = @[dict];
            [self.tag1View FFPf_addTag:dict];
        }];
        
      
        
        
        [self.skillBtn setTitle:model.skill_name forState:(UIControlStateNormal)];
        
        [self getPrice];
        
    } otherCodeHandler:^(id  _Nonnull responseObject) {
        
        if ([responseObject[@"c"] intValue] == 10004) {




            [self.navigationController popViewControllerAnimated:YES];
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } qyParm_endRefresh:^{
        
    } showLoading:YES];
}

- (void)getPrice {
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        NSDictionary *dict1 = self.tagView.ffPF_selectTags.firstObject;
        NSDictionary *dict2 = self.tag1View.ffPF_selectTags.firstObject;
        
        if (dict1.allKeys <= 0 || dict2.allKeys <= 0) {
            self.skill_price_id = @"";



            self.moenyLab.text = kHMD("0.00");


            return;
        }
        
        [self.orderModel.skill_price enumerateObjectsUsingBlock:^(XZOrderSkillPriceModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            
            if ([obj.accompany_type isEqualToString:dict1[@"id"]] && [obj.skill_unit_id isEqualToString:dict2[kHMD("skill_unit_id")]]) {



                
                self.skill_price_id = obj.skill_price_id;

                double count = self.countLab.text.doubleValue;
                self.skill_price = [NSString stringWithFormat:@"%.2lf ",obj.skill_price.doubleValue*count];

                NSMutableAttributedString *base = [[NSMutableAttributedString alloc] initWithString:self.skill_price];

                base.yy_font = kGlobelMediumFont(20);
                base.yy_color = kRed3Color;
                NSMutableAttributedString *base2 = [[NSMutableAttributedString alloc] initWithString:kCoinNameTechnician];
                base2.yy_font = kGlobelRegularFont(12);
                base2.yy_color = kRed3Color;
                
                [base appendAttributedString:base2];
                self.moenyLab.attributedText = base;
                
                *stop = true;
                return;
            }
        }];
        
    });
    
}


- (void)getSkill {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/index") pamameters:@{kHMD("to_user_id") : _qyParm_user_Id} qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *qyParm_dict = responseObject[@"d"];




        NSArray *listArr = qyParm_dict[@"list"];



        self.allSkills = [NSArray yy_modelArrayWithClass:[QYCLA_SkillModel class] json:[listArr yy_modelToJSONString]];
        
        MJWeakSelf;
        QYCLA_NewSeletedView *view = [QYCLA_NewSeletedView new];
        view.datas = self.allSkills;
        view.seletedIndex = ^(NSInteger index) {
            weakSelf.seletedModel = self.allSkills[index];
            [weakSelf.skillBtn setTitle:weakSelf.seletedModel.skill_name forState:(UIControlStateNormal)];
            [weakSelf initDataSource];
        };
        [view presentInView:[UIApplication sharedApplication].keyWindow];
        
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
        
    } qyParm_endRefresh:^{
        
        
    } showLoading:YES];
    
}

- (void)touchLeft {
    if (!self.rigbtn.enabled) {
        self.rigbtn.enabled = true;
    }
    NSString *str1 = self.countLab.text;
    if (str1.integerValue-1 == 1) {
        self.lefbtn.enabled = false;
    }
    str1 = @(str1.integerValue - 1).stringValue;
    self.countLab.text = str1;
    
    [self getPrice];
}
- (void)touchRight {
    if (!self.lefbtn.enabled) {
        self.lefbtn.enabled = true;
    }
    NSString *str1 = self.countLab.text;
    if (str1.integerValue+1 == 99) {
        self.rigbtn.enabled = false;
    }
    str1 = @(str1.integerValue + 1).stringValue;
    self.countLab.text = str1;

    [self getPrice];
}




- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(534+ 88));
}


- (BOOL)showDragIndicator {
    return NO;
}


- (CGFloat)cornerRadius{
    return kScaleWidth(18);
}


@end
