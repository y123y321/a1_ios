
#import "QYCLA_VoiceRoomOnlineMainController.h"
#import "QYCLA_VoiceRoomOnlineController.h"
#import "WHC_AutoLayout.h"
#import "JXCategoryTitleView.h"
#import "JXCategoryView.h"

@interface QYCLA_VoiceRoomOnlineMainController ()<JXCategoryViewDelegate, JXCategoryListContainerViewDelegate>

@property (nonatomic, strong) JXCategoryListContainerView *qyParm_listContainerView;
@property (nonatomic, strong) JXCategoryTitleView *qyParm_categoryView;
@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;

@end

@implementation QYCLA_VoiceRoomOnlineMainController

- (void)viewDidLoad {
    [super viewDidLoad];

    
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("online_tseln")];

    UIImageView *img2 = [UIImageView qyFunc_markImageByName:kHMD("online_tseln")];

    [self.view addSubview:img1];
    [self.view addSubview:img2];
    img1.whc_Size(kScaleWidth(170), kScaleWidth(30)).whc_LeftSpace(kMargin16).whc_TopSpace(5);
    img2.whc_SizeEqualView(img1).whc_RightSpace(kMargin16).whc_TopSpace(5);
    
    UIImageView *img3 = [UIImageView qyFunc_markImageByName:kHMD("online_tsely")];

    [self.view addSubview:img3];
    img3.frame = CGRectMake(kMargin16, 5, kScaleWidth(170), kScaleWidth(30));
    img3.tag =231231;
    
    img1.tag = 12345;
    img2.tag = 12346;
    img1.hidden = true;
    
    [self.view addSubview:self.qyParm_categoryView];
    [self.view addSubview:self.qyParm_listContainerView];
    self.qyParm_categoryView.listContainer = self.qyParm_listContainerView;
    self.qyParm_categoryView.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(5).whc_Height(kScaleWidth(30));
    self.qyParm_listContainerView.whc_TopSpaceToView(5, self.qyParm_categoryView).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
}


- (void)qyFunc_viewDidAppear {
    if ([self.qyParm_listContainerView.validListDict objectForKey:@(self.qyParm_categoryView.selectedIndex)]) {
        QYCLA_VoiceRoomOnlineController *category = [self.qyParm_listContainerView.validListDict objectForKey:@(self.qyParm_categoryView.selectedIndex)];
        [category qyFunc_viewDidAppear];
    }
}

- (void)qyFunc_setOnlineControllerDataWithModel:(QYCLA_VoiceRoomBaseModel *)qyParm_baseModel {
    self.qyParm_baseModel = qyParm_baseModel;
    
}


- (NSArray *)titles{
    if (!_titles) {
        _titles = @[@"房间用户",@"贵宾席"];
    }
    return _titles;
}


- (JXCategoryListContainerView *)qyParm_listContainerView {
    if (_qyParm_listContainerView == nil) {
        _qyParm_listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
    }
    return _qyParm_listContainerView;
}


- (void)categoryView:(JXCategoryBaseView *)categoryView scrollingFromLeftIndex:(NSInteger)leftIndex toRightIndex:(NSInteger)rightIndex ratio:(CGFloat)ratio{
    
    UIView *vie1 = [self.view viewWithTag:231231];;
    vie1.mj_x = kScaleWidth((189-16)*ratio + 16);;
    UIView *vie2 = [self.view viewWithTag:12345];;
    UIView *vie3 = [self.view viewWithTag:12346];;
    if (ratio > 0) {
        if (vie2.hidden) {
            vie2.hidden = false;
        }
    }
    if (ratio < 1) {
        if (vie3.hidden) {
            vie3.hidden = false;
        }
    }
}

- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    UIView *vie2 = [self.view viewWithTag:12345];;
    UIView *vie3 = [self.view viewWithTag:12346];;
    if (index == 1) {
        if (!vie3.hidden) {
            vie3.hidden = true;
            vie2.hidden = false;
        }
    }
    if (index == 0) {
        if (!vie2.hidden) {
            vie2.hidden = true;
            vie3.hidden = false;
        }
    }
    UIView *vie1 = [self.view viewWithTag:231231];;
    vie1.mj_x = kScaleWidth((189-16)*index + 16);;

}



- (JXCategoryTitleView *)qyParm_categoryView {

    if (!_qyParm_categoryView) {
        _qyParm_categoryView = [[JXCategoryTitleView alloc] initWithFrame:CGRectMake(0, 0, kWidth, 44)];
        _qyParm_categoryView.titles = self.titles;
        _qyParm_categoryView.delegate = self;
        _qyParm_categoryView.titleSelectedColor = kWhiteColor;
        _qyParm_categoryView.titleSelectedFont = kGlobelRegularFont(12);
        _qyParm_categoryView.titleFont = kGlobelRegularFont(12);
        _qyParm_categoryView.titleColor = kWhiteColor;
        _qyParm_categoryView.cellSpacing = kScaleWidth(4);
        _qyParm_categoryView.cellWidth = kScaleWidth(170);
        
        



        
        
        
        
    }
    return _qyParm_categoryView;
}










- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index{
    QYCLA_VoiceRoomOnlineController *vc2 = [QYCLA_VoiceRoomOnlineController new];
    [self addChildViewController:vc2];
    vc2.isVIP = index == 1;
    vc2.qyParm_onlineCountHandler = self.qyParm_onlineCountHandler;
    [vc2 qyFunc_setOnlineControllerDataWithModel:self.qyParm_baseModel];
    
    return vc2;
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView{
    return self.titles.count;
}






@end
