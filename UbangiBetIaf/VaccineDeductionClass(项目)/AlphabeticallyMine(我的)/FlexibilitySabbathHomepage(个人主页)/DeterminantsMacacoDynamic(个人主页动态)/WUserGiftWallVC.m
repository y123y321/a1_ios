
#import "WUserGiftWallVC.h"
#import "QYCLA_HomePageDetailReceiveGiftView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HomePageBaseModel.h"
#import "JXCategoryListContainerView.h"
#import "WHC_AutoLayout.h"
#import "UIScrollView+EmptyDataSet.h"

@interface WUserGiftWallVC ()<UICollectionViewDelegate,UICollectionViewDataSource,DZNEmptyDataSetSource,JXCategoryListContentViewDelegate>

@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property(nonatomic, assign) NSInteger page;

@property (nonatomic, copy) void (^qyParm_refreshEndHandler)(void);


@end

@implementation WUserGiftWallVC

- (void)dealloc
{
    self.scrollCallback = nil;
}


- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = kBackgroundColor;
    self.page = 1;
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(kScaleWidth(104), kScaleWidth(185));
    layout.minimumLineSpacing = kMargin16;
    layout.minimumInteritemSpacing = kMargin16;
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.backgroundColor = kBackgroundColor;
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsVerticalScrollIndicator = false;
    
    [collectionView registerClass:[YZEHomePageDetailReceiveGiftCell class] forCellWithReuseIdentifier:kHMD("YZEHomePageDetailReceiveGiftCell")];

    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    collectionView .emptyDataSetSource = self;
    [self.view addSubview:collectionView];
    self.qyParm_colletionView = collectionView;
    
    
    [collectionView whc_AutoSize:kScaleWidth(13) top:19 right:kScaleWidth(13) bottom:0];
    
    MJWeakSelf
    collectionView.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page++;
        [weakSelf qyFunc_getData];
    }];
    [self qyFunc_getData];
}
- (void)qyFunc_addHeaderRefreshWithRefreshEndHandler:(void (^)(void))qyParm_refreshEndHandler {
    self.qyParm_refreshEndHandler = qyParm_refreshEndHandler;
    [self qyFunc_getData];
}


- (void)qyFunc_getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_getUserGiftListPage:@{@"select_type" : self.isLight ? @"1" : @"0",kHMD("pagesize"):@(qyParm_MCOListMaxcount),@"page":@(self.page),kHMD("to_user_id"):self.user_id} qySucHandler:^(id _Nonnull responseObject) {

        if (weakSelf.page == 1) {
            [weakSelf.dataSourceArray removeAllObjects];
        }
        [weakSelf.dataSourceArray addObjectsFromArray:[NSArray yy_modelArrayWithClass:[YZEHomePageBaseGiftListModel class] json:[responseObject yy_modelToJSONString]]];
        [weakSelf.qyParm_colletionView reloadData];
    } qyParm_endRefresh:^{
        if (weakSelf.qyParm_refreshEndHandler) {
            weakSelf.qyParm_refreshEndHandler();
        }
    } tableView:self.qyParm_colletionView];
}






- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEHomePageDetailReceiveGiftCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("YZEHomePageDetailReceiveGiftCell") forIndexPath:indexPath];

    YZEHomePageBaseGiftListModel *model = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithModel:model];
    
    return cell;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView{
    return kListImage;
}
- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView{
    NSString *text = @"啊哦，怎么还没收到礼物鸭";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView{
    return -50;
}

- (UIView *)listView{
    return self.view;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
    }
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
    
}


@end
