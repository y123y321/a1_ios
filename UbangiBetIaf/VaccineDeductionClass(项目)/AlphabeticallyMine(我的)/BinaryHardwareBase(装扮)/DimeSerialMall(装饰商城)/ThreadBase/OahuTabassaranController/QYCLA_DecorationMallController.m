
#define JXheightForHeaderInSection  kScaleWidth(50)

#import "QYCLA_DecorationMallController.h"
#import "QYCLA_AvatarDecorationController.h"

#import "QYCLA_NobilityAvatarDecorationController.h"
#import "QYCLA_BubbleDecorationController.h"
#import "QYCLA_MountsDecorationController.h"
#import "QYCLA_UserNumberController.h"
#import "QYCLA_RoomNumberController.h"
#import "JXCategoryListContainerView.h"
#import "JXCategoryView.h"
#import "QYCLA_DecorationMallHeaderView.h"
#import "QYCLA_MyDecorationBaseController.h"
#import "QYCLA_IntegralDecorationBaseController.h"

@interface QYCLA_DecorationMallController ()<JXCategoryListContainerViewDelegate, JXCategoryViewDelegate>
@property (nonatomic, strong) QYCLA_DecorationMallHeaderView *qyParm_headerView;

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;

@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;

@property (nonatomic, strong) NSArray <NSString *> *titles;

@property (nonatomic, strong) NSArray <id<JXCategoryListContentViewDelegate>> *qyParm_controllers;
@end

@implementation QYCLA_DecorationMallController

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];

    
    
    [self.qyParm_headerView qyFunc_updateUserInfo];

}




- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("mine_decorative_mall");

}


- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.gk_navTitle = @"装饰商城";
    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];

    [self eiliao_setUpNavigationBar];

    self.view.backgroundColor = kColor(0xffffff);
    
    
    [self qyFunc_setUpView];
        

}

- (void)eiliao_setUpNavigationBar {
    self.gk_backStyle = GKNavigationBarBackStyleWhite;

   
    if (!self.qyParm_forMine) {
        UIBarButtonItem *qyParm_decoration = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_myDecoration) titleColor:kTitleColor999 titleFont:kGlobelRegularFont(14) title:@"我的装扮"];
        self.gk_navRightBarButtonItem = qyParm_decoration;
    }
}

- (void)qyFunc_setUpView {
    
   
    
    [self.view addSubview:self.qyParm_listContainerView];
    
    
    QYCLA_DecorationMallHeaderView *qyParm_headerView = [[QYCLA_DecorationMallHeaderView alloc] init];
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
 
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    [self.view addSubview:self.qyParm_categoryView];
}




- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{

    
    return self.qyParm_controllers[index];
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}


- (void)qyFunc_back {
    
    [self.navigationController popViewControllerAnimated:YES];
    
}

- (void)qyFunc_myDecoration {
    
    QYCLA_MyDecorationBaseController *my = [[QYCLA_MyDecorationBaseController alloc] init];
    [self.navigationController pushViewController:my animated:YES];
    
}


- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (NSArray<id<JXCategoryListContentViewDelegate>> *)qyParm_controllers{
    
    if (!_qyParm_controllers) {
        QYCLA_NobilityAvatarDecorationController *avatar = [[QYCLA_NobilityAvatarDecorationController alloc] init];
        avatar.category = YZENobilityAvatar;

        QYCLA_NobilityAvatarDecorationController *qyParm_mounts = [[QYCLA_NobilityAvatarDecorationController alloc] init];
        qyParm_mounts.category = YZENobilityMount;
        
        QYCLA_NobilityAvatarDecorationController *inRoom = [[QYCLA_NobilityAvatarDecorationController alloc] init];
        inRoom.category = YZENobilityEntrance;

        QYCLA_NobilityAvatarDecorationController *inRoomAperture = [[QYCLA_NobilityAvatarDecorationController alloc] init];
        inRoomAperture.category = YZENobilitySound;

        QYCLA_NobilityAvatarDecorationController *qyParm_bubble = [[QYCLA_NobilityAvatarDecorationController alloc] init];
        qyParm_bubble.category = YZENobilityBubble;
        
        QYCLA_NobilityAvatarDecorationController *homePage = [[QYCLA_NobilityAvatarDecorationController alloc] init];
        homePage.category = YZENobilityHomePage;
        
        QYCLA_NobilityAvatarDecorationController *Usertitle = [[QYCLA_NobilityAvatarDecorationController alloc] init];
        Usertitle.category = YZENobilityTitle;
        
        
        QYCLA_IntegralDecorationBaseController *integral = [[QYCLA_IntegralDecorationBaseController alloc] init];
        
        QYCLA_UserNumberController *user = [[QYCLA_UserNumberController alloc] init];
        QYCLA_RoomNumberController *room = [[QYCLA_RoomNumberController alloc] init];
        
        _qyParm_controllers = @[avatar, qyParm_mounts,inRoom,inRoomAperture, qyParm_bubble,homePage,Usertitle, integral, user, room];
    }
    return _qyParm_controllers;
}



