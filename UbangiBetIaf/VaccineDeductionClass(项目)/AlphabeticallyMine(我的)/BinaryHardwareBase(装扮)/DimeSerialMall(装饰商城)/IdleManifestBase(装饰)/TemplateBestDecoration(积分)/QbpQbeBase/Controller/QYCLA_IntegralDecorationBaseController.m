
#import "QYCLA_IntegralDecorationBaseController.h"
#import "QYCLA_IntegralDecorationBaseModel.h"
#import "QYCLA_DecorationMallCell.h"
#import "QYCLA_IntegralDecorationBaseSectionView.h"
#import "QYCLA_AvatarDecorationPreviewView.h"
#import "QYCLA_BubbleDecorationPreviewView.h"
#import "QYCLA_MountsDecorationPreviewView.h"
#import "QYCLA_IntegralDecorationSectionModel.h"
#import "QYCLA_AvatarDecorationController.h"
#import "QYCLA_BubbleDecorationController.h"
#import "QYCLA_MountsDecorationController.h"

@interface QYCLA_IntegralDecorationBaseController ()<UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;

@end

static NSString * const reuseId = @"QYCLA_DecorationMallCell";
static NSString * const qyParm_sectionReuseId = @"QYCLA_IntegralDecorationBaseSectionView";
@implementation QYCLA_IntegralDecorationBaseController


- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = kColor(0xffffff);
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}

- (void)qyFunc_setUpView {
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(125), kScaleWidth(175));
    layout.minimumInteritemSpacing = 0;
    layout.minimumLineSpacing = 0;
    layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(5), 0, kScaleWidth(5), 0);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.contentInset = UIEdgeInsetsMake(0, 0, kSafeAreaBottomHeight + kScaleWidth(10), 0);
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[QYCLA_DecorationMallCell class] forCellWithReuseIdentifier:reuseId];
    [collectionView registerClass:[QYCLA_IntegralDecorationBaseSectionView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:qyParm_sectionReuseId];
    self.qyParm_associatedScollView = collectionView;
    [self.view addSubview:collectionView];
    self.collectionView = collectionView;
}

- (void)qyFunc_setUpRefresh {
    
    kWeakObj(self);
    self.collectionView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);

        [self qyFunc_getData];
    }];
    
  
}

- (void)qyFunc_getData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/ornament/scoreShop") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        [self.dataSourceArray removeAllObjects];
        
        QYCLA_IntegralDecorationBaseModel *model = [QYCLA_IntegralDecorationBaseModel qyFunc_modelWithJson:[responseObject valueForKey:@"d"]];




        
        QYCLA_IntegralDecorationSectionModel *avatar = [QYCLA_IntegralDecorationSectionModel qyFunc_modelWithArray:model.avatar_frame title:@"积分头饰" type:YZEIntegralDecorationSectionAvatar];
        [self.dataSourceArray addObject:avatar];
        
        QYCLA_IntegralDecorationSectionModel *qyParm_bubble = [QYCLA_IntegralDecorationSectionModel qyFunc_modelWithArray:model.bubble title:@"积分气泡" type:YZEIntegralDecorationSectionBubble];
        [self.dataSourceArray addObject:qyParm_bubble];
        
        
        QYCLA_IntegralDecorationSectionModel *mount = [QYCLA_IntegralDecorationSectionModel qyFunc_modelWithArray:model.mount title:@"积分座驾" type:YZEIntegralDecorationSectionMount];
        [self.dataSourceArray addObject:mount];
        
        [self.collectionView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    }otherCodeHandler:^(id  _Nonnull responseObject) {
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [self.collectionView.mj_header endRefreshing];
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
    
    QYCLA_IntegralDecorationSectionModel *model = self.dataSourceArray[section];
    
    return model.listModel.count;
    
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_DecorationMallCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    QYCLA_IntegralDecorationSectionModel *model = self.dataSourceArray[indexPath.section];
    
    QYCLA_DecorationBaseModel *basemModel = model.listModel[indexPath.item];
    
    [cell qyFunc_setCellDataWithModel:basemModel];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    self.qyParm_selectIndexPath = indexPath;
    
     
     QYCLA_IntegralDecorationSectionModel *model = self.dataSourceArray[indexPath.section];
     
     QYCLA_DecorationBaseModel *basemModel = model.listModel[indexPath.item];
     
     basemModel.isSelect = YES;
     
     [self.collectionView reloadItemsAtIndexPaths:@[indexPath]];
     
     
     [self qyFunc_previewDecorationWithModel:basemModel];
}

