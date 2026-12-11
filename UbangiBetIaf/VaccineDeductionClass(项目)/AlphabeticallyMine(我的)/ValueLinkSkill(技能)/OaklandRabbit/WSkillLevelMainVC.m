
#import "WSkillLevelMainVC.h"
#import "QYCLA_BaseGradeFoodView.h"
#import "WHC_AutoLayout.h"
#import "WHome3ViewModel.h"
#import "QYCLA_SkillModel.h"

#import "LEEAlert.h"
#import "SYRingProgressView.h"


@interface WSkillLevelProgressView:UIView
@property(nonatomic, strong) SYRingProgressView *progressView;
@property(nonatomic, strong) UILabel *qyParm_titleLab;
@property(nonatomic, strong) UILabel *qyParm_topLab;
@property(nonatomic, strong) UILabel *qyParm_upLab;
@end

@implementation WSkillLevelProgressView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    CGFloat www = kScaleWidth(343/4);
    CGFloat x = (www - kScaleWidth(45))/2;
    SYRingProgressView *progress = [[SYRingProgressView alloc] initWithFrame:CGRectMake(x, kScaleWidth(6), kScaleWidth(45), kScaleWidth(45))];
    progress.backgroundColor = [UIColor clearColor];
    [self addSubview:progress];
    self.progressView = progress;
    progress.lineColor = kThemeAlphaColor(0.1);
    progress.lineWidth = 5;
    progress.lineRound = YES;
    progress.colorsGradient = @[kThemeColor2, kThemeColor3];
    progress.showGradient = YES;
    progress.isClockwise = YES;
    progress.startAngle = -270.0;
    progress.endAngle = 90.0;

    [progress initializeProgress];
    
    progress.progress = 0;
    
    UILabel *lab = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(10)];
    self.qyParm_titleLab = lab;
    [self addSubview:lab];
    lab.whc_CenterX(0).whc_TopSpaceToView(10, progress);
    
    UILabel *line = [UILabel new];
    line.backgroundColor = kThemeColor;
    [self addSubview:line];
    line.whc_CenterToView(CGPointZero, progress).whc_Size(kScaleWidth(21), 1);
    UILabel *lab2 = [UILabel newLabByColor:kThemeColor font:kGlobelDINABoldFont(10)];
    self.qyParm_topLab = lab2;
    [self addSubview:lab2];
    lab2.whc_CenterX(0).whc_BottomSpaceToView(0, line);
    UILabel *lab5 = [UILabel newLabByColor:kThemeColor font:kGlobelDINABoldFont(10)];
    self.qyParm_upLab = lab5;
    [self addSubview:lab5];
    lab5.whc_CenterX(0).whc_TopSpaceToView(0, line);
}

@end


@interface WSkillLevelMainVC ()<UIScrollViewDelegate>

@property(nonatomic, strong) UIView *qyParm_headView;
@property (strong, nonatomic) UIImageView *qyParm_leftImgView;

@property(nonatomic, strong) UIImageView *qyParm_proessView;


@property(nonatomic, strong) UIScrollView *qyParm_mainScrollView;
@property(nonatomic, strong) UIScrollView *centerScrollView;

@property(nonatomic, strong) NSArray *dataSourceArr;

@property(nonatomic, strong) UILabel *qyParm_tipsLab;

@property(nonatomic, strong) NSArray *rule;
@property(nonatomic, copy) NSString *descDetail;
@end

@implementation WSkillLevelMainVC

