
#import "QYCLA_SkillOnePeMgrVC.h"
#import "WHC_AutoLayout.h"
#import "UITextView+XZTextView.h"
#import "HWPanModal.h"
#import "QYCLA_NewAddVoiceController.h"
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "QYCLA_SkillNewMarketModel.h"

@interface QYCLA_SkillOnePeMgrVC ()
@property(nonatomic, weak) UIScrollView *scrView;

@property (strong, nonatomic) UITextView *remakeTextView;

@property(nonatomic, weak) UIView *skillView;
@property(nonatomic, weak) UIView *voiceView;

@property (nonatomic, weak) QYCLA_YZESkillSharingVoiceView *qyParm_voiceView;


@property(nonatomic, weak) UIButton *upBtn;
@property(nonatomic, weak) UIButton *downBtn;


@property(nonatomic, strong) QYCLA_SkillNewMarketInfoModel *infoModel;

@property(nonatomic, strong) NSArray <UIButton *> *skillSelectBtns;
@end

@implementation QYCLA_SkillOnePeMgrVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.gk_navTitle = @"萌新集市";
    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_ph) image:kHMD("home_right_wenhao_black")];
    [self setupView];
    
    [self getData];
}



- (void)getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_newMarketInfoWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        QYCLA_SkillNewMarketInfoModel *model = [QYCLA_SkillNewMarketInfoModel yy_modelWithDictionary:responseObject];
        weakSelf.infoModel = model;
        [weakSelf refreshView];
    }];
}

- (void)requestUpdate:(NSDictionary *)dic qySucHandler:(void (^)(id responseObject))qySucHandler {
    NSString *dec = self.remakeTextView.text;
    if (!dec.isNotBlank) {
        [Toast showTipsViewWithString:@"请填写宣言"];
        return;;
    }
    if (dec.length < 5) {
        [Toast showTipsViewWithString:@"宣言需大于5个字"];
        return;;
    }
    __block NSString *str1 = @"";

    [self.skillSelectBtns enumerateObjectsUsingBlock:^(UIButton * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (obj.selected) {
            NewMarketSkillList *modle = self.infoModel.list[idx];
            str1 = [str1 stringByAppendingString:kstrForMat(modle.skill_id, @",")];

        }
    }];
    if (str1.length > 0) {
        str1 = [str1 substringToIndex:str1.length-1];
    }
    NSDictionary *dic2 = @{@"desc":dec,

                           @"voice_url":self.infoModel.market_user_voice_url,
                           @"duration":@(self.infoModel.market_user_duration).stringValue,
                           @"skill_ids" :str1
    };
    
    NSMutableDictionary *mdic = @{}.mutableCopy;
    [mdic addEntriesFromDictionary:dic];
    [mdic addEntriesFromDictionary:dic2];

    [QYCLA_CommonRequestManager qyFunc_newMarketUpdateInfoWithParameters:mdic qySucHandler:^(id  _Nonnull responseObject) {
        if (qySucHandler) {
            qySucHandler(responseObject);
        }
    }];

}

- (void)touchUp:(UIButton *)sender {
    [self requestUpdate:sender.selected?@{}:@{kHMD("status"):kHMD("open")} qySucHandler:^(id responseObject) {

        if (sender.selected) {
            [Toast showTipsViewWithString:@"修改成功"];
            return;
        }
        [Toast showTipsViewWithString:@"资料已提交，请等待审核哦"];
        [self.navigationController popViewControllerAnimated:true];
    }];
}

- (void)touchDown:(UIButton *)sender {
    if (!sender.selected) {
        [QYCLA_CommonRequestManager qyFunc_newMarketUpdateInfoWithParameters:@{kHMD("status"):kHMD("close")} qySucHandler:^(id  _Nonnull responseObject) {

            sender.selected = true;
            [Toast showTipsViewWithString:@"已关闭集市"];
        }];
    }else{
        [self requestUpdate:@{kHMD("status"):kHMD("open")}  qySucHandler:^(id responseObject) {

            [Toast showTipsViewWithString:@"已开启集市"];
            sender.selected = false;
        }];
    }
}

- (void)touchDelete {
    [self reloadVoice:@"" :0];

}
- (void)qyFunc_ph {
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:self.infoModel.rule_url];
}

- (void)touchAddVoice {
    QYCLA_NewAddVoiceController *vc = [QYCLA_NewAddVoiceController new];
    vc.type = YZEEditVoiceSignatureControllerTypeSayhi;
    MJWeakSelf
    [vc setQyParm_voiceSkillHandler:^(NSString * _Nonnull qyParm_urlString, NSInteger qyParm_recordDuration) {
        [weakSelf reloadVoice:qyParm_urlString :qyParm_recordDuration];
    }];
    [self presentPanModal:vc];
}

