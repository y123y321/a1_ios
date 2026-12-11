
#import "QYCLA_ReportBaseController.h"
#import "QYCLA_ReportTypeView.h"
#import "QYCLA_ReportContentView.h"
#import "QYCLA_Loading.h"
#import "QYCLA_StatusToast.h"
#import "QYCLA_AddPhotoView.h"
#import "QYCLA_UploadGroupImageTool.h"
#import "WHC_AutoLayout.h"



@interface QYCLA_ReportBaseController ()<YZEReportTypeViewDelegate, YZEReportContentViewDelegate>
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, weak) UILabel *qyParm_reportTitleLabel;
@property (nonatomic, weak) QYCLA_ReportTypeView *qyParm_reportTypeView;
@property (nonatomic, weak) QYCLA_ReportContentView *qyParm_reportContentView;
@property (nonatomic, weak) QYCLA_AddPhotoView *qyParm_reportPhotoView;
@property (nonatomic, weak) UIButton *qyParm_submitButton;
@property (nonatomic, copy) NSString *qyParm_reportType;
@property (nonatomic, copy) NSString *qyParm_reportContent;
@property (nonatomic, strong) NSMutableArray *qyParm_photoArray;

@property (nonatomic, strong) UIView *qyParm_headView;
@property (nonatomic, strong) UIView *qyParm_bodyView;

@property(nonatomic, copy) NSString *qyParm_titleType;

@property (nonatomic, strong) NSArray<UIButton *> *qyParm_butArray;

@end

@implementation QYCLA_ReportBaseController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.maxImagesCount = 3;
    self.allowPickingVideo = NO;
    self.uploadByself = YES;
    self.view.backgroundColor = [UIColor whiteColor];
    if (self.qyParm_isFenghao) {
        self.qyParm_titleType = @"封号";
    }else{
        self.qyParm_titleType = @"举报";
    }
    self.gk_navTitle = self.qyParm_titleType;

    [self qyFunc_setUpView];
    
    [self qyFunc_setData];
    
    return;
    [self qyFunc_addObserver];
}

- (void)qyFunc_addObserver {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillChangeFrameNotification object:nil];
}

- (void)keyboardWillChangeFrame:(NSNotification *)notification {
    
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGFloat duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    
    CGFloat qyParm_keyboardY = keyboardFrame.origin.y;
    
    
    [UIView animateWithDuration:duration animations:^{
        
        if (qyParm_keyboardY == kHeight) {
            self.scrollView.top = 0;
            
        } else {
            self.scrollView.top = qyParm_keyboardY - self.qyParm_reportContentView.bottom - kScaleWidth(40) - kNavigationBarHeight;
        }
    }];
    
}