- (void)viewDidLoad {
    [super viewDidLoad];


    self.gk_navTitle = @"我的等级";
    UIScrollView *mainSroll = [UIScrollView new];
    mainSroll.backgroundColor = kBackgroundColor;
    [self.view addSubview:mainSroll];
    mainSroll.showsVerticalScrollIndicator = false;
    [mainSroll setContentSize:CGSizeMake(kWidth, kHeight)];
    [mainSroll whc_AutoSize:0 top:0 right:0 bottom:0];
    
    [mainSroll addSubview:self.qyParm_headView];
    self.qyParm_headView.whc_TopSpace(0).whc_LeftSpace(0).whc_Width(kWidth).whc_Height(kScaleWidth(256));
    self.qyParm_mainScrollView = mainSroll;
    
    
    UIScrollView *scrView = [UIScrollView new];
    scrView.delegate = self;
    scrView.pagingEnabled = true;
    scrView.clipsToBounds = NO;
    [mainSroll addSubview:scrView];
    scrView.whc_TopSpaceToView(kScaleWidth(10), self.qyParm_headView).whc_LeftSpace(kMargin16).whc_Width(kScaleWidth(343 + 12)).whc_Height(kScaleWidth(175));
    scrView.showsHorizontalScrollIndicator = false;
    self.centerScrollView = scrView;
    
    
    
    
    UIView *bottomView = [UIView new];
    bottomView.backgroundColor = kWhiteColor;
    [mainSroll addSubview:bottomView];
    bottomView.whc_TopSpaceToView(kMargin16, scrView).whc_LeftSpace(kMargin16).whc_Width(kWidth-kMargin16*2).whc_Height(kScaleWidth(160));
    bottomView.tag = 999999;
    kCornerViewBorderRadius(bottomView, kScaleWidth(12), 0, [UIColor clearColor]);
    UILabel *titlalbBotm = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(12)];
    [bottomView addSubview:titlalbBotm];
    titlalbBotm.text = @"完成以下4个条件即可晋升下一级";
    titlalbBotm.whc_TopSpace(kMargin16).whc_LeftSpace(kMargin16);
    titlalbBotm.tag = 12334;
    
    UIButton *wehnhaoBnt = [UIButton new];
    [wehnhaoBnt setImage:kIMAGEMake(kHMD("home_right_wenhao_black")) forState:UIControlStateNormal];
    [bottomView addSubview:wehnhaoBnt];
    wehnhaoBnt.whc_RightSpace(kMargin16).whc_CenterYToView(0, titlalbBotm);
    [wehnhaoBnt addTarget:self action:@selector(clickWenhao) forControlEvents:UIControlEventTouchUpInside];
    
    CGFloat www = kScaleWidth(343/4);
    CGFloat left = 0;
    for (int i = 0; i<4; i++) {
        WSkillLevelProgressView *view = [WSkillLevelProgressView new];
        view.tag = 777+ i;
        [bottomView addSubview:view];
        view.whc_LeftSpace(left).whc_TopSpace(kScaleWidth(58)).whc_Width(www).whc_BottomSpace(kMargin16);
        left += www;
    }

    
    
    
    UIView *ruleView = [UIView new];
    ruleView.backgroundColor = kWhiteColor;
    UILabel *ruleTltab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    [ruleView addSubview:ruleTltab];
    ruleTltab.whc_CenterX(0).whc_TopSpace(kMargin16);
    ruleTltab.text = @"升级攻略";
    
    UILabel *qyParm_tipsLab = [UILabel new];
    qyParm_tipsLab.numberOfLines = 0;
    [ruleView addSubview:qyParm_tipsLab];
    
    qyParm_tipsLab.whc_LeftSpace(kScaleWidth(16)).whc_HeightAuto().whc_TopSpaceToView(0, ruleTltab).whc_RightSpace(kMargin16);
    self.qyParm_tipsLab = qyParm_tipsLab;
    
    [mainSroll addSubview:ruleView];
    ruleView.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kMargin16, bottomView).whc_Width(kWidth - kMargin16*2).whc_BottomSpaceEqualViewOffset(qyParm_tipsLab, -kMargin16);
    ruleView.tag = 88888888;
    kCornerViewBorderRadius(ruleView, kScaleWidth(12), 0, [UIColor clearColor]);
    
    
    [self initDataSource];
    

}

