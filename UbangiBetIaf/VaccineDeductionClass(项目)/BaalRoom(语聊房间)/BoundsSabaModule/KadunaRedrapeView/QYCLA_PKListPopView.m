
#import "QYCLA_PKListPopView.h"

#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_PKListBaseVC.h"
#import "QYCLA_PKRulePopView.h"
#import "LEEAlert.h"
#import "QYCLA_CustomButton.h"

@interface QYCLA_PKListPopView ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) NSArray *qyParm_categoryArr;

@property (nonatomic, copy) NSString * _Nonnull url;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property(nonatomic, strong) UIImageView *topHeadImg;
@property(nonatomic, strong) UILabel *topHeadLab1;
@property(nonatomic, strong) UILabel *topHeadLab2;

@property(nonatomic, strong) UIImageView *topBgImg;

@end

@implementation QYCLA_PKListPopView

-(instancetype)init {
   if (self == [super init]) {
       
       [self initUI];

   }
   return self;
}

- (void)showRule {
    self.url = @"1、你在使用本功能时，可在PK大厅中选择想要发起PK的主播，对TA发送邀请；\n2、PK时间分为热门时间与普通时间，热门时间为每日的20:00-22:00，热门时间段内将限制pk次数，每天此时间段内PK次数为2次，消耗之后将无法发起PK；普通时间为每日除热门时间之外的时间，普通时间段内PK则没有限制；\n3、为了保护未成年人合法权益，未成年人请勿使用本功能；\n4、使用本功能过程中应自觉遵守法律法规的要求，禁止任何形式的暴力、色情、侮辱、谩骂等违反法律法规、政策以及公序良俗，干扰本平台正常运营（包括但不限于恶意或频繁发起连线)或侵犯其他用户或第三方合法权益的行为，一旦发现违法或违规行为，本平台有权根据《用户服务协议》中的相关规定视情况采取立即断播、暂时或永久封禁匹配权限、暂时或永久封禁直播权限乃至封禁帐号等管理措施；\n5、最终解释权归平台所有制；\n3、为了保护未成年人合法权益，未成年人请勿使用本功能；\n4、使用本功能过程中应自觉遵守法律法规的要求，禁止任何形式的暴力、色情、侮辱、谩骂等违反法律法规、政策以及公序良俗，干扰本平台正常运营（包括但不限于恶意或频繁发起连线)或侵犯其他用户或第三方合法权益的行为，一旦发现违法或违规行为，本平台有权根据《用户服务协议》中的相关规定视情况采取立即断播、暂时或永久封禁匹配权限、暂时或永久封禁直播权限乃至封禁帐号等管理措施；\n5、最终解释权归平台所有制；\n3、为了保护未成年人合法权益，未成年人请勿使用本功能；\n4、使用本功能过程中应自觉遵守法律法规的要求，禁止任何形式的暴力、色情、侮辱、谩骂等违反法律法规、政策以及公序良俗，干扰本平台正常运营（包括但不限于恶意或频繁发起连线)或侵犯其他用户或第三方合法权益的行为，一旦发现违法或违规行为，本平台有权根据《用户服务协议》中的相关规定视情况采取立即断播、暂时或永久封禁匹配权限、暂时或永久封禁直播权限乃至封禁帐号等管理措施；\n5、最终解释权归平台所有。";
    UIView *rule = [UIView new];
    rule.size = CGSizeMake(kScaleWidth(314), kScaleWidth(472));
    UIImageView *imgg = [UIImageView qyFunc_markImageByName:@"pk_rule1"];
    [rule addSubview:imgg];
    [imgg whc_AutoSize:0 top:0 right:0 bottom:0];
    
    UIButton *righBtn = [UIButton new];
    [righBtn setBackgroundImage:kIMAGEMake(@"pk_rule2") forState:UIControlStateNormal];
    [rule addSubview:righBtn];
    righBtn.whc_Size(kScaleWidth(40), kScaleWidth(27)).whc_RightSpace(0).whc_TopSpace(kScaleWidth(12));
    [righBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [QYCLA_YZEGlobalTool qyFunc_closeLee];
    }];
    UITextView *texview = [UITextView new];
    texview.font = kGlobelRegularFont(12);
    texview.textColor = kColor(0xE6E9FF);
    texview.editable = false;
    texview.backgroundColor = [UIColor clearColor];

    texview.text = self.url;
    [rule addSubview:texview];
    [texview whc_AutoSize:kMargin15 top:kScaleWidth(83) right:kMargin15 bottom:kScaleWidth(40)];
    
