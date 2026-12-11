
#import "QYCLA_FaceView.h"
#import "QYCLA_YZEUIKit.h"

@implementation YZEFaceCellData
@end



@implementation YZEFaceCell
- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if(self){
        
        [self setupViews];
        [self defaultLayout];
    }
    return self;
}

- (void)setupViews
{
    _qyParm_face = [[UIImageView alloc] init];
    _qyParm_face.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:_qyParm_face];
}

- (void)defaultLayout
{
    CGSize size = self.frame.size;
    _qyParm_face.frame = CGRectMake(0, 0, size.width, size.height);
}

- (void)setData:(YZEFaceCellData *)data
{
    _qyParm_face.image = [[[QYCLA_YZEUIKit sharedInstance] getConfig] getFaceFromCache:data.path];
    [self defaultLayout];
}

@end

@implementation YZEFaceGroup
@end
@interface QYCLA_FaceView () <UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout>
@property (nonatomic, strong) NSMutableArray *qyParm_faceGroups;
@property (nonatomic, strong) NSMutableArray *qyParm_sectionIndexInGroup;
@property (nonatomic, strong) NSMutableArray *qyParm_pageCountInGroup;
@property (nonatomic, strong) NSMutableArray *qyParm_groupIndexInSection;
@property (nonatomic, strong) NSMutableDictionary *qyParm_itemIndexs;
@property (nonatomic, assign) NSInteger qyParm_sectionCount;
@property (nonatomic, assign) NSInteger qyParm_curGroupIndex;


@property(nonatomic, weak) UIImageView *qyParm_preImgView;
@end
static NSString * const qyParm_TFaceCell_ReuseId = @"HNFaceCell";

@implementation QYCLA_FaceView

- (id)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if(self){
        [self setupViews];
        [self defaultLayout];
    }
    return self;
}

- (void)setupViews
{
    self.backgroundColor = [UIColor whiteColor];

    _qyParm_faceFlowLayout = [[UICollectionViewFlowLayout alloc] init];
    _qyParm_faceFlowLayout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    _qyParm_faceFlowLayout.minimumLineSpacing = TFaceView_Margin;
    _qyParm_faceFlowLayout.minimumInteritemSpacing = TFaceView_Margin;
    _qyParm_faceFlowLayout.sectionInset = UIEdgeInsetsMake(0, TFaceView_Page_Padding, 0, TFaceView_Page_Padding);
    
    _qyParm_faceCollectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:_qyParm_faceFlowLayout];
    [_qyParm_faceCollectionView registerClass:[YZEFaceCell class] forCellWithReuseIdentifier:qyParm_TFaceCell_ReuseId];
    _qyParm_faceCollectionView.collectionViewLayout = _qyParm_faceFlowLayout;
    _qyParm_faceCollectionView.pagingEnabled = YES;
    _qyParm_faceCollectionView.delegate = self;
    _qyParm_faceCollectionView.dataSource = self;
    _qyParm_faceCollectionView.showsHorizontalScrollIndicator = NO;
    _qyParm_faceCollectionView.showsVerticalScrollIndicator = NO;
    _qyParm_faceCollectionView.backgroundColor = self.backgroundColor;
    _qyParm_faceCollectionView.alwaysBounceHorizontal = YES;
    [self addSubview:_qyParm_faceCollectionView];
    
    _qyParm_lineView = [[UIView alloc] init];
    _qyParm_lineView.backgroundColor = UIColorHex(0xf3f3f3);
    [self addSubview:_qyParm_lineView];
    
    _pageControl = [[UIPageControl alloc] init];
    _pageControl.currentPageIndicatorTintColor = [UIColor grayColor];
    _pageControl.pageIndicatorTintColor = UIColorHex(0xf3f3f3);
    [self addSubview:_pageControl];
}

