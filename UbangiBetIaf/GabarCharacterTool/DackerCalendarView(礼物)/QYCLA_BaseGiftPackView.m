#define PageCount  8
#define ITEM_HEIGHE   kScaleWidth(100)
#define LINE_SPACE   kScaleWidth(3)

#import "QYCLA_BaseGiftPackView.h"
#import "QYCLA_BaseGiftModel.h"

#import "QYCLA_BaseGiftCell.h"
#import "UIImageView+Extension.h"
#import "QYCLA_YCMenuView.h"

@interface YZEBaseGiftPackCell : QYCLA_BaseGiftCell

@property (nonatomic, weak) UILabel *qyParm_countLabel;

@end

@implementation YZEBaseGiftPackCell

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    UILabel *qyParm_countLabel = [[UILabel alloc] init];
    qyParm_countLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_countLabel.font = kGlobelRegularFont(10);
    qyParm_countLabel.textColor = kColor(0x4A4321);
    qyParm_countLabel.backgroundColor = kColor(0xFDDF16);

    [self.contentView addSubview:qyParm_countLabel];
    self.qyParm_countLabel = qyParm_countLabel;
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_BaseGiftDetailModel *)model {
    
    if (model.gift_id.isNotBlank) {
        
        self.qyParm_countLabel.hidden = NO;
        
        self.qyParm_countLabel.text = model.gift_number;
        
    } else {
        self.qyParm_countLabel.hidden = YES;
        
    }
    
    [super qyFunc_setCellDataWithModel:model];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat countLabelX = kScaleWidth(1);
    CGFloat countLabelY = kScaleWidth(1);
    CGFloat countLabelW = [self.qyParm_countLabel.text qyFunc_sizeWithFont:self.qyParm_countLabel.font].width + kScaleWidth(8);
    CGFloat countLabelH = kScaleWidth(12);
    self.qyParm_countLabel.frame = CGRectMake(countLabelX, countLabelY, countLabelW, countLabelH);
    [self.qyParm_countLabel qyFunc_cornerByRoundingCorners: UIRectCornerBottomRight | UIRectCornerTopLeft cornerRadius:kScaleWidth(6)];
}

@end


@interface QYCLA_BaseGiftPackView ()<UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) NSIndexPath *qyParm_selectIndexPath;
@property (nonatomic, weak) UIPageControl *pageControl;
@property (nonatomic, assign) NSInteger viewIndex;

@property (nonatomic, strong) NSMutableArray *qyParm_faceGroups;
@property (nonatomic, strong) NSMutableArray *qyParm_sectionIndexInGroup;
@property (nonatomic, strong) NSMutableArray *qyParm_pageCountInGroup;
@property (nonatomic, strong) NSMutableArray *qyParm_groupIndexInSection;
@property (nonatomic, strong) NSMutableDictionary *qyParm_itemIndexs;
@property (nonatomic, assign) NSInteger qyParm_sectionCount;
@property (nonatomic, assign) NSInteger qyParm_curGroupIndex;

@property (nonatomic, weak) UIImageView *qyParm_defaultImageView;
@property (nonatomic, weak) UILabel *qyParm_defaultLabel;

@property (nonatomic, strong) QYCLA_YCMenuView *qyParm_menuView;

@end
static NSString *const reuseId = @"YZEBaseGiftPackCell";
@implementation QYCLA_BaseGiftPackView

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.backgroundColor = kColor(0x1E183C);
        
        [self qyFunc_setUpView];
        
        [self qyFunc_setGiftPackViewStatus:YES];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    
    
    UIImageView *qyParm_defaultImageView = [[UIImageView alloc] init];
    qyParm_defaultImageView.image = kListNullImage;
    qyParm_defaultImageView.contentMode = UIViewContentModeScaleAspectFit;

    [self addSubview:qyParm_defaultImageView];
    self.qyParm_defaultImageView = qyParm_defaultImageView;
    
    UILabel *qyParm_defaultLabel = [[UILabel alloc] init];
    qyParm_defaultLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_defaultLabel.font = kGlobelRegularFont(11);
    qyParm_defaultLabel.textColor = kTitleColor999;
    qyParm_defaultLabel.text = @"背包暂时没有礼物哦～";
    [self addSubview:qyParm_defaultLabel];
    self.qyParm_defaultLabel = qyParm_defaultLabel;
    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(kScaleWidth(84), ITEM_HEIGHE);
    layout.minimumLineSpacing = LINE_SPACE;
    layout.minimumInteritemSpacing = 0;
    layout.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(15), 0, kScaleWidth(15));
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView registerClass:[YZEBaseGiftPackCell class] forCellWithReuseIdentifier:reuseId];
//    collectionView.pagingEnabled = YES;
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.indicatorStyle = UIScrollViewIndicatorStyleWhite;
//    collectionView.showsVerticalScrollIndicator = NO;
    collectionView.bounces = NO;
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
    
    UIPageControl *pageControl = [[UIPageControl alloc] init];
    pageControl.currentPageIndicatorTintColor = kRGBColor(0xffffff, 1.0);
    pageControl.pageIndicatorTintColor = kRGBColor(0xffffff, 0.5);
    [self addSubview:pageControl];
    self.pageControl = pageControl;
    pageControl.hidden = true;
    
}

