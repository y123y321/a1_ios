//
//  QYCLA_HomeXDLMVC.m
//  QYPUCT
//
//  Created by wqw on 2022/3/30.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_HomeXDLMVC.h"

#import "JXCategoryListContainerView.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_BeckoningVM.h"

#import "QYCLA_BkCardCell.h"
#import "QYCLA_BeckFlowLayout.h"
#import "QYCLA_BeckoningCallVC.h"

@interface QYCLA_HomeXDLMVC ()<UICollectionViewDelegate,UICollectionViewDataSource,JXCategoryListContentViewDelegate>

@property(nonatomic, strong) NSMutableArray *dataArray;
@property(nonatomic, strong) UICollectionView *centCollect;

@property(nonatomic, strong) YYTimer *timer;

@end

@implementation QYCLA_HomeXDLMVC

- (UIView *)listView{
    return self.view;
}


- (void)listDidAppear{
    if (self.dataArray.count > 0) {
        [self startTime];
    }
}

- (void)listDidDisappear{
    [self endTime];
}

- (void)viewDidLoad {
    [super viewDidLoad];

    self.dataArray = @[].mutableCopy;
    [self setupView];
    UIButton *cenBnt = [UIButton new];
    [self.view addSubview:cenBnt];
    cenBnt.whc_SizeEqualView(self.centCollect).whc_CenterToView(CGPointZero, self.centCollect);
    [cenBnt addTarget:self action:@selector(pushXDLM) forControlEvents:UIControlEventTouchUpInside];
    
    
    
    [self getCardData];
    
}


- (void)pushXDLM {
    QYCLA_BeckoningCallVC *vc = [QYCLA_BeckoningCallVC new];
    [self.navigationController pushViewController:vc animated:true];
}

- (void)getCardData {
    MJWeakSelf
    [QYCLA_BeckoningVM qyFunc_xdlmCardListWithParameters:@{@"type":@"normal"} qySucHandler:^(id  _Nonnull responseObject) {
        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_XdlmCardModel class] json:[responseObject[@"card_list"]yy_modelToJSONString]];
        if (arr.count > 0) {
            [weakSelf.dataArray removeAllObjects];
        }
        [weakSelf.dataArray addObjectsFromArray:arr];
        [weakSelf.centCollect reloadData];
        
        if (weakSelf.dataArray.count > 0) {
            [weakSelf reloadArraySec:0];
            [weakSelf.centCollect scrollToItemAtIndexPath:[NSIndexPath indexPathForItem:weakSelf.dataArray.count * 2 inSection:0] atScrollPosition:UICollectionViewScrollPositionCenteredHorizontally animated:NO];

            [weakSelf startTime];
        }
    }];
}


- (void)startTime {
    [self endTime];
    self.timer = [YYTimer timerWithTimeInterval:2 target:self selector:@selector(refreshTime) repeats:true];
}

- (void)endTime {
    [self.timer invalidate];
    self.timer = nil;
}



- (void)refreshTime {
    
    NSArray *cellArr = [self.centCollect visibleCells];
    if (cellArr.count <= 1) {
        return;
    }
    NSArray *sortedIndexPaths = [cellArr sortedArrayUsingComparator:^NSComparisonResult(id obj1, id obj2) {
        NSIndexPath *path1 = (NSIndexPath *)[self.centCollect indexPathForCell:obj1];
        NSIndexPath *path2 = (NSIndexPath *)[self.centCollect indexPathForCell:obj2];
        return [path1 compare:path2];
    }];
    
    NSIndexPath *index = [self.centCollect indexPathForCell:sortedIndexPaths[0]];
    
    
    NSInteger index1 = (index.item+1 + 1) % self.dataArray.count;
    
    [self.centCollect scrollToItemAtIndexPath:[NSIndexPath indexPathForItem:self.dataArray.count * 2  + index1  inSection:0] atScrollPosition:UICollectionViewScrollPositionCenteredHorizontally animated:true];
    
    if (index1 == self.dataArray.count-1) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.8 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            NSIndexPath *indexp = [NSIndexPath indexPathForItem:self.dataArray.count * 2 - 1 inSection:0];

            [self reloadArraySec:indexp.item % self.dataArray.count];
            [self.centCollect scrollToItemAtIndexPath:indexp atScrollPosition:UICollectionViewScrollPositionCenteredHorizontally animated:NO];
        });
    }
}




- (void)setupView {
    [self.view addSubview:self.centCollect];
    self.centCollect.whc_CenterX(0).whc_TopSpace(kScaleWidth(50) + (kIsiPhoneX ? 44.f : 0)).whc_Width(kWidth).whc_Height(kScaleWidth(465));
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArray.count * 4;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    
    QYCLA_BkCardCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("cell2") forIndexPath:indexPath];
    cell.backgroundColor = [UIColor clearColor];

    cell.isHome = true;
    cell.isXdlm = true;
    
    [cell ksetDataModel:self.dataArray[indexPath.item % self.dataArray.count]];
    
    return cell;
}




- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView{
    [self reloadSelecCell];
}

- (void)reloadSelecCell {
    NSArray *cellArr = [self.centCollect visibleCells];
    
    NSArray *sortedIndexPaths = [cellArr sortedArrayUsingComparator:^NSComparisonResult(id obj1, id obj2) {
        NSIndexPath *path1 = (NSIndexPath *)[self.centCollect indexPathForCell:obj1];
        NSIndexPath *path2 = (NSIndexPath *)[self.centCollect indexPathForCell:obj2];
        return [path1 compare:path2];
    }];

//    for (QYCLA_BkCardCell *cell in sortedIndexPaths) {
//        [cell ksetSelect:false];
//    }
//    QYCLA_BkCardCell *cell = sortedIndexPaths[1];
//    [cell ksetSelect:true];
    
//    NSIndexPath *path122 = (NSIndexPath *)[self.centCollect indexPathForCell:cell];
//    [self reloadArraySec:path122.item % self.dataArray.count];
}

- (void)reloadArraySec :(NSInteger)index {
    for (QYCLA_XdlmCardModel *model in self.dataArray) {
        model.isSelect = false;
    }
    QYCLA_XdlmCardModel *model = self.dataArray[index];
    model.isSelect = true;
}


- (UICollectionView *)centCollect{
    if (!_centCollect) {
        QYCLA_BeckFlowLayout *layout = [QYCLA_BeckFlowLayout new];
        layout.itemSize = CGSizeMake(kScaleWidth(296), kScaleWidth(444));

        layout.minimumInteritemSpacing = 0;
        layout.minimumLineSpacing = 0;

        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        collectionView.dataSource = self;
        collectionView.delegate = self;
        collectionView.showsHorizontalScrollIndicator = NO;
        collectionView.backgroundColor = [UIColor clearColor];
        collectionView.userInteractionEnabled = false;
//        collectionView.pagingEnabled = true;

        collectionView.contentInset = UIEdgeInsetsMake(0, kScaleWidth(40), 0, kScaleWidth(40));
        [collectionView registerClass:[QYCLA_BkCardCell class] forCellWithReuseIdentifier:kHMD("cell2")];

//        collectionView.clipsToBounds = false;
        _centCollect = collectionView;
    
    }
    return _centCollect;
}



@end