- (void)defaultLayout
{
    _qyParm_lineView.frame = CGRectMake(0, 0, self.frame.size.width, TFaceView_Line_Height);
    _pageControl.frame = CGRectMake(0, self.frame.size.height - TFaceView_Page_Height, self.frame.size.width, TFaceView_Page_Height);
    _qyParm_faceCollectionView.frame = CGRectMake(0, _qyParm_lineView.frame.origin.y + _qyParm_lineView.frame.size.height + TFaceView_Margin, self.frame.size.width, self.frame.size.height - _pageControl.frame.size.height - _qyParm_lineView.frame.size.height - 2 * TFaceView_Margin);
}


- (void)setData:(NSMutableArray *)data
{
    _qyParm_faceGroups = data;
    [self defaultLayout];
    
    
    _qyParm_sectionIndexInGroup = [NSMutableArray array];
    _qyParm_groupIndexInSection = [NSMutableArray array];
    _qyParm_itemIndexs = [NSMutableDictionary dictionary];
    _qyParm_pageCountInGroup = [NSMutableArray array];
    
    NSInteger sectionIndex = 0;
    for (NSInteger qyParm_groupIndex = 0; qyParm_groupIndex < _qyParm_faceGroups.count; ++qyParm_groupIndex) {
        YZEFaceGroup *group = _qyParm_faceGroups[qyParm_groupIndex];
        [_qyParm_sectionIndexInGroup addObject:@(sectionIndex)];
        int qyParm_itemCount = group.rowCount * group.itemCountPerRow;
        int qyParm_sectionCount = ceil(group.qyParm_faces.count * 1.0 / (qyParm_itemCount  - (group.needBackDelete ? 1 : 0)));
        [_qyParm_pageCountInGroup addObject:@(qyParm_sectionCount)];
        for (int sectionIndex = 0; sectionIndex < qyParm_sectionCount; ++sectionIndex) {
            [_qyParm_groupIndexInSection addObject:@(qyParm_groupIndex)];
        }
        sectionIndex += qyParm_sectionCount;
    }
    _qyParm_sectionCount = sectionIndex;
    
    
    for (NSInteger curSection = 0; curSection < _qyParm_sectionCount; ++curSection) {
        NSNumber *qyParm_groupIndex = _qyParm_groupIndexInSection[curSection];
        NSNumber *groupSectionIndex = _qyParm_sectionIndexInGroup[qyParm_groupIndex.integerValue];
        YZEFaceGroup *qyParm_face = _qyParm_faceGroups[qyParm_groupIndex.integerValue];
        NSInteger qyParm_itemCount = qyParm_face.rowCount * qyParm_face.itemCountPerRow - qyParm_face.needBackDelete;
        NSInteger groupSection = curSection - groupSectionIndex.integerValue;
        for (NSInteger qyParm_itemIndex = 0; qyParm_itemIndex < qyParm_itemCount; ++qyParm_itemIndex) {
            NSInteger row = qyParm_itemIndex % qyParm_face.rowCount;
            NSInteger column = qyParm_itemIndex / qyParm_face.rowCount;
            NSInteger reIndex = qyParm_face.itemCountPerRow * row + column + groupSection * qyParm_itemCount;
            [_qyParm_itemIndexs setObject:@(reIndex) forKey:[NSIndexPath indexPathForRow:qyParm_itemIndex inSection:curSection]];
        }
    }
    
    _qyParm_curGroupIndex = 0;
    if(_qyParm_pageCountInGroup.count != 0){
        _pageControl.numberOfPages = [_qyParm_pageCountInGroup[0] intValue];
    }
    [_qyParm_faceCollectionView reloadData];
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView
{
    return _qyParm_sectionCount;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    int qyParm_groupIndex = [_qyParm_groupIndexInSection[section] intValue];
    YZEFaceGroup *group = _qyParm_faceGroups[qyParm_groupIndex];
    return group.rowCount * group.itemCountPerRow;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    YZEFaceCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:qyParm_TFaceCell_ReuseId forIndexPath:indexPath];
    int qyParm_groupIndex = [_qyParm_groupIndexInSection[indexPath.section] intValue];
    YZEFaceGroup *group = _qyParm_faceGroups[qyParm_groupIndex];
    int qyParm_itemCount = group.rowCount * group.itemCountPerRow;
    if(indexPath.row == qyParm_itemCount - 1 && group.needBackDelete){
        YZEFaceCellData *data = [[YZEFaceCellData alloc] init];
        data.path = TUIKitFace(kHMD("del_normal"));

        [cell setData:data];
    }
    else{
        NSNumber *index = [_qyParm_itemIndexs objectForKey:indexPath];
        if(index.integerValue < group.qyParm_faces.count){
            YZEFaceCellData *data = group.qyParm_faces[index.integerValue];
            [cell setData:data];
            
            UILongPressGestureRecognizer* longgs = [[UILongPressGestureRecognizer alloc]initWithTarget:self action:@selector(didLongPressEmoji:)];
            [cell addGestureRecognizer:longgs];
            longgs.minimumPressDuration = 1.0;
        }
        else{
            [cell setData:nil];
        }
    }
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath
{
    int qyParm_groupIndex = [_qyParm_groupIndexInSection[indexPath.section] intValue];
    YZEFaceGroup *qyParm_faces = _qyParm_faceGroups[qyParm_groupIndex];
    int qyParm_itemCount = qyParm_faces.rowCount * qyParm_faces.itemCountPerRow;
    if(indexPath.row == qyParm_itemCount - 1 && qyParm_faces.needBackDelete){
        if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_faceViewDidBackDelete:)]){
            [_delegate qyFunc_faceViewDidBackDelete:self];
        }
    }
    else{
        NSNumber *index = [_qyParm_itemIndexs objectForKey:indexPath];
        if(index.integerValue < qyParm_faces.qyParm_faces.count){
            if(_delegate && [_delegate respondsToSelector:@selector(qyParm_faceView:didSelectItemAtIndexPath:)]){
                NSIndexPath *indexPath = [NSIndexPath indexPathForRow:index.integerValue inSection:qyParm_groupIndex];
                [_delegate qyParm_faceView:self didSelectItemAtIndexPath:indexPath];
            }
        }
        else{
            
        }
    }
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    int qyParm_groupIndex = [_qyParm_groupIndexInSection[indexPath.section] intValue];
    YZEFaceGroup *group = _qyParm_faceGroups[qyParm_groupIndex];
    CGFloat width = (self.frame.size.width - TFaceView_Page_Padding * 2 - TFaceView_Margin * (group.itemCountPerRow - 1)) / group.itemCountPerRow;
    CGFloat height = (collectionView.frame.size.height -  TFaceView_Margin * (group.rowCount - 1)) / group.rowCount;
    
    return CGSizeMake(width, height);
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView
{
    NSInteger curSection = round(scrollView.contentOffset.x / scrollView.frame.size.width);
    NSNumber *qyParm_groupIndex = _qyParm_groupIndexInSection[curSection];
    NSNumber *startSection = _qyParm_sectionIndexInGroup[qyParm_groupIndex.integerValue];
    NSNumber *pageCount = _qyParm_pageCountInGroup[qyParm_groupIndex.integerValue];
    if(_qyParm_curGroupIndex != qyParm_groupIndex.integerValue){
        _qyParm_curGroupIndex = qyParm_groupIndex.integerValue;
        _pageControl.numberOfPages = pageCount.integerValue;
        if(_delegate && [_delegate respondsToSelector:@selector(qyParm_faceView:scrollToFaceGroupIndex:)]){
            [_delegate qyParm_faceView:self scrollToFaceGroupIndex:_qyParm_curGroupIndex];
        }
    }
    _pageControl.currentPage = curSection - startSection.integerValue;
    
    if (scrollView.contentOffset.x < (CGFloat)kWidth *6.1) return;
    [QYCLA_MGJRouter openURL:kHMD("xz_/showGiftAction") withUserInfo:@{@"ss":@""} completion:nil];




    SendMessage(kHMD("xz_/showGiftAction"), @{@"ss":@""});




}