- (void)qyFunc_setUpView {
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    [scrollView qyFunc_contentInsetAdjustmentBehavior];
    scrollView.bounces = YES;
    scrollView.backgroundColor = kBackgroundColor;
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
    
    
    UIView *qyParm_headView = [UIView new];
    self.qyParm_headView = qyParm_headView;
    [scrollView addSubview:qyParm_headView];
    
    
    if (!self.user_id.isNotBlank || self.qyParm_isFenghao) {
        UILabel *qyParm_reportTitleLabel = [[UILabel alloc] init];
        qyParm_reportTitleLabel.backgroundColor = kColor(0xffffff);
        qyParm_reportTitleLabel.textColor = kTitleColor666;
        qyParm_reportTitleLabel.font = kGlobelRegularFont(14);
        [qyParm_headView addSubview:qyParm_reportTitleLabel];
        self.qyParm_reportTitleLabel = qyParm_reportTitleLabel;
        

        QYCLA_ReportTypeView *qyParm_reportTypeView = [QYCLA_ReportTypeView qyFunc_reportTypeViewWithDelegate:self qyParm_isFenghao:self.qyParm_isFenghao];
        [qyParm_headView addSubview:qyParm_reportTypeView];
        self.qyParm_reportTypeView = qyParm_reportTypeView;

    }else{
        NSArray *arr1 = @[@"广告拉人",@"侮辱诋毁",@"政治敏感",@"低俗色情",@"涉嫌诈骗",@"脱离平台交易\n"];
        CGFloat left = kScaleWidth(24);
        CGFloat top = kScaleWidth(24);
        
        NSMutableArray *arrbtn = [NSMutableArray array];
        for (int i = 0; i<arr1.count; i++) {
            UIButton *but1 = [UIButton newBtnByPram:kTitleColor222 font:kGlobelRegularFont(14) title:arr1[i]];
            if (i == arr1.count-1) {
                UIButton *but232 = [UIButton newBtnByPram:kThemeColor font:kGlobelRegularFont(10) title:@"举报示列"];
                [but232 whc_AddBottomLine:1 lineColor:kThemeColor];
                [but1 addSubview:but232];
                but232.whc_CenterX(0).whc_BottomSpace(kScaleWidth(10)).whc_Height(kScaleWidth(14));
                [but232 addTarget:self action:@selector(touchRule) forControlEvents:UIControlEventTouchUpInside];
            }
            but1.titleLabel.numberOfLines = 0;
            [but1 setTitleColor:kWhiteColor forState:UIControlStateSelected];
            [but1 addTarget:self action:@selector(touchBtn:) forControlEvents:UIControlEventTouchUpInside];
            but1.layer.cornerRadius = 6;
            but1.layer.borderColor = kLineColor.CGColor;
            but1.layer.borderWidth = 1;
            [qyParm_headView addSubview:but1];
            but1.whc_Size(kScaleWidth(136), kScaleWidth(57)).whc_LeftSpace((i%2==0)? left:kScaleWidth(183)).whc_TopSpace(top);
            if (i%2 != 0) {
                top += kScaleWidth(12 + 57);
            }
            [arrbtn addObject:but1];
        }
        self.qyParm_butArray = arrbtn;
    }
    
    UIView *headView2 = [UIView new];
    self.qyParm_bodyView = headView2;
    [scrollView addSubview:headView2];

    QYCLA_ReportContentView *qyParm_reportContentView = [[QYCLA_ReportContentView alloc] init];
    qyParm_reportContentView.delegate = self;
    [headView2 addSubview:qyParm_reportContentView];
    self.qyParm_reportContentView = qyParm_reportContentView;
    
    QYCLA_AddPhotoView *qyParm_reportPhotoView = [[QYCLA_AddPhotoView alloc] init];;
    qyParm_reportPhotoView.titleLabel.text = [NSString stringWithFormat:@"图片反馈*（最多%ld张）", self.maxImagesCount];
    [headView2 addSubview:qyParm_reportPhotoView];
    self.qyParm_reportPhotoView = qyParm_reportPhotoView;
    
    UIButton *qyParm_submitButton = [[UIButton alloc] init];
    qyParm_submitButton.backgroundColor = kThemeColor;
    qyParm_submitButton.titleLabel.font = kGlobelRegularFont(16);
    [qyParm_submitButton setTitle:@"提交" forState:UIControlStateNormal];
    [qyParm_submitButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    [qyParm_submitButton addTarget:self action:@selector(qyFunc_touchSubmit) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_submitButton];
    self.qyParm_submitButton = qyParm_submitButton;
    
    
    qyParm_headView.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
    qyParm_headView.layer.cornerRadius = 12;
    qyParm_headView.layer.shadowColor = [UIColor colorWithRed:43/255.0 green:39/255.0 blue:58/255.0 alpha:0.02].CGColor;
    qyParm_headView.layer.shadowOffset = CGSizeMake(0,0);
    qyParm_headView.layer.shadowOpacity = 1;
    qyParm_headView.layer.shadowRadius = 4;
    qyParm_headView.layer.masksToBounds = true;
    
    headView2.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
    headView2.layer.cornerRadius = 12;
    headView2.layer.shadowColor = [UIColor colorWithRed:43/255.0 green:39/255.0 blue:58/255.0 alpha:0.02].CGColor;
    headView2.layer.shadowOffset = CGSizeMake(0,0);
    headView2.layer.shadowOpacity = 1;
    headView2.layer.shadowRadius = 4;
    headView2.layer.masksToBounds = true;

}

- (void)qyFunc_setData {
    
    if (self.user_id.isNotBlank) {
        self.qyParm_reportTitleLabel.text = [NSString stringWithFormat:@"%@%@",self.qyParm_titleType, self.nickname];
    }
    if (self.room_id.isNotBlank) {
        self.qyParm_reportTitleLabel.text = [NSString stringWithFormat:@"举报%@的房间", self.nickname];
    }
    
    
    NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:self.qyParm_reportTitleLabel.text color:kTitleColor999 font:kRegularF14];
    

    
    NSRange range = [self.qyParm_reportTitleLabel.text rangeOfString: self.nickname];

    [att1 yy_setColor:kThemeColor range:range];
    self.qyParm_reportTitleLabel.attributedText = att1;
    
    
    NSMutableAttributedStringModel *defaultText = [NSMutableAttributedStringModel qyFunc_modelWithAttributedDic:@{NSForegroundColorAttributeName : [UIColor redColor]} qyParm_attributedString:@"*"];




    
    self.qyParm_reportPhotoView.titleLabel.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithAttributedArray:@[defaultText] text:self.qyParm_reportPhotoView.titleLabel.text];
    
}