- (void)setBottomRuleStr:(NSArray *)rule {
    self.rule = rule;
    
    UIColor *color1 = kTitleColor222;
    UIColor *color12 = kTitleColor666;
    UIFont *font13 = kGlobelRegularFont(12);
    NSMutableAttributedString *str = [[NSMutableAttributedString alloc]init];
    for (NSDictionary *dic in self.rule) {
        [str yy_appendString:@"\n"];



        [str appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:dic[kHMD("title")] color:color1 font:font13]];

        [str yy_appendString:@"\n"];



        [str appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:dic[@"text"] color:color12 font:font13]];

        [str yy_appendString:@"\n"];


    }
    str.yy_lineSpacing = 6;
    [self.qyParm_tipsLab setAttributedText:str];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.qyParm_mainScrollView.contentSize = CGSizeMake(kWidth, [self.qyParm_mainScrollView viewWithTag:88888888].whc_maxY);
    });
}

- (void)clickWenhao {
    if (!self.descDetail.isNotBlank) {
        return;
    }
    UIColor *color1 = kTitleColor222;
    UIColor *color12 = kTitleColor666;
    UIFont *font1 = kGlobelMediumFont(14);
    UIFont *font13 = kGlobelRegularFont(14);
    NSMutableAttributedString *str = [QYCLA_YZEGlobalTool qyFunc_markString:self.descDetail color:kTitleColor666 font:kGlobelRegularFont(14)];
    
    LEEAlert.alert.config.LeeAddTitle(^(UILabel * _Nonnull label) {
        label.text = @"升级说明";
        label.font = kGlobelMediumFont(16);
        label.textColor = kTitleColor222;
    })
    .LeeAddContent(^(UILabel * _Nonnull label) {
        label.attributedText = str;
        label.textAlignment = NSTextAlignmentCenter;
    })
    .LeeClickBackgroundClose(true)
    .LeeShow();
}

- (void)initDataSource {
    
    MJWeakSelf
    [WHome3ViewModel getPriceDataSuccessHandler:^(id  _Nonnull result) {
        NSArray *arr = result[@"d"][@"list"];



        XZTechnicianUserLevelModel *userLevel = [XZTechnicianUserLevelModel yy_modelWithDictionary:result[@"d"][kHMD("user_level")]];



        arr = [NSArray yy_modelArrayWithClass:[XZTechnicianUserLevelModel class] json:arr.yy_modelToJSONString];
        weakSelf.dataSourceArr = arr;
        [weakSelf refreshModel:userLevel :arr];
    }];
}

