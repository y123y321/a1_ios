
#import "QYCLA_NumberBaseController.h"
#import "QYCLA_NumberBaseCell.h"


@interface QYCLA_NumberBaseController ()<UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;
@end
static NSString * const reuseId = @"QYCLA_NumberBaseCell";
@implementation QYCLA_NumberBaseController

- (NSString *)qyFunc_category {
    return @"";




}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kColor(0xffffff);
    self.page = 1;
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpRefresh];
    
    [self qyFunc_getData];
    
    [self qyFunc_showDefaultPageWithNetworkStatus:YES];
}

- (void)qyFunc_setUpView {
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(180), kScaleWidth(132));
    layout.minimumInteritemSpacing = 0;
    layout.minimumLineSpacing = 0;
    layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(15), 0, kScaleWidth(15) + kSafeAreaBottomHeight, 0);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[QYCLA_NumberBaseCell class] forCellWithReuseIdentifier:reuseId];
    self.qyParm_associatedScollView = collectionView;
    [self.view addSubview:collectionView];
    self.collectionView = collectionView;
    
}

- (void)qyFunc_setUpRefresh {
    
    kWeakObj(self);
    self.collectionView.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
    }];
    
    self.collectionView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        kStrongObj(self);
        self.page++;
        [self qyFunc_getData];
    }];
    
}

- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"category"] = [self qyFunc_category];



    parameters[@"page"] = @(self.page);


    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/specialnumber/index") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
         NSDictionary *data = [responseObject valueForKey:@"d"];




       NSArray *list = [data valueForKey:@"list"];



       
   
       if (self.page == 1) {
           
           [self.dataSourceArray removeAllObjects];
           self.collectionView.mj_footer.hidden = NO;

       }
       
       if (list.count <= 0 || list.count < qyParm_MCOListMaxcount) {
           self.collectionView.mj_footer.hidden = YES;
       }
       
       
       for (NSDictionary *dic in list) {
          
           
           QYCLA_NumberBaseModel *model = [QYCLA_NumberBaseModel qyFunc_modelWithJson:dic];
           
          
           [self.dataSourceArray addObject:model];
           
       }
       [self.collectionView reloadData];
        [self qyFunc_showDefaultPageWithNetworkStatus:YES];
    } qyFiaHandler:^(NSError * _Nonnull error) {
        [self qyFunc_showDefaultPageWithNetworkStatus:NO];
    } qyParm_endRefresh:^{
        [self.collectionView.mj_header endRefreshing];
        [self.collectionView.mj_footer endRefreshing];
    } showLoading:NO];
    
}

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeNumber display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(60) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_NumberBaseCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    QYCLA_NumberBaseModel *model = self.dataSourceArray[indexPath.item];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    self.qyParm_selectIndexPath = indexPath;
    
   
    
    QYCLA_NumberBaseModel *model = self.dataSourceArray[indexPath.item];
    
    model.isSelect = YES;
    
    [self.collectionView reloadItemsAtIndexPaths:@[indexPath]];
    
    [self qyFunc_buyNumerWithModel:model];
    
}

- (void)qyFunc_buyNumerWithModel:(QYCLA_NumberBaseModel *)model {
    
}

- (void)qyFunc_deselectModel {
    if (self.qyParm_selectIndexPath) {
        QYCLA_NumberBaseModel *model = self.dataSourceArray[self.qyParm_selectIndexPath.item];
        
        model.isSelect = NO;
        
        [self.collectionView reloadItemsAtIndexPaths:@[self.qyParm_selectIndexPath]];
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