- (void)qyFunc_touchSubmit {
    

    
    if (!self.qyParm_reportType.isNotBlank) {
        if (self.qyParm_isFenghao) {
            [Toast showTipsViewWithString:@"请选择封号天数"];
        }else{
            [Toast showTipsViewWithString:@"请选择举报类型"];
        }
        return;
    }
    
    if (!self.qyParm_reportContent.isNotBlank) {
        [Toast showTipsViewWithString:[NSString stringWithFormat:@"请补充%@原因",self.qyParm_titleType]];
        return;
    }
    if (self.selectedAssets.count <= 0 && !self.qyParm_isFenghao) {
        [Toast showTipsViewWithString:@"请上传违规证据图"];
        return;
    }
    
    if (self.selectedAssets.count <= 0) {
        [self postInfo:@""];



    } else {
        kWeakObj(self);
        [QYCLA_UploadGroupImageTool qyFunc_uploadImageWithAssets:self.selectedAssets protos:self.selectedPhotos qySucHandler:^(NSString * _Nonnull urls) {
            
            kStrongObj(self);
            [self postInfo:urls];
        }];
    }
    
    
    
    
    
}

- (void)postInfo :(NSString *)urls{
    if (self.qyParm_isFenghao) {
        [self fenghaoPostInfo:urls];
    }else{
        [self reportPostInfo:urls];
    }
}