- (void)qyFunc_setNetworkError{
    self.qyParm_defaultLabel.hidden = NO;
    self.qyParm_defaultImageView.hidden = NO;
    self.collectionView.hidden = YES;
    self.qyParm_defaultLabel.text = @"当前网络异常，请稍后再试";
}

- (void)qyFunc_setViewDataWithArray:(NSArray *)array {
    
    QYCLA_BaseGiftModel *firstGroup = array[0];
    
    if (firstGroup.items.count > 0) {
        self.qyParm_defaultLabel.hidden = YES;
        self.qyParm_defaultImageView.hidden = YES;
        self.collectionView.hidden = NO;
    } else {
        self.qyParm_defaultLabel.hidden = NO;
        self.qyParm_defaultImageView.hidden = NO;
        self.collectionView.hidden = YES;
        self.qyParm_defaultLabel.text = @"背包暂时没有礼物哦～";
    }
    
    [self.qyParm_faceGroups removeAllObjects];
    
    [self.qyParm_faceGroups addObjectsFromArray:array];
    
//    _qyParm_sectionIndexInGroup = [NSMutableArray array];
//    _qyParm_groupIndexInSection = [NSMutableArray array];
//    _qyParm_itemIndexs = [NSMutableDictionary dictionary];
//    _qyParm_pageCountInGroup = [NSMutableArray array];
//
//    NSInteger sectionIndex = 0;
//    for (NSInteger qyParm_groupIndex = 0; qyParm_groupIndex < _qyParm_faceGroups.count; ++qyParm_groupIndex) {
//        QYCLA_BaseGiftModel *group = _qyParm_faceGroups[qyParm_groupIndex];
//        [_qyParm_sectionIndexInGroup addObject:@(sectionIndex)];
//        int qyParm_itemCount = group.rowCount * group.itemCountPerRow;
//        int qyParm_sectionCount = ceil(group.items.count * 1.0 / (qyParm_itemCount  - (group.needBackDelete ? 1 : 0)));
//        [_qyParm_pageCountInGroup addObject:@(qyParm_sectionCount)];
//        for (int sectionIndex = 0; sectionIndex < qyParm_sectionCount; ++sectionIndex) {
//            [_qyParm_groupIndexInSection addObject:@(qyParm_groupIndex)];
//        }
//        sectionIndex += qyParm_sectionCount;
//    }
//    _qyParm_sectionCount = sectionIndex;
//
//
//    for (NSInteger curSection = 0; curSection < _qyParm_sectionCount; ++curSection) {
//        NSNumber *qyParm_groupIndex = _qyParm_groupIndexInSection[curSection];
//        NSNumber *groupSectionIndex = _qyParm_sectionIndexInGroup[qyParm_groupIndex.integerValue];
//        QYCLA_BaseGiftModel *qyParm_face = _qyParm_faceGroups[qyParm_groupIndex.integerValue];
//        NSInteger qyParm_itemCount = qyParm_face.rowCount * qyParm_face.itemCountPerRow - qyParm_face.needBackDelete;
//        NSInteger groupSection = curSection - groupSectionIndex.integerValue;
//        for (NSInteger qyParm_itemIndex = 0; qyParm_itemIndex < qyParm_itemCount; ++qyParm_itemIndex) {
//            NSInteger row = qyParm_itemIndex % qyParm_face.rowCount;
//            NSInteger column = qyParm_itemIndex / qyParm_face.rowCount;
//            NSInteger reIndex = qyParm_face.itemCountPerRow * row + column + groupSection * qyParm_itemCount;
//            [_qyParm_itemIndexs setObject:@(reIndex) forKey:[NSIndexPath indexPathForRow:qyParm_itemIndex inSection:curSection]];
//        }
//    }
//
//    _qyParm_curGroupIndex = 0;
//    if(_qyParm_pageCountInGroup.count != 0){
//        _pageControl.numberOfPages = [_qyParm_pageCountInGroup[0] intValue];
//    }
    
    [_collectionView reloadData];
    
    
    
    
    
}



- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return self.qyParm_faceGroups.count;
//    return _qyParm_sectionCount;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    QYCLA_BaseGiftModel *firstGroup = self.qyParm_faceGroups[section];

    return firstGroup.items.count;
//    int qyParm_groupIndex = [_qyParm_groupIndexInSection[section] intValue];
//    QYCLA_BaseGiftModel *group = _qyParm_faceGroups[qyParm_groupIndex];
//    return group.rowCount * group.itemCountPerRow;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEBaseGiftPackCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    QYCLA_BaseGiftModel *firstGroup = self.qyParm_faceGroups[indexPath.section];

    QYCLA_BaseGiftDetailModel *qyParm_detailModel = firstGroup.items[indexPath.row];
    [cell qyFunc_setCellDataWithModel:qyParm_detailModel];
    
//
//    int qyParm_groupIndex = [_qyParm_groupIndexInSection[indexPath.section] intValue];
//    QYCLA_BaseGiftModel *group = _qyParm_faceGroups[qyParm_groupIndex];
//
//    NSNumber *index = [_qyParm_itemIndexs objectForKey:indexPath];
//    if(index.integerValue < group.items.count){
        
//    }
//    else{
//        [cell qyFunc_setCellDataWithModel:nil];
//    }
    
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_BaseGiftModel *firstGroup = self.qyParm_faceGroups[indexPath.section];

    for (QYCLA_BaseGiftDetailModel *qyParm_detailModel in firstGroup.items) {
        qyParm_detailModel.isSelect = NO;
    }

    QYCLA_BaseGiftDetailModel *qyParm_detailModel = firstGroup.items[indexPath.row];
    qyParm_detailModel.isSelect = YES;


    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_packViewDidSelectItemAtIndexPath:)]) {
        [self.delegate qyFunc_packViewDidSelectItemAtIndexPath:indexPath];
    }

    [collectionView reloadData];
    
    return;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{

        [self qyFunc_hidePrompt:^{
            if ([qyParm_detailModel.gift_buy_category isEqualToString:@"get"] && self.hidden == false) {

                UICollectionViewCell *cell = [collectionView cellForItemAtIndexPath:indexPath];
                [self showMenuView:qyParm_detailModel.title_show showImage:nil showView:cell.contentView loginBlock:^{
                }];
            }
        }];

    });

    
//    int qyParm_groupIndex = [_qyParm_groupIndexInSection[indexPath.section] intValue];
//    QYCLA_BaseGiftModel *group = _qyParm_faceGroups[qyParm_groupIndex];
//
//    NSNumber *index = [_qyParm_itemIndexs objectForKey:indexPath];
//
//
//    if(index.integerValue >= group.items.count){
//
//        return;
//    }
//
//    for (QYCLA_BaseGiftModel *group in _qyParm_faceGroups) {
//
//        for (QYCLA_BaseGiftDetailModel *qyParm_detailModel in group.items) {
//            qyParm_detailModel.isSelect = NO;
//        }
//    }
    
    
//    if(index.integerValue < group.items.count){
//
//        QYCLA_BaseGiftDetailModel *qyParm_detailModel = group.items[index.integerValue];
//
//        qyParm_detailModel.isSelect = YES;
//
//        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_packViewDidSelectItemAtIndexPath:)]) {
//            [self.delegate qyFunc_packViewDidSelectItemAtIndexPath:[NSIndexPath indexPathForItem:index.integerValue inSection:qyParm_groupIndex]];
//        }
//    }
//    else{
//
//    }
    
//    [collectionView reloadData];
//
//    QYCLA_BaseGiftDetailModel *model = group.items[index.integerValue];
//    [self qyFunc_hidePrompt:^{
//        if ([model.gift_buy_category isEqualToString:@"get"] && self.hidden == false) {
//
//            UICollectionViewCell *cell = [collectionView cellForItemAtIndexPath:indexPath];
//            [self showMenuView:model.title_show showImage:nil showView:cell.contentView loginBlock:^{
//            }];
//        }
//    }];
    
}

