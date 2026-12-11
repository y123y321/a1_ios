
#import "QYCLA_NobilityAvatarDecorationController.h"
#import "QYCLA_IntegralDecorationBaseModel.h"
#import "QYCLA_DecorationMallCell.h"
#import "QYCLA_IntegralDecorationBaseSectionView.h"
#import "QYCLA_AvatarDecorationPreviewView.h"
#import "QYCLA_AvatarDecorationController.h"
#import "QYCLA_BubbleDecorationController.h"
#import "QYCLA_BubbleDecorationPreviewView.h"
#import "QYCLA_XZHomePagePreView.h"
#import "QYCLA_XZHomePageMoreListVC.h"
#import "QYCLA_XZTitleMoreListVC.h"

@interface QYCLA_NobilityAvatarDecorationController ()<UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;

@property (nonatomic, assign) NSInteger page;

@end

static NSString * const reuseId = @"QYCLA_DecorationMallCell";
static NSString * const reuseId2 = @"QYCLA_EntranceEffectsCell";
static NSString * const qyParm_sectionReuseId = @"QYCLA_IntegralDecorationBaseSectionView";
@implementation QYCLA_NobilityAvatarDecorationController


- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = kColor(0xffffff);
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    self.page = 1;
    [self qyFunc_getData];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}

- (void)qyFunc_setUpView {
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake((kWidth - kScaleWidth(12 * 2 + 7)) / 2.0, kScaleWidth(172));
    layout.minimumInteritemSpacing = kScaleWidth(7);
    layout.minimumLineSpacing = kScaleWidth(16);
    layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(14), kScaleWidth(12), kScaleWidth(14), kScaleWidth(12.0));
    
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.contentInset = UIEdgeInsetsMake(0, 0, kSafeAreaBottomHeight + kScaleWidth(10), 0);
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kBackgroundColor;
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[QYCLA_DecorationMallCell class] forCellWithReuseIdentifier:reuseId];
    self.qyParm_associatedScollView = collectionView;
    [self.view addSubview:collectionView];
    self.collectionView = collectionView;
}

- (void)qyFunc_setUpRefresh {
    return;
    kWeakObj(self);
    self.collectionView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        
        [self qyFunc_getData];
    }];
    
    
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    switch (self.category) {
        case YZENobilityAvatar:
            parameters[@"category"] = kHMD("avatar_frame");



            break;
        case YZENobilitySound:
            parameters[@"category"] = kHMD("sound_wave");



            break;
        case YZENobilityEntrance:
            parameters[@"category"] = kHMD("entrance_effects");



            break;
        case YZENobilityMount:
            parameters[@"category"] = kHMD("mount");



            break;
        case YZENobilityBubble:
            parameters[@"category"] = kHMD("bubble");



            break;
        case YZENobilityHomePage:
            parameters[@"category"] = kHMD("profile_effects");



            break;
        case YZENobilityTitle:
            parameters[@"category"] = kHMD("title");



            break;
        default:
            break;
    }
    


    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/ornament/listV2") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {


        
        NSDictionary *data = [responseObject valueForKey:@"d"];




        NSArray *list = [data valueForKey:@"list"];



        
        
        NSArray *dataArr = [NSArray yy_modelArrayWithClass:[YZENobilityAvatarListModel class] json:[list yy_modelToJSONString]];
        self.dataSourceArray = [NSMutableArray arrayWithArray:dataArr];
        [self.collectionView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
    } showLoading:NO];
}

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeGrayImage display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(60) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return self.dataSourceArray.count;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    YZENobilityAvatarListModel *model = self.dataSourceArray[section];
    return model.item.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_DecorationBaseCell *cell;
    cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    YZENobilityAvatarListModel *model1 = self.dataSourceArray[indexPath.section];
    QYCLA_DecorationBaseModel *model = model1.item[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    self.qyParm_selectIndexPath = indexPath;
    
    
    YZENobilityAvatarListModel *model1 = self.dataSourceArray[indexPath.section];
    QYCLA_DecorationBaseModel *model = model1.item[indexPath.row];
    
    model.isSelect = YES;
    
    [self.collectionView reloadItemsAtIndexPaths:@[indexPath]];
    
    if (self.category == YZENobilityBubble) {
        [self qyFunc_qppreviewDecorationWithModel:model];
    } else if (self.category == YZENobilityHomePage) {
        [self xz_HomePagePreViewdecorationWithModel:model];
    } else {
        [self qyFunc_previewDecorationWithModel:model];
    }
    
}

