
typedef NS_ENUM(NSInteger, HNZoneNewGuidanceButtonType) {
    HNZoneNewGuidanceButtonTypeRule,
    HNZoneNewGuidanceButtonTypeClose
};

#import "QYCLA_HNZoneBaseController.h"
#import "QYCLA_HNZoneCategoryController.h"
#import "QYCLA_HNPublishZoneController.h"

#import "QYCLA_GradientButton.h"
#import "QYCLA_ZonePublishChooseView.h"
#import "QYCLA_VoiceCardPublishController.h"
#import "QYCLA_BaseGiftMaskView.h"
#import "QYCLA_XZHeaderTopCell.h"
#import "UIColor+NewTT_CLHex.h"
#import "QYCLA_TagViewModel.h"
#import "QYCLA_XZZoneTagMainVC.h"
#import "QYCLA_XZZoneCategoryTopicVC.h"

@implementation HNZoneBaseModel

+ (instancetype)qyFunc_modelWithName:(NSString *)name position:(NSString *)position {
    
    HNZoneBaseModel *model = [[HNZoneBaseModel alloc] init];
    model.name = name;
    model.position = position;
    
    return model;
}

@end

@interface QYCLA_HNZoneBaseController ()<UIScrollViewDelegate, YZEZonePublishChooseViewDelegate,UICollectionViewDataSource,UICollectionViewDelegate>
@property (nonatomic, weak) QYCLA_GradientButton *background;
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, strong) NSMutableArray *qyParm_modelArray;
@property (nonatomic, weak) UIView *qyParm_headerView;
@property (nonatomic, weak) UIScrollView *qyParm_titlesView;
@property (nonatomic, weak) UIView *qyParm_indicatorView;
@property (nonatomic, strong) UIButton *selectedButton;
@property (nonatomic, strong) NSMutableArray *qyParm_buttonArray;
@property (nonatomic, weak) UIButton *qyParm_dynamicAddButton;

@property (nonatomic, weak) QYCLA_BaseGiftMaskView *qyParm_giftView;

@property (strong, nonatomic) UICollectionView *collectionView;


@property (nonatomic, strong) NSMutableArray<XZTagModel *> *qyParm_tagsData;

@end

@implementation QYCLA_HNZoneBaseController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];

    self.gk_navTitle = @"动态广场";
    

    [self hn_setNewGuidanceView];

    [self hn_setUpTitleView];
    
    [self hn_setupScrollView];
    
    [self hn_setupChildViewControllers];
    
    [self hn_setUpDynamicAddButton];

    [self initData];
    

}

- (void)initData {
    
    MJWeakSelf;
    [QYCLA_TagViewModel GetDynamicSuccessHandler:^(NSArray * _Nonnull arrData) {
        [weakSelf.qyParm_tagsData addObjectsFromArray:arrData];
        [weakSelf.collectionView reloadData];
    }];
    
}

- (void)hn_setNewGuidanceView {
    
   
    CGFloat backgroundX = 5;
    CGFloat backgroundY = kNavigationBarHeight + 6 ;
    CGFloat backgroundW = self.view.width - 10;
    CGFloat backgroundH = kScaleWidth(20);
    CGRect backgroundF = CGRectMake(backgroundX, backgroundY, backgroundW, backgroundH);
    QYCLA_GradientButton *background = [[QYCLA_GradientButton alloc] init];
    background.frame = backgroundF;
    background.tag = HNZoneNewGuidanceButtonTypeRule;
    background.backgroundColor = [UIColor colorWithRGB:0x3EC6FF alpha:0.62];
    [background addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:background];
    
    self.background = background;
    [self.background qyFunc_cornerWithRectCorner:^(YZERectCorner * _Nonnull rectCorner) {
        rectCorner.radius = YZERectCornerRadiusMake(kScaleWidth(6), kScaleWidth(6), kScaleWidth(6), kScaleWidth(6));
    }];
    
    CGFloat marginW = kScaleWidth(16);
    
    CGFloat closeButtonW = kScaleWidth(11);
    CGFloat closeButtonH = kScaleWidth(11);
    CGFloat closeButtonX = backgroundW - closeButtonW - marginW;
    CGFloat closeButtonY = (backgroundH - closeButtonH) * 0.5;
    CGRect closeButtonF = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
    CGFloat tipsLabelX = marginW;
    CGFloat tipsLabelY = 0;
    CGFloat tipsLabelW = closeButtonX - marginW - tipsLabelX;
    CGFloat tipsLabelH = backgroundH;
    CGRect tipsLabelF = CGRectMake(tipsLabelX, tipsLabelY, tipsLabelW, tipsLabelH);
    
    
    UILabel *qyParm_tipsLabel = [[UILabel alloc] init];
    qyParm_tipsLabel.frame = tipsLabelF;
    qyParm_tipsLabel.text = @"新人必看：社区规则";
    qyParm_tipsLabel.textColor = kColor(0xffffff);
    qyParm_tipsLabel.font = kGlobelRegularFont(12);
    [background addSubview:qyParm_tipsLabel];
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    qyParm_closeButton.frame = closeButtonF;
    qyParm_closeButton.tag = HNZoneNewGuidanceButtonTypeClose;
    [qyParm_closeButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:@"white_close"] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [background addSubview:qyParm_closeButton];
 
    
//    [self.background mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.mas_equalTo(5);
//        make.right.mas_equalTo(-5);
//        make.top.mas_equalTo(kNavigationBarHeight);
//        make.height.mas_equalTo(20);
//    }];
    

    
  
    
    
    
}

