
#import "QYCLA_MyDecorationDetailController.h"
#import "QYCLA_MyDecorationDetailCell.h"
#import "QYCLA_MyDecorationDetailModel.h"



@interface QYCLA_MyDecorationDetailController ()<UICollectionViewDataSource, UICollectionViewDelegate>
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;

@end
static NSString * const reuseId2 = @"QYCLA_EntranceEffectsCell";
static NSString * const reuseId = @"QYCLA_MyDecorationDetailCell";
@implementation QYCLA_MyDecorationDetailController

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
    
    [self eiliao_setUpNavigationBar];
}

- (void)eiliao_setUpNavigationBar {
    
    self.qyParm_cancleButton = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(qyParm_cancle) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"恢复默认"];
    
    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithCustomView:self.qyParm_cancleButton];
    
    self.gk_navRightBarButtonItem = item;
  
    self.qyParm_cancleButton.hidden = YES;
    
}

- (void)qyFunc_setUpView {
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(125), kScaleWidth(175));
    layout.minimumInteritemSpacing = 0;
    layout.minimumLineSpacing = 0;
    layout.sectionInset = UIEdgeInsetsMake(kScaleWidth(15), 0, kScaleWidth(15) + kSafeAreaBottomHeight, 0);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.backgroundColor = kColor(0xffffff);
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerClass:[QYCLA_MyDecorationDetailCell class] forCellWithReuseIdentifier:reuseId];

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

- (void)qyFunc_getNewData {
    self.page = 1;
    [self qyFunc_getData];
}


- (void)qyFunc_getData {
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"category"] = [self qyFunc_category];



    parameters[@"page"] = @"1";




    parameters[kHMD("pagesize")] = @"100";



    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("ornament/ornament/ownerList") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
        NSDictionary *data = [responseObject valueForKey:@"d"];




              NSArray *list = [data valueForKey:@"list"];



          
       
        
        [self qyFunc_setHeaderDataWithDic:data];
        
              if (self.page == 1) {
                  
                  [self.dataSourceArray removeAllObjects];
                  self.collectionView.mj_footer.hidden = NO;
              }
              
        
           if (list.count <= 0 || list.count < qyParm_MCOListMaxcount) {
               self.collectionView.mj_footer.hidden = YES;
           }
    
            for (NSDictionary *dic in list) {
       
                QYCLA_MyDecorationDetailModel *model = [QYCLA_MyDecorationDetailModel qyFunc_modelWithJson:dic];
       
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

- (void)qyFunc_setHeaderDataWithDic:(NSDictionary *)dic {
    
}

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status {
    
    kWeakObj(self);
    [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeGrayImage display:self.dataSourceArray.count > 0 ? NO : YES qyParm_startY:kScaleWidth(100) networkStatus:status qyParm_clickHandler:^{
        kStrongObj(self);
        self.page = 1;
        [self qyFunc_getData];
        
    } qyParm_hideHandler:nil];
    
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_MyDecorationDetailModel *model = self.dataSourceArray[indexPath.item];

    
    QYCLA_MyDecorationDetailCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    self.qyParm_selectIndexPath = indexPath;
   
    
    QYCLA_MyDecorationDetailModel *model = self.dataSourceArray[indexPath.item];
    
    model.isSelect = YES;
    
    [self.collectionView reloadItemsAtIndexPaths:@[indexPath]];
    
    
    [self qyFunc_previewDecorationWithModel:model];
}

- (void)qyFunc_previewDecorationWithModel:(QYCLA_MyDecorationDetailModel *)model {
    
}

- (void)qyFunc_deselectModel {
    
    if (self.qyParm_selectIndexPath) {
        QYCLA_MyDecorationDetailModel *model = self.dataSourceArray[self.qyParm_selectIndexPath.item];
        
        model.isSelect = NO;
        
        [self.collectionView reloadItemsAtIndexPaths:@[self.qyParm_selectIndexPath]];
    }
    
}


- (void)qyParm_cancle {
    
}

- (void)didMoveToParentViewController:(UIViewController *)parent {
    
    if (parent == nil) {
        
        if (self.qyParm_updateHandler) {
            self.qyParm_updateHandler();
        }
        
    }
    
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