- (void)qyFunc_previewDecorationWithModel:(QYCLA_DecorationBaseModel *)basemModel {
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    YZENobilityAvatarListModel *model1 = self.dataSourceArray[self.qyParm_selectIndexPath.section];
    
    QYCLA_AvatarDecorationPreviewView *view = [[QYCLA_AvatarDecorationPreviewView alloc] init];
    view.frame = vc.view.bounds;
    view.category = self.category;
    if (self.category == YZENobilityMount) {
        [view qyFunc_previewWithModel:basemModel];
    } else {
        [view qyFunc_previewWithModel:basemModel :model1.category];
    }
    
    [vc.view addSubview:view];
    
    
    view.qyParm_oprationHandler = ^{
        if (self.category == YZENobilityAvatar) {
            [Toast showTipsViewWithString:@"头饰购买成功!"];
        } else if (self.category == YZENobilityEntrance){
            [Toast showTipsViewWithString:@"入场特效购买成功!"];
        } else if (self.category == YZENobilitySound){
            [Toast showTipsViewWithString:@"发言光波购买成功!"];
        } else if (self.category == YZENobilityMount) {
            [Toast showTipsViewWithString:@"座驾购买成功!"];
        } else if (self.category == YZENobilityTitle) {
            [Toast showTipsViewWithString:@"头衔购买成功!"];
        }
    };
    
    view.qyParm_hideHandler = ^{
        
        [self qyFunc_deselectModel];
    };
    
    view.qyParm_pushHandler = ^{
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:basemModel.activity_target_info];

    };
}

- (void)qyFunc_qppreviewDecorationWithModel:(QYCLA_DecorationBaseModel *)model {
    
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_BubbleDecorationPreviewView *view = [[QYCLA_BubbleDecorationPreviewView alloc] init];
    view.frame = vc.view.bounds;
    [view qyFunc_previewWithModel:model];
    [vc.view addSubview:view];
    
    view.qyParm_oprationHandler = ^{
        [Toast showTipsViewWithString:@"气泡购买成功!"];
    };
    
    view.qyParm_hideHandler = ^{
        
        [self qyFunc_deselectModel];
    };
    
}

- (void)xz_HomePagePreViewdecorationWithModel:(QYCLA_DecorationBaseModel *)model {
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    YZENobilityAvatarListModel *model1 = self.dataSourceArray[self.qyParm_selectIndexPath.section];
    
    QYCLA_XZHomePagePreView *view = [[QYCLA_XZHomePagePreView alloc] init];
    view.frame = vc.view.bounds;
    [view qyFunc_previewWithModel:model withCategory:model1.category];
    [vc.view addSubview:view];
    
    view.qyParm_oprationHandler = ^{
        [Toast showTipsViewWithString:@"主页特效购买成功!"];
    };
    
    view.qyParm_hideHandler = ^{
        [self qyFunc_deselectModel];
     };
}

- (void)qyFunc_deselectModel {
    
    if (self.qyParm_selectIndexPath) {
        YZENobilityAvatarListModel *model1 = self.dataSourceArray[self.qyParm_selectIndexPath.section];
        QYCLA_DecorationBaseModel *model = model1.item[self.qyParm_selectIndexPath.row];
        
        
        model.isSelect = NO;
        
        [self.collectionView reloadItemsAtIndexPaths:@[self.qyParm_selectIndexPath]];
        
        [QYCLA_MGJRouter openURL:qyParm_MCOBuyDecorationSuccessRouter];
    }
    
}





- (UIView *)listView{
    return self.view;
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
    
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    self.collectionView.frame = self.view.bounds;
}

@end