- (void)hn_setUpTitleView {
    
    UIView *qyParm_headerView = [[UIView alloc] init];
    qyParm_headerView.frame = CGRectMake(0,kNavigationBarHeight + self.background.bottom, self.view.width, kScaleWidth(45));
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
   

    CGFloat bottomX = 0;
    CGFloat bottomW = qyParm_headerView.width;
    CGFloat bottomH = 1;
    CGFloat bottomY = (qyParm_headerView.height - bottomH);
    CGRect bottomF = CGRectMake(bottomX, bottomY, bottomW, bottomH);
    CALayer *bottom = [CALayer layer];
    bottom.frame = bottomF;
    bottom.backgroundColor = kColor(0xf3f3f3).CGColor;
    [qyParm_headerView.layer addSublayer:bottom];
    
    NSUInteger count = self.qyParm_modelArray.count;
    
    UIScrollView *qyParm_titlesView = [[UIScrollView alloc] init];
    qyParm_titlesView.frame = CGRectMake(0, 0, 0, kScaleWidth(45));
    qyParm_titlesView.showsHorizontalScrollIndicator = NO;
    qyParm_titlesView.backgroundColor = [UIColor clearColor];
    [qyParm_headerView addSubview:qyParm_titlesView];
    self.qyParm_titlesView = qyParm_titlesView;
    
    
    CGFloat titleButtonH = qyParm_titlesView.height;
    
    CGFloat titleButtonX = 16;
    CGFloat titleButtonW = 50;
    for (NSUInteger i = 0; i < count; i++) {
        
        HNZoneBaseModel *model = self.qyParm_modelArray[i];
        UIButton *titleButton = [UIButton buttonWithType:UIButtonTypeCustom];
        [titleButton setTitleColor:kThemeColor2 forState:UIControlStateSelected];
        [titleButton setTitleColor:kTitleColor666 forState:UIControlStateNormal];
        titleButton.selected = NO;
        titleButton.tag = i;
        titleButton.titleLabel.font = kGlobelRegularFont(14);
        [titleButton addTarget:self action:@selector(titleClick:) forControlEvents:UIControlEventTouchUpInside];
        [qyParm_titlesView addSubview:titleButton];
        [titleButton setTitle:model.name forState:UIControlStateNormal];
        
        
        titleButton.frame = CGRectMake(titleButtonX, 0, titleButtonW, titleButtonH);
        
        titleButtonX = titleButton.right;
        
        [self.qyParm_buttonArray addObject:titleButton];
    }
    
    qyParm_titlesView.contentSize = CGSizeMake(titleButtonX, 0);
    
    qyParm_titlesView.width = qyParm_headerView.width;
    qyParm_titlesView.centerX = kWidth * 0.5;
    
    kLog(@"---%@", NSStringFromCGRect(qyParm_titlesView.frame));
    
    UIButton *firstTitleButton = self.qyParm_buttonArray.firstObject;
    
    UIView *qyParm_indicatorView = [[UIView alloc] init];
    qyParm_indicatorView.backgroundColor = kThemeColor2;
    qyParm_indicatorView.height = kScaleWidth(2);
    qyParm_indicatorView.top = qyParm_titlesView.height - qyParm_indicatorView.height -  kScaleWidth(9);
    qyParm_indicatorView.width = kScaleWidth(27);
    qyParm_indicatorView.centerX = firstTitleButton.centerX;
    qyParm_indicatorView.layer.cornerRadius = kScaleWidth(1);
    [qyParm_titlesView addSubview:qyParm_indicatorView];
    self.qyParm_indicatorView = qyParm_indicatorView;
    
    [self titleClick:firstTitleButton];
    
    
    [self.qyParm_headerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.background.mas_bottom);
        make.left.right.equalTo(self.view);
        make.height.mas_equalTo(kScaleWidth(45));
    }];
    
}