- (void)reloadVoice:(NSString *)qyParm_urlString :(NSInteger) qyParm_recordDuration {
    if (qyParm_urlString.isNotBlank) {
        self.voiceView.subviews[0].hidden = true;
        self.voiceView.subviews[1].hidden = false;
        self.voiceView.whc_Height(kScaleWidth(64));
        
        [self.qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:qyParm_urlString voiceDuration:@(qyParm_recordDuration).stringValue isPlaying:false];
        
        self.infoModel.market_user_voice_url = qyParm_urlString;
        self.infoModel.market_user_duration = qyParm_recordDuration;
    }else{
        self.voiceView.subviews[1].hidden = true;
        self.voiceView.subviews[0].hidden = false;
        self.voiceView.whc_Height(kScaleWidth(116));
        
        [self.qyParm_voiceView qyFunc_pauseVoice];
        
        self.infoModel.market_user_voice_url = qyParm_urlString;
        self.infoModel.market_user_duration = qyParm_recordDuration;
    }
}

- (void)touchSelect:(UIButton *)sender {
    sender.selected = !sender.selected;
}

- (void)refreshView {
    [self refreshSkillView];
    if (!self.infoModel.market_user_desc.isNotBlank) {
        self.downBtn.hidden = true;
    }else{
        self.upBtn.selected = true;
        self.downBtn.selected = true;
        
        if ([self.infoModel.market_user_status isEqualToString:kHMD("open")]) {

            self.downBtn.selected = false;
        }
        
        self.remakeTextView.dataText = self.infoModel.market_user_desc;
        [self reloadVoice:self.infoModel.market_user_voice_url :self.infoModel.market_user_duration];
    }
}

- (void)refreshSkillView {
    [self.skillView removeAllSubviews];
    
    CGFloat y = 0;
    NSMutableArray *arrr1  = [NSMutableArray array];


    for (int i = 0; i<self.infoModel.list.count; i++) {
        NewMarketSkillList *modle = self.infoModel.list[i];
        
        UIView *view1 = [UIView new];
        view1.backgroundColor = kWhiteColor;
        view1.layer.cornerRadius = kScaleWidth(11);

        UIImageView *img1 = [UIImageView new];
        [view1 addSubview:img1];
        [img1 qyFunc_setImageWithUrl:modle.skill_icon_v2];
        img1.whc_SizeWH(kScaleWidth(40)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(8));
        [img1 qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];

        UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
        lab1.text = modle.skill_name;
        [view1 addSubview:lab1];
        lab1.whc_LeftSpaceToView(kScaleWidth(12), img1).whc_CenterY(0);
        
        UILabel *lab2 = [UILabel newLabByColor:kRed3Color font:kGlobelRegularFont(14)];
        lab2.text = [NSString stringWithFormat:@"%@%@/%@",modle.skill_market_coin,kCoinNameTechnician,modle.skill_market_unit];
        [view1 addSubview:lab2];
        lab2.whc_LeftSpaceToView(kScaleWidth(8), lab1).whc_CenterY(0);
        
        
        UIButton *but1 = [UIButton new];
        [but1 setImage:kIMAGEMake(kHMD("icon_unchecked_m")) forState:UIControlStateNormal];

        [but1 setImage:kIMAGEMake(kHMD("icon_unchecked_y")) forState:UIControlStateSelected];

        but1.tag = i;
        [view1 addSubview:but1];
        but1.whc_SizeWH(kScaleWidth(24)).whc_CenterY(0).whc_RightSpace(kMargin16);
        [but1 addTarget:self action:@selector(touchSelect:) forControlEvents:UIControlEventTouchUpInside];
        if ([modle.selected isEqualToString:@"Y"]) {

            but1.selected = true;
        }
        [arrr1 addObject:but1];
        
        [self.skillView addSubview:view1];
        view1.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(y).whc_Height(kScaleWidth(56));
        y += kScaleWidth(56 + 8);
    }
    self.skillView.whc_Height(y);
    self.skillSelectBtns = arrr1;
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.scrView.contentSize = CGSizeMake(kWidth, self.downBtn.whc_maxY + kScaleWidth(30));
    });
}