//    pk_rule1
//    QYCLA_PKRulePopView *view = [QYCLA_PKRulePopView new];
//    view.url = self.url;
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    . LeeHeaderColor([UIColor clearColor])
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = rule;
        custom.positionType = LEECustomViewPositionTypeCenter;
    })
    .LeeMaxWidth(rule.width)
    .LeeClickBackgroundClose(YES)
    .LeeShow();

}

- (void)initUI {
    
    UIView *botvIEW = [UIView new];
    [self addSubview:botvIEW];
//    botvIEW.backgroundColor = kColor(0x040629);
    botvIEW.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(340));

    _topBgImg = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"pk_list_left_title_bg"]];
    [botvIEW addSubview:_topBgImg];
    _topBgImg.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(40));
    
    _titles = @[@"      发起PK",@"接受PK"];
    

    
    
    UIImageView *tophead = [UIImageView qyFunc_markImageByName:@"pk_list_head1"];
    [self addSubview:tophead];
    tophead.whc_Size(kWidth, kScaleWidth(41)).whc_BottomSpaceToView(0, botvIEW).whc_CenterX(0);
    self.topHeadImg = tophead;
    self.topHeadImg.hidden = YES;

    QYCLA_CustomButton *wenhabtn = [QYCLA_CustomButton new];
//    [wenhabtn setQyParm_customType:YZECustomTypeTitleLeftImageRightCenter];
//    [wenhabtn setMargin:3];
//    [wenhabtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
//    [wenhabtn.titleLabel setFont:kGlobelRegularFont(10) ];
//    [wenhabtn setTitle:@"PK玩法说明" forState:UIControlStateNormal];
    
//    [wenhabtn setImage:[[kIMAGEMake(@"home_right_wenhao") kkkimageWithTintColor:kWhiteColor] imageByResizeToSize:CGSizeMake(kScaleWidth(13), kScaleWidth(13))] forState:UIControlStateNormal];
    [wenhabtn setImage:kIMAGEMake(@"pk_result_tag") forState:UIControlStateNormal];
    [wenhabtn addTarget:self action:@selector(showRule) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:wenhabtn];

    wenhabtn.whc_Size(kScaleWidth(86), kScaleWidth(23)).whc_BottomSpaceToView(kScaleWidth(3.5), botvIEW).whc_RightSpace(kScaleWidth(11));
    
    
    UILabel *toplab1 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(10)];
    [self addSubview:toplab1];
    self.topHeadLab1 = toplab1;
    toplab1.whc_LeftSpace(kScaleWidth(16)).whc_CenterYToView(0, wenhabtn);
    
    UILabel *toplab2 = [UILabel newLabByColor:kRGBColor(0xffffff, 0.8) font:kGlobelRegularFont(10)];
    [self addSubview:toplab2];
    self.topHeadLab2 = toplab2;
    toplab2.whc_CenterX(0).whc_BottomSpaceEqualViewOffset(tophead, kScaleWidth(10)).whc_Height(kScaleWidth(17));

    self.topHeadLab1.hidden = YES;
    self.topHeadLab2.hidden = YES;
    
    [botvIEW addSubview:self.qyParm_categoryView];
    [botvIEW addSubview:self.qyParm_listContainerView];

    
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    self.qyParm_listContainerView.whc_Height(kScaleWidth(300)).whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0);
    self.qyParm_categoryView.whc_Height(kScaleWidth(40)).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpaceToView(0, self.qyParm_listContainerView);

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_categoryView selectItemAtIndex:self.index];
        if(self.index == 1){
            self.topBgImg.image = [UIImage imageNamed:@"pk_list_right_title_bg"];
        }else{
            self.topBgImg.image = [UIImage imageNamed:@"pk_list_left_title_bg"];
        }
    });
    
    
    UIImageView *pkIcon = [UIImageView qyFunc_markImageByName:@"pk_list_top_icon"];
    [botvIEW addSubview:pkIcon];
    
    pkIcon.whc_LeftSpace(kScaleWidth(55)).whc_CenterYToView(0, self.qyParm_categoryView).whc_SizeWH(kScaleWidth(24));
}



- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kWidth, 44)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(14);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(14);
        
        _qyParm_categoryView.titleColor = kRGBColor(0x040629, 1.0);
        _qyParm_categoryView.titleSelectedColor = [UIColor whiteColor];

        _qyParm_categoryView.titleColorGradientEnabled = YES;
//        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;
        _qyParm_categoryView.cellWidth = kScaleWidth(375/2);
        _qyParm_categoryView.cellSpacing = 0;

//        JXCategoryIndicatorImageView *qyParm_imgView = [[JXCategoryIndicatorImageView alloc] init];
//        qyParm_imgView.indicatorImageView.image = [UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
//            graColor.fromColor = kColor(0xFF5498);
//            graColor.toColor = kColor(0x2DB7FE);
//            graColor.type = QQGradualChangeTypeLeftToRight;
//        } size:CGSizeMake(kScaleWidth(25), kScaleWidth(3)) cornerRadius:QQRadiusMakeSame(1.5)];

        
//        qyParm_imgView.indicatorImageViewRollEnabled = true;
//        qyParm_imgView.indicatorImageViewSize =  CGSizeMake(kScaleWidth(188), kScaleWidth(40));
//        _qyParm_categoryView.indicators = @[qyParm_imgView];

    }
    return _qyParm_categoryView;
}

- (void)changeTopHead:(NSString *)str1 :(NSString *)str2{
    [self.topHeadImg setImage:kIMAGEMake(@"pk_list_head2")];
    self.topHeadLab1.text = [NSString stringWithFormat:@"剩余PK次数：%@次",str2];
    self.topHeadLab2.text = str1;
    self.topHeadImg.whc_Height(kScaleWidth(63));
}

- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    MJWeakSelf;
    QYCLA_PKListBaseVC *vc2 = [QYCLA_PKListBaseVC new];
    vc2.type = index;
    vc2.roomId = self.roomId;
    [vc2 setQyParm_urlCallBack:^(NSDictionary * _Nonnull dic) {
        if ([dic objectForKey:@"pk_limit"]) {
            NSString *str = [dic objectForKey:@"pk_limit"];
            NSString *str2 = [NSString stringWithFormat:@"%@",[dic objectForKey:@"pk_count"]];
            [weakSelf changeTopHead:str :str2];
        }
        if ([dic objectForKey:@"rule"]) {
            
        }
    }];
    vc2.qyParm_closeBack = ^{
        [weakSelf qyFunc_dismissAnimated:true completion:nil];
    };
    return vc2;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}


- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    if(index == 1){
        self.topBgImg.image = [UIImage imageNamed:@"pk_list_right_title_bg"];
    }else{
        self.topBgImg.image = [UIImage imageNamed:@"pk_list_left_title_bg"];
    }
}


- (CGFloat)cornerRadius {
    return 0;
}

- (PanModalHeight)longFormHeight {
    return PanModalHeightMake(PanModalHeightTypeContent, kScaleWidth(400));
}

- (PanModalHeight)shortFormHeight {
    return [self longFormHeight];
}

- (BOOL)anchorModalToLongForm {
    return NO;
}

- (BOOL)showDragIndicator {
    return NO;
}

- (BOOL)shouldRespondToPanModalGestureRecognizer:(UIPanGestureRecognizer *)panGestureRecognizer {
    CGPoint loc = [panGestureRecognizer locationInView:self];
    return !CGRectContainsPoint(self.frame, loc);
}


@end