- (void)hn_setupScrollView{
    self.automaticallyAdjustsScrollViewInsets = NO;
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    scrollView.backgroundColor = kBackgroundColor;
    scrollView.pagingEnabled = YES;
    scrollView.showsHorizontalScrollIndicator = NO;
    scrollView.showsVerticalScrollIndicator = NO;
    scrollView.delegate = self;
    scrollView.bounces = NO;
    
    [self.view addSubview:scrollView];
    self.scrollView = scrollView;
    
    
    [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_headerView.mas_bottom);
        make.left.right.bottom.equalTo(self.view);
    }];

   
    

    
    
}


- (void)hn_setupChildViewControllers {
    
    NSUInteger count = self.qyParm_modelArray.count;
    
    self.scrollView.contentSize = CGSizeMake(self.qyParm_modelArray.count * self.scrollView.width, 0);
    
    for (NSInteger i = 0; i < count; i++) {
        HNZoneBaseModel *model = self.qyParm_modelArray[i];
        QYCLA_HNZoneCategoryController *vc = [[QYCLA_HNZoneCategoryController alloc] init];
        if (i == 0) {
            vc = [[QYCLA_XZZoneCategoryTopicVC alloc] init];
        }
        
        vc.position = model.position;
        [vc setQyParm_giftBlock:^(HNZoneModel * _Nonnull model) {
            self.qyParm_giftView.qyParm_posts_id = model.short_posts_id;
            self.qyParm_giftView.user_id = model.user_id;
            [self.qyParm_giftView qyFunc_recieveUserWithUser_avatar:model.user_avatar user_nickname:model.user_nickname];
            [self.qyParm_giftView qyFunc_showView];
        }];
        [self addChildViewController:vc];
    }
    
    [self hn_addChildVcView];
    
    
}



- (void)hn_setUpDynamicAddButton {
    
    UIButton *qyParm_dynamicAddButton = [[UIButton alloc] init];
    [qyParm_dynamicAddButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("icon_dynamic")] forState:UIControlStateNormal];


    [qyParm_dynamicAddButton addTarget:self action:@selector(hn_publish) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:qyParm_dynamicAddButton];
    self.qyParm_dynamicAddButton = qyParm_dynamicAddButton;
    
    [self.qyParm_dynamicAddButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.width.mas_equalTo(kScaleWidth(50));
        make.right.mas_equalTo(-12);
        make.bottom.mas_equalTo(-kSafeAreaBottomHeight- 70);
        
    }];
    

  
    
}













- (void)titleClick:(UIButton *)sender {
    if (sender == self.selectedButton) {
        
        return;
    }
    self.selectedButton.selected = NO;
    sender.selected = YES;
    self.selectedButton = sender;
    
    
    [UIView animateWithDuration:0.25 animations:^{
        self.qyParm_indicatorView.centerX = sender.centerX;
    }];
    
    CGPoint offset = self.scrollView.contentOffset;
    offset.x = (sender.tag) * self.scrollView.width;
    [self.scrollView setContentOffset:offset animated:YES];
    
    for (NSInteger i = 0; i < self.childViewControllers.count; i++) {
        QYCLA_HNZoneCategoryController *vc = self.childViewControllers[i];
        if (i == sender.tag) {
            [vc qyFunc_viewWillAppear];
        } else {
            [vc qyFunc_viewWillDissappear];
        }
    }
}

- (void)hn_addChildVcView {
    NSUInteger index = self.scrollView.contentOffset.x / self.scrollView.width;

    UIViewController *childVc = self.childViewControllers[self.selectedButton.tag];
    if ([childVc isViewLoaded]) return;
    
    childVc.view.frame = self.scrollView.bounds;
    [self.scrollView addSubview:childVc.view];
}


- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView
{
    
    [self hn_addChildVcView];
}





- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView
{
    if ([scrollView isEqual:self.scrollView]) {
        NSUInteger index = scrollView.contentOffset.x / scrollView.width;
        UIButton *titleButton = self.qyParm_buttonArray[index];
        [self titleClick:titleButton];
        [self hn_addChildVcView];
    }
}



- (void)buttonClick:(UIButton *)sender {
    
    if (sender.tag == HNZoneNewGuidanceButtonTypeRule) {
        
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:[qyParm_MCODynamicPtotocol qyFunc_returnWebUrl]];

    } else if (sender.tag == HNZoneNewGuidanceButtonTypeClose) {
        
//        [self.background removeFromSuperview];
    
//
//        self.qyParm_headerView.top = 0;
//        
//        self.scrollView.top = self.qyParm_headerView.height;
//        
//        self.scrollView.height = self.view.height - self.qyParm_headerView.height;
        
    }
    
}