- (void)setupView {
    UIScrollView *scrView = [UIScrollView new];
    [self.view addSubview:scrView];
    self.scrView = scrView;
    [scrView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    lab1.text = @"集市营业宣言";
    UILabel *lab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    lab2.text = @"有趣的介绍更容易让老板下单哦~";

    
    UIView *textViewCtView= [[UIView alloc] init];
    textViewCtView.backgroundColor = kWhiteColor;
    
    UITextView *textView = [[UITextView alloc] init];
    textView.backgroundColor = [UIColor clearColor];
    textView.placeholder = @"请输入宣言内容";
    textView.qyParm_placeholderAlignment = NSTextAlignmentLeft;
    textView.qyParm_limitLength = @50;
    textView.font = textView.placeholderFont = kGlobelRegularFont(14);
    [textViewCtView addSubview:textView];
    [textView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.offset(kScaleWidth(10));
        make.right.bottom.offset(-kScaleWidth(10));
    }];
    _remakeTextView = textView;

    
    UILabel *lab3 = [UILabel new];
    NSMutableAttributedString *sstr1 = [NSMutableAttributedString new];
    [sstr1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"语音介绍 " color:kTitleColor222 font:kGlobelRegularFont(14)]];
    [sstr1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"(选填)" color:kTitleColor999 font:kGlobelRegularFont(12)]];
    lab3.attributedText = sstr1;
    
    
    UIView *voiceView = [UIView new];
    voiceView.backgroundColor = kWhiteColor;
    self.voiceView = voiceView;
    voiceView.layer.cornerRadius = kScaleWidth(12);

    UIView *voice1 = [UIView new];
    [voiceView addSubview:voice1];
    [voice1 whc_AutoSize:0 top:0 right:0 bottom:0];
    [voice1 addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(touchAddVoice)]];
    UIView *vocal = [UIView new];
    vocal.backgroundColor = kBackgroundColor;
    vocal.layer.cornerRadius = kScaleWidth(24);
    UIImageView *addimg = [UIImageView qyFunc_markImageByName:@"+"];

    [vocal addSubview:addimg];
    addimg.whc_SizeWH(kScaleWidth(24)).whc_Center(0, 0);
    
    [voice1 addSubview:vocal];
    vocal.whc_SizeWH(kScaleWidth(48)).whc_CenterX(0).whc_TopSpace(kMargin16);

    UILabel *timeLab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14)];
    timeLab.text = @"录制5-30s的语音更容易接单~";
    [voice1 addSubview:timeLab];
    timeLab.whc_CenterX(0).whc_TopSpaceToView(kMargin16, vocal);
    
    
    UIView *voice2 = [UIView new];
    [voiceView addSubview:voice2];
    [voice2 whc_AutoSize:0 top:0 right:0 bottom:0];
    voice2.hidden = true;
    
    
    QYCLA_YZESkillSharingVoiceView *qyParm_voiceView = [[QYCLA_YZESkillSharingVoiceView alloc] initWithFrame4:CGRectMake(kMargin16, kMargin16, kScaleWidth(121), kScaleWidth(32))];
    self.qyParm_voiceView = qyParm_voiceView;
    [voice2 addSubview:qyParm_voiceView];
    UIButton *deleBnt = [UIButton new];
    [deleBnt setImage:kIMAGEMake(kHMD("icon_delete")) forState:UIControlStateNormal];

    [voice2 addSubview:deleBnt];
    deleBnt.whc_LeftSpaceToView(kScaleWidth(8), qyParm_voiceView).whc_CenterY(0);
    [deleBnt addTarget:self action:@selector(touchDelete) forControlEvents:UIControlEventTouchUpInside];
    


    
    voiceView.whc_Height(kScaleWidth(116));


    
    
    UILabel *lab4 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    lab4.text = @"技能";

    UIView *viewSkill = [UIView new];
    self.skillView = viewSkill;
    
    UIButton *svafBtn = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(14) title:@"保存发布"];
    UIButton *svafBtn2 = [UIButton newBtnByPram:kThemeColor font:kGlobelMediumFont(14) title:@"关闭集市"];
    [svafBtn setTitle:@"修改资料" forState:UIControlStateSelected];
    [svafBtn2 setTitle:@"开启集市" forState:UIControlStateSelected];
    [svafBtn addTarget:self action:@selector(touchUp:) forControlEvents:UIControlEventTouchUpInside];
    [svafBtn2 addTarget:self action:@selector(touchDown:) forControlEvents:UIControlEventTouchUpInside];
    self.upBtn = svafBtn;
    self.downBtn = svafBtn2;
    
    
    svafBtn.backgroundColor = kThemeColor;
    svafBtn.layer.cornerRadius = kScaleWidth(20);
    kCornerViewBorderRadius(svafBtn2, kScaleWidth(20), 1, kThemeColor);
    
    [scrView addSubview:lab1];
    [scrView addSubview:lab2];
    [scrView addSubview:textViewCtView];

    [scrView addSubview:lab3];
    [scrView addSubview:voiceView];
    [scrView addSubview:lab4];
    [scrView addSubview:viewSkill];
    [scrView addSubview:svafBtn];
    [scrView addSubview:svafBtn2];

    lab1.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(8));
    lab2.whc_LeftSpace(kMargin16).whc_TopSpaceToView(4, lab1);
    
    textViewCtView.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(8), lab2).whc_Height(kScaleWidth(144)).whc_Width(kScaleWidth(343));
    
    
    lab3.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kMargin16, textViewCtView);
    
    voiceView.whc_TopSpaceToView(kScaleWidth(8), lab3).whc_LeftSpace(kMargin16).whc_Width(kScaleWidth(343)).whc_Height(kScaleWidth(116));
    
    lab4.whc_TopSpaceToView(kMargin16, voiceView).whc_LeftSpace(kMargin16);
    
    
    viewSkill.whc_TopSpaceToView(kScaleWidth(8), lab4).whc_LeftSpace(kMargin16).whc_Width(kScaleWidth(343)).whc_Height(0);

    svafBtn.whc_Size(kScaleWidth(240), kScaleWidth(40)).whc_CenterXToView(0, viewSkill).whc_TopSpaceToView(kScaleWidth(40), viewSkill);
    svafBtn2.whc_SizeEqualView(svafBtn).whc_CenterXToView(0, svafBtn).whc_TopSpaceToView(kScaleWidth(8), svafBtn);

    [textViewCtView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];

    
}



@end
