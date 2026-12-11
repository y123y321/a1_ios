
#import "QYCLA_RoomRedEnvelopesBaseVC.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "JXCategoryListContainerView.h"
#import "NewRoomRedEnvelopesVC.h"
#import "LEEAlert.h"
#import "WHC_AutoLayout.h"
#import <WebKit/WebKit.h>

@interface QYCLA_RoomRedEnvelopesBaseVC ()<UIScrollViewDelegate,JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) NSArray *titles;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;


@property (nonatomic, strong) UIView *qyParm_helpView;
@end

@implementation QYCLA_RoomRedEnvelopesBaseVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.titles = @[@"本房红包",@"全服红包"];
    [self setupNav];

    [self.view addSubview:self.qyParm_categoryView];

    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    
}

- (void)setupNav{
    self.gk_navBackgroundColor = self.view.backgroundColor = kColor(0x161823);
    self.gk_statusBarStyle = UIStatusBarStyleLightContent;
    self.gk_backStyle = GKNavigationBarBackStyleWhite;
    
    self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(bangzhu) resourceImage:kHMD("red_rightItem_rule")];;

}
- (void)bangzhu {
    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_rule_bg")]];

    if (!self.qyParm_helpView) {
        UIView *qyParm_helpView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, 525)];
        UIButton *but = [UIButton new];
        [but setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("red_rule_canle")] forState:UIControlStateNormal];

        [but addTarget:self action:@selector(close) forControlEvents:UIControlEventTouchUpInside];
        [qyParm_helpView addSubview:qyParm_img];
        [qyParm_helpView addSubview:but];
        qyParm_img.whc_TopSpace(0).whc_CenterX(0);
        but.whc_TopSpaceToView(15, qyParm_img).whc_CenterX(0);
        
        WKWebView *webView = [WKWebView new];
        
        [qyParm_helpView addSubview:webView];
        webView.whc_LeftSpaceEqualViewOffset(qyParm_img, 55).whc_RightSpaceEqualViewOffset(qyParm_img, 55).whc_TopSpaceEqualViewOffset(qyParm_img, 150).whc_BottomSpaceEqualViewOffset(qyParm_img, 30);
        [webView loadRequest:[NSURLRequest requestWithURL:[NSURL URLWithString:[qyParm_MCORedEnvelopeRule qyFunc_returnWebUrl]]]];
        
        self.qyParm_helpView = qyParm_helpView;
    }
    [LEEAlert alert].config
    .LeeBackGroundColor([UIColor clearColor])
    .
        LeeHeaderColor([UIColor clearColor])
    .LeeMaxWidth(qyParm_img.width)
    .LeeAddCustomView(^(LEECustomView *custom) {
        custom.view = self.qyParm_helpView;
        custom.positionType = LEECustomViewPositionTypeCenter;
    })
    .LeeClickBackgroundClose(YES)
    .LeeShow();
}
- (void)close {
    [LEEAlert closeWithCompletionBlock:nil];
}






- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(270), 44)];
        _qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(20);
        _qyParm_categoryView.backgroundColor = kColor(0x161823);
        _qyParm_categoryView.averageCellSpacingEnabled = NO;
        _qyParm_categoryView.cellSpacing = kScaleWidth(28);
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;

        _qyParm_categoryView.titleSelectedColor = kColor(0xFFFFFF);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(12);
        _qyParm_categoryView.titleColor = kColor(0x888A95);

        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;

        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kColor(0xFFBF58);
        qyParm_lineView.indicatorHeight = 2;
        qyParm_lineView.verticalMargin = 0;
        _qyParm_categoryView.indicators = @[qyParm_lineView];
    }
    return _qyParm_categoryView;
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    CGRect categoryRect = self.qyParm_categoryView.frame;
    categoryRect.origin.y = kNavigationBarHeight;
    self.qyParm_categoryView.frame = categoryRect;
    CGFloat categoryH = 44;
    CGRect frame = CGRectMake(0, kNavigationBarHeight + categoryH, kWidth, kHeight - kNavigationBarHeight - categoryH);
    self.qyParm_listContainerView.frame = frame;
}






- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    NewRoomRedEnvelopesVC *vc = [NewRoomRedEnvelopesVC new];
    vc.redVCType = ((index == 1)?SendRedVCTypeFullService:SendRedVCTypeRoom);
    vc.qyParm_room_online_count = self.qyParm_room_online_count;
    vc.room_id = self.room_id;
    return vc;

}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}



@end