- (void)qyFunc_previewDecorationWithModel:(QYCLA_DecorationBaseModel *)basemModel {
    
   
        
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_PreviewBaseView *view;
    
    if ([basemModel.ornament_category isEqualToString:kHMD("avatar_frame")]) {

        
        view = [[QYCLA_AvatarDecorationPreviewView alloc] init];
        
        
        view.qyParm_oprationHandler = ^{
            [Toast showTipsViewWithString:@"头饰购买成功!"];
        };
        
    } else if ([basemModel.ornament_category isEqualToString:kHMD("bubble")]) {

        
        view = [[QYCLA_BubbleDecorationPreviewView alloc] init];
      
        view.qyParm_oprationHandler = ^{
            [Toast showTipsViewWithString:@"气泡购买成功!"];
        };
        
    } else if ([basemModel.ornament_category isEqualToString:kHMD("mount")]) {

         
        view = [[QYCLA_MountsDecorationPreviewView alloc] init];
        
        view.qyParm_oprationHandler = ^{
            [Toast showTipsViewWithString:@"座驾购买成功!"];
        };
        
    }
    
    
    view.frame = vc.view.bounds;
    
    if ([basemModel.ornament_category isEqualToString:kHMD("avatar_frame")]) {

        QYCLA_AvatarDecorationPreviewView *preView = (QYCLA_AvatarDecorationPreviewView *)view;
        [preView qyFunc_previewWithModel:basemModel :@""];




    } else {
        [view qyFunc_previewWithModel:basemModel];
    }
    
    
    [vc.view addSubview:view];
    
    view.qyParm_hideHandler = ^{
        
        [self qyFunc_deselectModel];
    };
}

- (void)qyFunc_deselectModel {
    
    if (self.qyParm_selectIndexPath) {
        
        QYCLA_IntegralDecorationSectionModel *model = self.dataSourceArray[self.qyParm_selectIndexPath.section];
        
        QYCLA_DecorationBaseModel *basemModel = model.listModel[self.qyParm_selectIndexPath.item];
        
        basemModel.isSelect = NO;
        
        [self.collectionView reloadItemsAtIndexPaths:@[self.qyParm_selectIndexPath]];
    }
    
}

- (UICollectionReusableView *)collectionView:(UICollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath {
    
    if ([kind isEqualToString:UICollectionElementKindSectionHeader]) {
        
        QYCLA_IntegralDecorationSectionModel *model = self.dataSourceArray[indexPath.section];
        
        QYCLA_IntegralDecorationBaseSectionView *sectionHeader = [collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:qyParm_sectionReuseId forIndexPath:indexPath];
        
        [sectionHeader qyFunc_setTitleWithModel:model];
        
        kWeakObj(self);
        
        sectionHeader.qyParm_moreHandler = ^(QYCLA_IntegralDecorationSectionModel * _Nonnull model) {
            kStrongObj(self);
            
            [self qyFunc_touchMoreWithModel:model];
        };
        
        return sectionHeader;
    }
    return nil;
}

- (void)qyFunc_touchMoreWithModel:(QYCLA_IntegralDecorationSectionModel *)model {
    
    QYCLA_DecorationBaseController *base;
    
    if (model.type == YZEIntegralDecorationSectionAvatar) {
        
        base = [[QYCLA_AvatarDecorationController alloc] init];
        
        
    } else if (model.type == YZEIntegralDecorationSectionBubble) {
        
        base = [[QYCLA_BubbleDecorationController alloc] init];
        
    } else if (model.type == YZEIntegralDecorationSectionMount) {
           
        base = [[QYCLA_MountsDecorationController alloc] init];
    }
    
    base.qyParm_buy_category = kHMD("score");


    base.gk_navTitle = model.title;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:base animated:YES];
    
}


- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section
{
    return CGSizeMake(self.view.width, kScaleWidth(56));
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
