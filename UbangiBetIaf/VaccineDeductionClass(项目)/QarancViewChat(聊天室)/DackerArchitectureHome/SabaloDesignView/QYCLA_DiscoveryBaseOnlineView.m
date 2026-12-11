
#import "QYCLA_DiscoveryBaseOnlineView.h"
#import "QYCLA_YZEHomePartyCollectionCell.h"
#import "QYCLA_VoiceRoomTool.h"
#import "UICollectionView+QYCLA_SideRefresh.h"

@interface QYCLA_DiscoveryBaseOnlineView ()<UICollectionViewDelegate, UICollectionViewDataSource>
@property (nonatomic, weak) UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

@property (nonatomic, strong) NSIndexPath *qyParm_playIndexPath;

@end
static NSString *const cellReuseId = @"QYCLA_YZEHomePartyCollectionCell";

@implementation QYCLA_DiscoveryBaseOnlineView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(107), kScaleWidth(145));
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(kMargin15, 0, kWidth - kMargin15, kHeight - kNavigationBarHeight) collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.backgroundColor = kColor(0xFFFFFF);
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [collectionView registerNib:[UINib nibWithNibName:resid bundle:nil] forCellWithReuseIdentifier:cellReuseId];


    [self addSubview:collectionView];
    self.collectionView = collectionView;
    QYCLA_SideRefreshFooter *refreshFooter = [QYCLA_SideRefreshFooter refreshWithLoadAction:^{
        CGPoint off = collectionView.contentOffset;
        off.x = collectionView.contentSize.width - collectionView.bounds.size.width + collectionView.contentInset.right - 60;
        [collectionView setContentOffset:off animated:true];
        if (self.qyParm_rightJump) {
            self.qyParm_rightJump();
        }
    }];
    collectionView.qyParm_sideRefreshFooter = refreshFooter;
}

- (void)qyFunc_setViewDataWithArray:(NSArray<QYCLA_HomeCategoryModel *> *)array{
    [self.dataSourceArray removeAllObjects];
    [self.dataSourceArray addObjectsFromArray:array];
    [self.collectionView reloadData];
    
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_HomeCategoryModel *model = self.dataSourceArray[indexPath.row];
    QYCLA_YZEHomePartyCollectionCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:cellReuseId forIndexPath:indexPath];
    [cell qyFunc_setCellDataWithModel:model];
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_HomeCategoryModel *model = self.dataSourceArray[indexPath.row];
    [QYCLA_BuriedPointTool insertPointRoomType:PointRoomRecommend];
    NSString *room_id = model.room_id;
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




        
    }];
}

- (void)qyFunc_pauseVoice{
}



- (void)layoutSubviews {
    [super layoutSubviews];
    CGRect bounds = self.bounds;
    bounds.origin.x = bounds.origin.x + kMargin15;
    bounds.size.width = bounds.size.width - kMargin15 - kScaleWidth(3);
    self.collectionView.frame = bounds;
}

- (NSMutableArray *)dataSourceArray {
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

@end
