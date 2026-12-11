
#import "QYCLA_XZRoomHotDetailView.h"
#import "QYCLA_XZRoomHotChatVC.h"

#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"
#import "SWEET_GiftHeadlineVC.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_XZRoomHotDetailView ()<UIGestureRecognizerDelegate,JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UIButton *qyParm_closeButton;

@property (nonatomic, weak) QYCLA_XZRoomHotChatVC *list;
@property (nonatomic, weak) CALayer *qyParm_lineLayer;
@property (nonatomic, weak) UIView *shadowView;


@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) NSArray *titles;
@end

@implementation QYCLA_XZRoomHotDetailView

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self qyFunc_setUpView];
    
    [self qyFunc_addGesture];
}

- (void)qyFunc_addGesture{
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }];
    tap.delegate = self;
    [self.view addGestureRecognizer:tap];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        
        return NO;
    }
    
    return YES;
}


- (void)qyFunc_setUpView {
    
    self.view.hidden = YES;
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.view.height;
    CGFloat containerViewW = self.view.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(550) + kSafeAreaBottomHeight;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = containerViewF;
    containerView.backgroundColor = kBackgroundColor;
    [self.view addSubview:containerView];
    self.containerView = containerView;
    
    [containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    
    self.titles = @[@"热聊大厅", @"礼物头条"];

    UIView *shadowView = [[UIView alloc] init];
    self.shadowView = shadowView;

    [containerView addSubview:self.qyParm_listContainerView];
    
    [containerView addSubview:shadowView];
    [containerView addSubview:self.qyParm_categoryView];
    self.qyParm_categoryView.backgroundColor = [UIColor clearColor];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    self.qyParm_categoryView.whc_LeftSpace(0).whc_TopSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(44));
    [self.qyParm_listContainerView whc_AutoSize:0 top:kScaleWidth(44) right:0 bottom:0];


    
    

    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
    self.shadowView.whc_SizeEqualView(self.qyParm_categoryView).whc_CenterToView(CGPointZero, self.qyParm_categoryView);
    
    CGFloat closeButtonW = kScaleWidth(33);
    qyParm_closeButton.whc_Size(closeButtonW, closeButtonW).whc_RightSpace(kScaleWidth(4)).whc_CenterYToView(0, shadowView);
}


- (void)qyFunc_showView {
    
    self.containerView.top = self.view.height;
    
    self.view.hidden = NO;
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.view.height;
    }];
}

- (void)qyFunc_hideView {
    
    if (self.view.hidden == YES) {
        return;
    }
    
    if (self.containerView.top == self.view.height) {
        return;
    }
    
    [self.list qyFunc_hideView];
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.view.height;
    } completion:^(BOOL finished) {
        self.view.hidden = YES;
    }];
    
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
        _qyParm_categoryView.titleSelectedColor = kThemeColor;
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleColor = kTitleColor666;
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;

        JXCategoryIndicatorLineView *qyParm_lineView = [[JXCategoryIndicatorLineView alloc] init];
        qyParm_lineView.indicatorColor = kThemeColor;
        qyParm_lineView.indicatorWidth = kScaleWidth(14);
        qyParm_lineView.indicatorHeight = 3;
        _qyParm_categoryView.indicators = @[qyParm_lineView];

    }
    return _qyParm_categoryView;
}







- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    if (index == 0) {
        QYCLA_XZRoomHotChatVC *vc2 = [QYCLA_XZRoomHotChatVC new];
        vc2.qyParm_isRoom = true;
        self.list = vc2;
        
        [vc2 setQyParm_changeH:^(CGFloat hegiht, QYCLA_HotChatInputController * _Nonnull inputView) {
            self.containerView.bottom = self.view.height - hegiht +100;
            kLog(@"``````````````````%.f",hegiht);
        }];
        return vc2;
    }else{
        SWEET_GiftHeadlineVC *vc = [SWEET_GiftHeadlineVC new];
        vc.qyParm_isRoom = true;
        return vc;
    }
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}






- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    [self.shadowView qyFunc_cornerWithRectCorner:^(YZERectCorner * _Nonnull rectCorner) {
        rectCorner.fillColor = kColor(0xffffff);
    } shadow:^(YZEShadowRelation * _Nonnull shadowRelation) {
        shadowRelation.shadowColor = kColor(0xf4f5fa);
        shadowRelation.shadowOffset = CGSizeMake(0, 1);
        shadowRelation.shadowOpacity = 1;
        shadowRelation.shadowRadius = 3.0;
    }];
    
}


@end