- (void)showMenuView:(NSString *)showStr showImage:(UIImage *)qyParm_img showView:(id)showView loginBlock:(void (^)(void))block{
    CGSize size = [showStr qyFunc_sizeWithFont:kGlobelRegularFont(10)];
    YCMenuAction *action1 = [YCMenuAction actionWithTitle:showStr image:qyParm_img handler:^(YCMenuAction *action) {
        if (block) {
            block();
        }
    }];
    CGFloat width = size.width+kScaleWidth(15);
    if (qyParm_img) {
        width += kScaleWidth(10);
    }
    self.qyParm_menuView = [QYCLA_YCMenuView menuWithActions:@[action1] width:width relyonView:showView];
    self.qyParm_menuView.qyParm_menuColor = kColor(0xFDDF16);
    self.qyParm_menuView.qyParm_menuCellHeight = kScaleWidth(23);
    self.qyParm_menuView.qyParm_dismissOnselected = NO;
    self.qyParm_menuView.qyParm_textFont = kGlobelRegularFont(10);
    self.qyParm_menuView.textColor = kColor(0x2b273a);
    self.qyParm_menuView.qyParm_cornerRaius = kScaleWidth(5);
    [self.qyParm_menuView show];
}


- (void)qyFunc_hidePrompt :(void (^)(void))block{
    if (self.qyParm_menuView == nil) {
        if (block) {
            block();
        }
        return;
    }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (self.qyParm_menuView != nil) {
            [self.qyParm_menuView dismiss];
        }
        if (block) {
            block();
        }
    });
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
//    NSInteger curSection = round(scrollView.contentOffset.x / scrollView.frame.size.width);
//    NSNumber *qyParm_groupIndex = _qyParm_groupIndexInSection[curSection];
//    NSNumber *startSection = _qyParm_sectionIndexInGroup[qyParm_groupIndex.integerValue];
//    NSNumber *pageCount = _qyParm_pageCountInGroup[qyParm_groupIndex.integerValue];
//    if(_qyParm_curGroupIndex != qyParm_groupIndex.integerValue){
//        _qyParm_curGroupIndex = qyParm_groupIndex.integerValue;
//        _pageControl.numberOfPages = pageCount.integerValue;
//        if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_packViewScrollToMenuIndex:)]){
//            [_delegate qyFunc_packViewScrollToMenuIndex:_qyParm_curGroupIndex];
//        }
//    }
//    _pageControl.currentPage = curSection - startSection.integerValue;
    [self qyFunc_hidePrompt:^{}];
}






- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = 0;
    CGFloat collectionViewW = self.width - collectionViewX * 0.5;
    CGFloat collectionViewH = self.height;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
    
    self.pageControl.top = self.collectionView.bottom + kScaleWidth(6);
    self.pageControl.centerX = self.width * 0.5;
    
    
    CGFloat defaultLabelH = kScaleWidth(13);
    CGFloat defaultImageViewH = kScaleWidth(130);
    CGFloat margin = kScaleWidth(11);
    
    CGFloat defaultImageViewW = kScaleWidth(130);
    CGFloat defaultImageViewX = (self.width - defaultImageViewW) * 0.5;
    CGFloat defaultImageViewY = collectionViewY + (collectionViewH - defaultLabelH - defaultImageViewH - margin) * 0.5;
    self.qyParm_defaultImageView.frame = CGRectMake(defaultImageViewX, defaultImageViewY, defaultImageViewW, defaultImageViewH);
    CGFloat defaultLabelX = 0;
    CGFloat defaultLabelY = self.qyParm_defaultImageView.bottom + margin;
    CGFloat defaultLabelW = self.width - defaultLabelX * 2;
    self.qyParm_defaultLabel.frame = CGRectMake(defaultLabelX, defaultLabelY, defaultLabelW, defaultLabelH);
    
}


- (void)qyFunc_setGiftPackViewStatus:(BOOL)needHidden {
    
    self.hidden = needHidden;
    
}


- (NSMutableArray *)qyParm_faceGroups {
    
    if (!_qyParm_faceGroups) {
        _qyParm_faceGroups = [NSMutableArray array];
    }
    return _qyParm_faceGroups;
    
}



@end

 