- (void)scrollToFaceGroupIndex:(NSInteger)index
{
    if(index > _qyParm_sectionIndexInGroup.count){
        return;
    }
    NSNumber *start = _qyParm_sectionIndexInGroup[index];
    NSNumber *count = _qyParm_pageCountInGroup[index];
    NSInteger curSection = ceil(_qyParm_faceCollectionView.contentOffset.x / _qyParm_faceCollectionView.frame.size.width);
    if(curSection > start.integerValue && curSection < start.integerValue + count.integerValue){
        return;
    }
    CGRect rect = CGRectMake(start.integerValue * _qyParm_faceCollectionView.frame.size.width, 0, _qyParm_faceCollectionView.frame.size.width, _qyParm_faceCollectionView.frame.size.height);
    [_qyParm_faceCollectionView scrollRectToVisible:rect animated:NO];
    [self scrollViewDidScroll:_qyParm_faceCollectionView];
}


- (void)didLongPressEmoji:(UILongPressGestureRecognizer *)gesture
{
    static CGPoint point;
    static UIImageView *view;
    if (gesture.state == UIGestureRecognizerStateBegan) {
        view = [self imageViewWithCell:(YZEFaceCell *)gesture.view];
        gesture.view.hidden = YES;
        view.center = gesture.view.center;
        [self.qyParm_faceCollectionView addSubview:view];
        point = [gesture locationOfTouch:0 inView:self.qyParm_faceCollectionView];
    }
    if (gesture.state == UIGestureRecognizerStateChanged) {
        CGFloat x = [gesture locationOfTouch:0 inView:self.qyParm_faceCollectionView].x - point.x;
        CGFloat y = [gesture locationOfTouch:0 inView:self.qyParm_faceCollectionView].y - point.y;
        view.center = CGPointApplyAffineTransform(view.center, CGAffineTransformMakeTranslation(x, y));
        point = [gesture locationOfTouch:0 inView:self.qyParm_faceCollectionView];
        for (YZEFaceCell *cell in [self.qyParm_faceCollectionView visibleCells]) {
            if (cell.hidden == YES) continue;
            CGFloat space = sqrtf(pow(cell.center.x - view.center.x, 2) + pow(cell.center.y - view.center.y, 2));
            if (space <= view.frame.size.width * 0.5 && space < fabs(view.center.y - cell.center.y) < cell.frame.size.height * 0.5) {
                NSIndexPath *formIndexPath = [self.qyParm_faceCollectionView indexPathForCell:(YZEFaceCell *)gesture.view];
                NSIndexPath *toIndexPath = [self.qyParm_faceCollectionView indexPathForCell:cell];
                break;
            }
        }
    }
    if (gesture.state == UIGestureRecognizerStateEnded) {
        [UIView animateWithDuration:0.25 animations:^{
            view.center = gesture.view.center;
            view.backgroundColor = gesture.view.backgroundColor;
        } completion:^(BOOL finished) {
            [view removeFromSuperview];
            gesture.view.hidden = NO;
        }];
    }
}



- (UIImageView *)imageViewWithCell:(YZEFaceCell *)cell
{
    UIGraphicsBeginImageContextWithOptions(cell.frame.size, NO, 0.0);
    CGContextRef content = UIGraphicsGetCurrentContext();
    [cell.layer renderInContext:content];
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    
    UIImageView *imageView = [[UIImageView alloc] initWithImage:image];
    imageView.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.3];
    imageView.layer.cornerRadius = cell.layer.cornerRadius;
    imageView.layer.masksToBounds = cell.layer.masksToBounds;
    return imageView;
}


@end