- (NSArray<NSString *> *)titles {
    
    if (!_titles) {
        
        _titles = @[@"个性头饰", @"豪华座驾",@"入场特效",@"发言光波", @"炫彩气泡",@"主页特效",@"头衔", @"积分兑换", @"个人靓号", @"房间靓号"];
    }
    return _titles;
}

- (QYCLA_DecorationMallHeaderView *)qyParm_headerView {
    
    if (!_qyParm_headerView) {
        _qyParm_headerView = [[QYCLA_DecorationMallHeaderView alloc] init];
        _qyParm_headerView.frame = CGRectMake(0, 0, self.view.width, kScaleWidth(275));
    }
    return _qyParm_headerView;
}

- (JXCategoryTitleView *)qyParm_categoryView {
    
    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, self.view.width, JXheightForHeaderInSection)];
        
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.backgroundColor = kRGBColor(0x000000, 0.2);
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kColor(0xffffff);
        _qyParm_categoryView.titleSelectedFont = kGlobelMediumFont(16);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(13);
        _qyParm_categoryView.titleLabelVerticalOffset = kScaleWidth(-2.5);
        _qyParm_categoryView.titleColor = kColor(0xffffff);
        _qyParm_categoryView.titleColorGradientEnabled = YES;
        
        
        _qyParm_categoryView.cellSpacing = kScaleWidth(30);
        _qyParm_categoryView.contentEdgeInsetLeft = kScaleWidth(22);
        _qyParm_categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;
        _qyParm_categoryView.cellWidthIncrement = kScaleWidth(3);
        _qyParm_categoryView.averageCellSpacingEnabled = NO;
        
        JXCategoryIndicatorImageView *indicatorImageView = [[JXCategoryIndicatorImageView alloc] init];
        indicatorImageView.indicatorImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("dress_indicator_image")];

        indicatorImageView.indicatorImageViewSize = CGSizeMake(kScaleWidth(69), JXheightForHeaderInSection);
        _qyParm_categoryView.indicators = @[indicatorImageView];
    
        

    }
    return _qyParm_categoryView;
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
 

    CGFloat headerViewX = 0;
    CGFloat headerViewY = 0;
    CGFloat headerViewW = self.view.width - headerViewX * 2;
    CGFloat qyParm_headerViewH = kScaleWidth(275);
    self.qyParm_headerView.frame = CGRectMake(headerViewX, headerViewY, headerViewW, qyParm_headerViewH);
    
    CGFloat categoryViewX = 0;
    CGFloat categoryViewY = kScaleWidth(225);
    CGFloat categoryViewW = self.view.width - categoryViewX * 2;
    CGFloat categoryViewH = kScaleWidth(50);
    self.qyParm_categoryView.frame = CGRectMake(categoryViewX, categoryViewY, categoryViewW, categoryViewH);
    
    CGFloat listContainerViewX = 0;
    CGFloat listContainerViewY = self.qyParm_headerView.bottom;
    CGFloat listContainerViewW = self.view.width - listContainerViewX * 2;
    CGFloat listContainerViewH = self.view.height - listContainerViewY;
    self.qyParm_listContainerView.frame = CGRectMake(listContainerViewX, listContainerViewY, listContainerViewW, listContainerViewH);
    
}

@end