- (void)initDataSource2:(NSInteger)index {
    
    QYCLA_BaseGradeFoodView *view = [self.centerScrollView viewWithTag:index+777];
    if (view.isRequest) {
        if (view.taskData!=nil) {
            [self updateBottomTask:view.taskData];
        }
        return;
    }
    view.isRequest = true;
    MJWeakSelf
    XZTechnicianUserLevelModel *model = self.dataSourceArr[index];
    [view.titleImg setImage:kIMAGEMake([model.technician_level_level qyFunc_returnSkillLevelImageName])];
    

    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("technician/user/getLevelPrivilege") pamameters:@{kHMD("level"):model.technician_level_level} qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *list = responseObject[@"d"][@"list"];



        NSArray *ar1r = [NSArray yy_modelArrayWithClass:[XZTechnicianUserLevelModel class] json:list.yy_modelToJSONString];
        view.data = ar1r;
        NSArray *ar1r2 = [NSArray yy_modelArrayWithClass:[XZTechnicianUserLevelTaskModel class] json:[responseObject[@"d"][kHMD("upgrade_task_list")]yy_modelToJSONString]];



        view.taskData = ar1r2;
        [weakSelf updateBottomTask:ar1r2];
        if (weakSelf.rule == nil) {
            [weakSelf setBottomRuleStr:responseObject[@"d"][kHMD("rule")]];


        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView{
    NSInteger index = round(scrollView.contentOffset.x/ scrollView.frame.size.width);
    [self initDataSource2:index];

    UIView *bottView = [self.qyParm_mainScrollView viewWithTag:999999];
    UILabel *lab = [bottView viewWithTag:12334];
    if (index == self.dataSourceArr.count-1) {
        lab.text = @"更多权益正在升级中...";
    }else{
        lab.text = @"完成以下4个条件即可晋升下一级";
    }

}

- (void)refreshModel:(XZTechnicianUserLevelModel *)model :(NSArray *)arr{
    self.qyParm_leftImgView.image = [UIImage imageNamed:[model.technician_user_level qyFunc_returnSkillLevelImageName]];
    
    
    NSMutableArray *arr23 = [NSMutableArray array];
    NSInteger row = 0;
    for (int i = 0; i<arr.count; i++) {
        XZTechnicianUserLevelModel *model2 = arr[i];
        
        UILabel *lab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
        lab.textAlignment = NSTextAlignmentCenter;
        NSString *str = model2.technician_level_name;
        if ([str containsString:@"/"]) {



            NSArray *arr = [str componentsSeparatedByString:@"/"];



            if ([[QYCLA_UserDefaults qyFunc_getUserModel].user_gender isEqualToString:kMale]) {


                str = arr[0];
            }else{
                str = arr[1];
            }
        }
        lab.text = [NSString stringWithFormat:@"V%@%@",model2.technician_level_level,str];
        
        if (model2.technician_level_level.intValue <= model.technician_user_level.intValue) {
            lab.textColor = kThemeColor;
            row = i;
        }
        [[self.qyParm_headView viewWithTag:99999] addSubview:lab];
        [arr23 addObject:lab];
    }
    [arr23 mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:0 leadSpacing:kScaleWidth(16) tailSpacing:kScaleWidth(16)];
    [arr23 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo([self.qyParm_headView viewWithTag:99999].mas_bottom).offset(-kScaleWidth(18));
    }];

    row += 1;
    
    CGFloat w = kScaleWidth(311);

    if (row != arr.count) {
        CGFloat w12 = kScaleWidth(311)/arr.count;
        w =  w12 * row;
        w -= w12/2;
    }

    [self.qyParm_proessView setImage:[UIImage backGradualImageBySize:CGSizeMake(w, kScaleWidth(8))]];

    
    
    self.centerScrollView.contentSize = CGSizeMake(kScaleWidth(343 + 12)*arr.count, kScaleWidth(175));
    

    

    NSArray *colorArr = @[kColor(0xFF8CC2),kColor(0xA176FF),kColor(0xFF7979),kColor(0x4EC4F6),kColor(0xF6B742)];
    CGFloat left = 0;
    for (int i = 0; i<arr.count; i++) {
        QYCLA_BaseGradeFoodView *view = [QYCLA_BaseGradeFoodView new];
        view.tag = i + 777;
        [self.centerScrollView addSubview:view];
        view.whc_LeftSpace(left).whc_TopSpace(0).whc_Size(kScaleWidth(343), kScaleWidth(170));
        left += kScaleWidth(343+12);
        [view setBackgroundColor:colorArr[MIN(i, colorArr.count-1)]];
        kCornerViewBorderRadius(view, kScaleWidth(12), 0, [UIColor clearColor]);

    }
    if (arr.count > 0) {
        if (row -1 == 0)
            [self initDataSource2:0];
        else
            [self.centerScrollView setContentOffset:CGPointMake(kScaleWidth(343+12) * (row-1), 0) animated:false];
    }
}


- (void)updateBottomTask:(NSArray *)arr {
    UIView *bottView = [self.qyParm_mainScrollView viewWithTag:999999];
    
    if (arr.count > 0) {
        CGFloat top =  kScaleWidth(10);
        NSString *str = @"";


        for (int i = 0; i<4; i++) {
            XZTechnicianUserLevelTaskModel *modle = arr[i];
            WSkillLevelProgressView *view = [bottView viewWithTag:777 + i];
            view.qyParm_titleLab.text = modle.name;
            view.qyParm_topLab.text = modle.my_score;
            view.qyParm_upLab.text = modle.level_score;
            
            CGFloat pro = [modle.my_score floatValue] / [modle.level_score floatValue];
            view.progressView.progress = pro;
            
            str = [str stringByAppendingString:modle.desc];
            str = [str stringByAppendingString:@"\n"];


        }
        self.descDetail = str;
    }
}



- (UIView *)qyParm_headView{
    if (!_qyParm_headView) {
        UIView *view = [UIView new];
        
        
        UIView *bgCtView = [[UIView alloc] init];
        bgCtView.tag = 99999;
        bgCtView.backgroundColor = kWhiteColor;
        [view addSubview:bgCtView];
        kCornerViewBorderRadius(bgCtView, kScaleWidth(12), 0, [UIColor clearColor]);
        
        CGFloat wh = kScaleWidth(100);

        QYCLA_BUserImageView *img = [QYCLA_BUserImageView new];
        img.contentMode = UIViewContentModeScaleAspectFill;

        [view addSubview:img];
        [img qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];

        [bgCtView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(img.mas_bottom).offset(-kScaleWidth(50));
            make.left.offset(kMargin16);
            make.right.offset(-kMargin16);
            make.height.offset(kScaleWidth(180));
        }];
        
        [img mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.offset(kScaleWidth(8));
            make.centerX.equalTo(view);
            make.size.mas_equalTo(CGSizeMake(wh, wh));
        }];
        kCornerViewBorderRadius(img, kScaleWidth(50), 0, [UIColor clearColor]);

        
        UILabel *qyParm_nameLab = [UILabel new];
        qyParm_nameLab.textColor = kTitleColor222;
        qyParm_nameLab.font = kGlobelMediumFont(14);
        [bgCtView addSubview:qyParm_nameLab];

        qyParm_nameLab.text = [[QYCLA_UserDefaults qyFunc_getUserModel].user_nickname stringByAppendingString:kHMD("           ")];


        UIImageView *qyParm_leftImgView = [[UIImageView alloc] init];
        [bgCtView addSubview:qyParm_leftImgView];
        
        qyParm_nameLab.whc_CenterX(0).whc_TopSpace(kScaleWidth(58));
        qyParm_leftImgView.whc_RightSpaceEqualView(qyParm_nameLab).whc_CenterYToView(0, qyParm_nameLab);
        self.qyParm_leftImgView = qyParm_leftImgView;
        
        
        UIView *priView1 = [UIView new];
        priView1.backgroundColor = kThemeAlphaColor(0.1);
        priView1.layer.masksToBounds = true;
        priView1.layer.cornerRadius = kScaleWidth(4);
        [bgCtView addSubview:priView1];
        priView1.whc_TopSpaceToView(kScaleWidth(30), qyParm_nameLab).whc_CenterX(0).whc_Size(kScaleWidth(311), kScaleWidth(8));
        
        UIImageView *ipriview2 = [UIImageView new];
        [bgCtView addSubview:ipriview2];
        ipriview2.whc_CenterYToView(0, priView1).whc_LeftSpaceEqualView(priView1);
        self.qyParm_proessView = ipriview2;
        [ipriview2 setImage:[UIImage backGradualImageBySize:CGSizeMake(kScaleWidth(18), kScaleWidth(8))]];
        
        UIImageView *nowimg= [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("mine_skill_level_now_icon"))];

        [bgCtView addSubview:nowimg];
        nowimg.whc_CenterYToView(0, priView1).whc_LeftSpaceToView(-kScaleWidth(13), ipriview2);
        

        
        _qyParm_headView = view;
    }
    return _qyParm_headView;
}



@end