- (void)qyFunc_publishSuccess {
    
    for (NSInteger i = 0; i < self.qyParm_modelArray.count; i++) {
        
        HNZoneBaseModel *model = self.qyParm_modelArray[i];
        
        if ([model.position isEqualToString:@"time"]) {

            
            
            QYCLA_HNZoneCategoryController *vc = self.childViewControllers[i];
            
            if (![vc isViewLoaded]) return;
            
            [vc qyFunc_updateNewestData];
            
        }
    }
}

- (void)hn_publish {
      
    if (![QYCLA_YZEGlobalTool isBindPhoneNum:YZEBindPhoneReleaseNews]) {
        return;
    }
    [self qyFunc_didTouchToPublishNormal];
    return;
    QYCLA_ZonePublishChooseView *chooseView = [[QYCLA_ZonePublishChooseView alloc] initWithFrame:self.view.bounds];
    chooseView.delegate = self;
    [self.view addSubview:chooseView];
    
    [chooseView qyFunc_showViewWithPoint:CGPointMake(self.qyParm_dynamicAddButton.centerX, self.qyParm_dynamicAddButton.top)];
}

- (void)qyFunc_didTouchToPublishNormal {
    
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/checkRule") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

          
        QYCLA_HNPublishZoneController *publish = [[QYCLA_HNPublishZoneController alloc] init];
        [self.navigationController pushViewController:publish animated:YES];
        kWeakObj(self);
        publish.qyParm_publishSuccessHandler = ^{
            kStrongObj(self);
            
            [self qyFunc_publishSuccess];
            
        };
    
       } otherCodeHandler:^(id  _Nonnull responseObject) {
           
       
       } qyFiaHandler:^(NSError * _Nonnull error) {
           
       } qyParm_endRefresh:^{
           
       } showLoading:YES];
    
    
}

- (void)qyFunc_didTouchToPublishVoice {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("user/shortposts/checkRule") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

          
        QYCLA_VoiceCardPublishController *publish = [[QYCLA_VoiceCardPublishController alloc] init];
        [self.navigationController pushViewController:publish animated:YES];
        kWeakObj(self);
        publish.qyParm_publishSuccessHandler = ^{
            kStrongObj(self);

            [self qyFunc_publishSuccess];

        };
    
       } otherCodeHandler:^(id  _Nonnull responseObject) {
           
       
       } qyFiaHandler:^(NSError * _Nonnull error) {
           
       } qyParm_endRefresh:^{
           
       } showLoading:YES];
    
    
    
}

- (void)qyFunc_showComplete {
    
    self.qyParm_dynamicAddButton.selected = YES;
    
}

- (void)qyFunc_hideComplete{
    self.qyParm_dynamicAddButton.selected = NO;
}

- (NSMutableArray *)qyParm_modelArray {
    
    if (!_qyParm_modelArray) {
        _qyParm_modelArray = [NSMutableArray array];
        
        HNZoneBaseModel *quality = [HNZoneBaseModel qyFunc_modelWithName:@"热门" position:@"selection"];
        
        HNZoneBaseModel *new = [HNZoneBaseModel qyFunc_modelWithName:@"最新" position:@"time"];
        
        HNZoneBaseModel *qyParm_follow = [HNZoneBaseModel qyFunc_modelWithName:@"关注" position:@"follow"];
        
        [_qyParm_modelArray addObjectsFromArray:@[new,quality, qyParm_follow]];
    }
    
    return _qyParm_modelArray;
}

- (NSMutableArray *)qyParm_buttonArray {
    
    
    if (!_qyParm_buttonArray) {
        _qyParm_buttonArray = [NSMutableArray array];
    }
    return _qyParm_buttonArray;
}

- (QYCLA_BaseGiftMaskView *)qyParm_giftView {
    
    if (!_qyParm_giftView) {
        QYCLA_BaseGiftMaskView *qyParm_giftView = [[QYCLA_BaseGiftMaskView alloc] initWithFrame:self.view.bounds];
        qyParm_giftView.qyParm_onlyShowPack = YES;
        [self.view addSubview:qyParm_giftView];
        kWeakObj(self);
        qyParm_giftView.qyParm_sendGiftSuccessHandler = ^(QYCLA_BaseGiftDetailModel * _Nonnull qyParm_detailModel) {
            kStrongObj(self);
        };
        _qyParm_giftView = qyParm_giftView;
    }
    return _qyParm_giftView;
}

- (NSMutableArray *)qyParm_tagsData {
    if (!_qyParm_tagsData) {
        _qyParm_tagsData = @[].mutableCopy;
    }
    return _qyParm_tagsData;
}


@end