- (void)fenghaoPostInfo :(NSString *)urls{
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    NSString *urlPath = kHMD("user/user/forbidAccount");

    parameters[kHMD("to_user_id")] = self.user_id;

    parameters[kHMD("duration")] = self.qyParm_reportType;


    parameters[@"desc"] = self.qyParm_reportContent;

    if (urls.isNotBlank && urls.length > 0) {
        parameters[kHMD("images")] = urls;

    }
    [[RequestManager shareInstance] qyFunc_requestWithPath:urlPath pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        QYCLA_StatusToast *toast = [QYCLA_StatusToast qyFunc_showSuccessWithTitle:@"提交成功" message:@"已封号"];
        [toast qyFunc_showView];
        [self.navigationController popViewControllerAnimated:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (void)reportPostInfo :(NSString *)urls{
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    NSString *urlPath;
    if (self.user_id.isNotBlank) {
        parameters[kHMD("to_user_id")] = self.user_id;

        urlPath = kHMD("user/user/addReport");

    } else if (self.room_id.isNotBlank) {
        parameters[@"room_id"] = self.room_id;
        urlPath = kHMD("live/room/addReport");

    }
    parameters[kHMD("report_title")] = self.qyParm_reportType;

    parameters[kHMD("report_content")] = self.qyParm_reportContent;

    if (urls.isNotBlank && urls.length > 0) {
        parameters[kHMD("report_images")] = urls;
    }
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:urlPath pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        QYCLA_StatusToast *toast = [QYCLA_StatusToast qyFunc_showSuccessWithTitle:@"提交成功" message:@"感谢您对我们的支持与信任，我们将尽快为您解决！"];
        [toast qyFunc_showView];
        
        [self.navigationController popViewControllerAnimated:YES];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];

}

- (void)touchRule {
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:kHMD("https://show.tiantongkeji.cn/#/reportExample")];
    
}

- (void)touchBtn:(UIButton *)sender {
    sender.selected = !sender.selected;
    if (sender.selected) {
        sender.layer.borderWidth = 0;
        [sender setBackgroundColor:kThemeColor];
    }else{
        sender.layer.borderWidth = 1;
        [sender setBackgroundColor:kWhiteColor];
    }
    
    NSMutableArray *arr = [NSMutableArray new];
    for (UIButton *model in self.qyParm_butArray) {
        if (model.selected) {
            [arr addObject:model.titleLabel.text];
        }
    }
    if (arr.count > 0) {
        [self qyFunc_reportTypeViewDidSelectReportType:[arr componentsJoinedByString:@","]];

    }

}


- (void)qyFunc_reportTypeViewDidSelectReportType:(NSString *)qyParm_reportType {
    self.qyParm_reportType = qyParm_reportType;
}
- (void)qyFunc_reportContentViewDidSentReportContent:(NSString *)content {
    self.qyParm_reportContent = content;
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    self.scrollView.frame = CGRectMake(0, kNavigationBarHeight, kWidth, kHeight - kNavigationBarHeight);
    
    CGFloat wdth = kWidth - kMargin16*2;
    CGFloat reportTitleLabelX = 0;
    CGFloat reportTitleLabelY = -1;
    CGFloat reportTitleLabelW = wdth;
    CGFloat reportTitleLabelH = kScaleWidth(52);
    self.qyParm_reportTitleLabel.frame = CGRectMake(kMargin16, reportTitleLabelY, reportTitleLabelW, reportTitleLabelH);
    
    NSInteger line = (self.qyParm_reportTypeView.qyParm_reportArray.count + COLUMN_COUNT - 1) / COLUMN_COUNT;
    
    CGFloat reportTypeViewX = 0;
    CGFloat reportTypeViewY = self.qyParm_reportTitleLabel.bottom + LINE_SPACING;
    CGFloat reportTypeViewW = wdth;
    CGFloat reportTypeViewH = self.qyParm_reportTypeView.qyParm_lineCount * (ITEM_HEIGHT + LINE_SPACING) - LINE_SPACING;
    self.qyParm_reportTypeView.frame = CGRectMake(reportTypeViewX, reportTypeViewY, reportTypeViewW, reportTypeViewH);
    
    self.qyParm_headView.frame = CGRectMake(kMargin16, kScaleWidth(8), wdth, self.qyParm_reportTypeView.bottom);
    if (self.user_id.isNotBlank || !self.qyParm_isFenghao) {
        self.qyParm_headView.height = kScaleWidth(243);
    }
    CGFloat reportContentViewX = 0;
    CGFloat reportContentViewY = 0;
    CGFloat reportContentViewW = wdth;
    CGFloat reportContentViewH = kScaleWidth(125);
    self.qyParm_reportContentView.frame = CGRectMake(reportContentViewX, reportContentViewY, reportContentViewW, reportContentViewH);
    
    CGFloat reportPhotoViewX = 0;
    CGFloat reportPhotoViewY = self.qyParm_reportContentView.bottom;
    CGFloat reportPhotoViewW = wdth;
    CGFloat reportPhotoViewH = kScaleWidth(120);
    self.qyParm_reportPhotoView.frame = CGRectMake(reportPhotoViewX, reportPhotoViewY, reportPhotoViewW, reportPhotoViewH);
    self.qyParm_bodyView.frame = CGRectMake(kMargin16, self.qyParm_headView.bottom+ kScaleWidth(16), wdth, self.qyParm_reportPhotoView.bottom);

    
    CGFloat submitButtonW = kScaleWidth(183);
    CGFloat submitButtonH = kScaleWidth(44);
    CGFloat submitButtonX = (self.view.width - submitButtonW) * 0.5;
    CGFloat submitButtonY = self.view.height - submitButtonH - kScaleWidth(50) - kSafeAreaBottomHeight;
    self.qyParm_submitButton.frame = CGRectMake(submitButtonX, submitButtonY, submitButtonW, submitButtonH);
    [self.qyParm_submitButton qyFunc_cornerAllCornersWithCornerRadius:submitButtonH * 0.5];
    
    self.scrollView.contentSize = CGSizeMake(0, MAX(self.qyParm_reportPhotoView.bottom, self.view.height));
}


- (NSMutableArray *)qyParm_photoArray {
    
    if (!_qyParm_photoArray) {
        _qyParm_photoArray = [NSMutableArray array];
    }
    return _qyParm_photoArray;
}

- (void)dealloc {
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    kLog(@"---%@销毁了", self);
}

@end
