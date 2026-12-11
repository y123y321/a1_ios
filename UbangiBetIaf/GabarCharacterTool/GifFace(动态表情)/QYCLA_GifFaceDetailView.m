#define PageCount  8

#define LINE_SPACE   0
#import "QYCLA_GifFaceDetailView.h"
#import "QYCLA_GifFaceModel.h"
#import "QYCLA_CZHFileTool.h"

@interface YZEGifFaceDetailCell : UICollectionViewCell

@property (nonatomic, weak) UIImageView *iconImageView;

@property (nonatomic, weak) UIImageView *qyParm_lockImgView;

@property (nonatomic, weak) UILabel *qyParm_nameLabel;


@property (nonatomic, weak) UILabel *qyParm_tipLabel;

@end

@implementation YZEGifFaceDetailCell


- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
       
        self.backgroundColor = [UIColor clearColor];
        [self qyFunc_setUpCell];
    }
    return self;
    
}

- (void)qyFunc_setUpCell {
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    
    UIImageView *qyParm_lockImgView = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("jw_lock")]];

    qyParm_lockImgView.hidden = YES;
    qyParm_lockImgView.backgroundColor = kRGBColor(0x000000, 0.5);
    qyParm_lockImgView.contentMode = UIViewContentModeCenter;
    [self.contentView addSubview:qyParm_lockImgView];
    self.qyParm_lockImgView = qyParm_lockImgView;
    
    UILabel *qyParm_nameLabel = [[UILabel alloc] init];
    qyParm_nameLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_nameLabel.font = kGlobelRegularFont(11);
    qyParm_nameLabel.textColor = kColor(0xffffff);
    [self.contentView addSubview:qyParm_nameLabel];
    self.qyParm_nameLabel = qyParm_nameLabel;
    
    
    
    UILabel *qyParm_tipLabel = [[UILabel alloc] init];
    qyParm_tipLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_tipLabel.font = kGlobelRegularFont(10);
    qyParm_tipLabel.textColor = kColor(0xffffff);
    qyParm_tipLabel.backgroundColor = kColor(0xFF96FF);
    [self.contentView addSubview:qyParm_tipLabel];
    self.qyParm_tipLabel = qyParm_tipLabel;
    
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_GifFaceModel *)model {
    
    if (model.seat_emoticon_id.isNotBlank) {
        
        self.iconImageView.hidden = NO;
        self.qyParm_nameLabel.hidden = NO;
        
        self.qyParm_nameLabel.text = @"";//model.seat_emoticon_name;
        
        
        NSString *giftIconDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGifFace];

        NSString *extention = [model.seat_emoticon_icon pathExtension];

        NSString *pathComnnent = [NSString stringWithFormat:@"%@%@.%@", model.seat_emoticon_name, model.seat_emoticon_id, extention];

        NSString *imageFilePath = [giftIconDirectory stringByAppendingPathComponent:pathComnnent];

        
        
        if ([[NSFileManager defaultManager] fileExistsAtPath:imageFilePath]) {
            self.iconImageView.image = [UIImage imageWithContentsOfFile:imageFilePath];
        } else {
            kWeakObj(self);
            [self.iconImageView qyFunc_setImageWithUrl:model.seat_emoticon_icon completion:^(UIImage * _Nonnull image) {
                kStrongObj(self);
                if (!image) return ;
                self.iconImageView.image = image;
                [QYCLA_CZHFileTool qyFunc_writeGifFaceToFileWithImage:image filePath:imageFilePath successBlock:nil];
            }];
        }
        
        self.qyParm_lockImgView.hidden = YES;
        self.qyParm_tipLabel.hidden = YES;
         if ([model.nobility_flg isEqualToString:@"Y"]) {




             self.qyParm_tipLabel.hidden = NO;
             self.qyParm_tipLabel.text = model.nobility_name;
             if ([model.nobility_show_flg isEqualToString:@"Y"]) {




                 self.qyParm_tipLabel.alpha = 1;
                 self.qyParm_lockImgView.hidden = YES;
             } else {
                 self.qyParm_tipLabel.alpha = 0.4;
                 self.qyParm_lockImgView.hidden = NO;
             }
         }
        
    } else {
        self.iconImageView.hidden = YES;
        self.qyParm_nameLabel.hidden = YES;
        self.qyParm_lockImgView.hidden = YES;
        self.qyParm_tipLabel.hidden = YES;
    }
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat iconImageViewH = kScaleWidth(60);
    
    CGFloat nameLabelH = kScaleWidth(13);
    
    CGFloat margin = kScaleWidth(6);
    
    CGFloat iconImageViewW = kScaleWidth(60);
    CGFloat iconImageViewY = (self.height - (iconImageViewH + nameLabelH + margin)) * 0.5;
    CGFloat iconImageViewX = (self.width - iconImageViewW) * 0.5;
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    self.qyParm_lockImgView.frame = self.iconImageView.frame;
    
    CGFloat rigthViewY = 0;
    CGFloat rigthViewW = kScaleWidth(32);
    CGFloat rigthViewH = kScaleWidth(32);
    CGFloat rigthViewX = (self.width - rigthViewW);
    
    self.qyParm_tipLabel.frame = CGRectMake(self.width - kScaleWidth(30), rigthViewY, kScaleWidth(30), kScaleWidth(14));
    [self.qyParm_tipLabel qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(14)/2];
    
    CGFloat nameLabelX = 0;
    CGFloat nameLabelY = self.iconImageView.bottom + margin;
    CGFloat nameLabelW = self.width - nameLabelX * 2;
    self.qyParm_nameLabel.frame = CGRectMake(nameLabelX, nameLabelY, nameLabelW, nameLabelH);
    

}


@end

@interface QYCLA_GifFaceDetailView ()<UICollectionViewDelegate, UICollectionViewDataSource>
@property (nonatomic, weak) UICollectionView *collectionView;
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
@end

static NSString *const reuseId = @"YZEGifFaceDetailCell";
@implementation QYCLA_GifFaceDetailView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}


- (void)qyFunc_setUpView {
    
    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kWidth / 4, ITEM_HEIGHE);
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    [collectionView registerClass:[YZEGifFaceDetailCell class] forCellWithReuseIdentifier:reuseId];
    collectionView.pagingEnabled = YES;
    collectionView.backgroundColor = [UIColor clearColor];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.bounces = NO;
    [self addSubview:collectionView];
    self.collectionView = collectionView;
    
    
    UIPageControl *pageControl = [[UIPageControl alloc] init];
    pageControl.currentPageIndicatorTintColor = kRGBColor(0xffffff, 1.0);
    pageControl.pageIndicatorTintColor = kRGBColor(0xffffff, 0.5);
    [self addSubview:pageControl];
    self.pageControl = pageControl;
    
    
}

- (void)qyFunc_setViewDataWithArray:(NSArray *)array {
    
    [self.qyParm_faceGroups addObjectsFromArray:array];
    
    _qyParm_sectionIndexInGroup = [NSMutableArray array];
    _qyParm_groupIndexInSection = [NSMutableArray array];
    _qyParm_itemIndexs = [NSMutableDictionary dictionary];
    _qyParm_pageCountInGroup = [NSMutableArray array];
    
    NSInteger sectionIndex = 0;
    for (NSInteger qyParm_groupIndex = 0; qyParm_groupIndex < _qyParm_faceGroups.count; ++qyParm_groupIndex) {
        YZEGifFaceTotalModel *group = _qyParm_faceGroups[qyParm_groupIndex];
        [_qyParm_sectionIndexInGroup addObject:@(sectionIndex)];
        int qyParm_itemCount = group.rowCount * group.itemCountPerRow;
        int qyParm_sectionCount = ceil(group.items.count * 1.0 / (qyParm_itemCount  - (group.needBackDelete ? 1 : 0)));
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
        YZEGifFaceTotalModel *qyParm_face = _qyParm_faceGroups[qyParm_groupIndex.integerValue];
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
        
        NSInteger count = [_qyParm_pageCountInGroup[0] intValue];
        
        _pageControl.numberOfPages = count;
        
 
        _pageControl.hidden = count <= 1;
        
        
    }
    [_collectionView reloadData];
    
    
    
    
}



- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return _qyParm_sectionCount;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    int qyParm_groupIndex = [_qyParm_groupIndexInSection[section] intValue];
    YZEGifFaceTotalModel *group = _qyParm_faceGroups[qyParm_groupIndex];
    return group.rowCount * group.itemCountPerRow;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEGifFaceDetailCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    int qyParm_groupIndex = [_qyParm_groupIndexInSection[indexPath.section] intValue];
    YZEGifFaceTotalModel *group = _qyParm_faceGroups[qyParm_groupIndex];
    
    NSNumber *index = [_qyParm_itemIndexs objectForKey:indexPath];
    if(index.integerValue < group.items.count){
        
        QYCLA_GifFaceModel *qyParm_detailModel = group.items[index.integerValue];
        
        [cell qyFunc_setCellDataWithModel:qyParm_detailModel];
        
        
    }
    else{
        [cell qyFunc_setCellDataWithModel:nil];
    }
    
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    int qyParm_groupIndex = [_qyParm_groupIndexInSection[indexPath.section] intValue];
    YZEGifFaceTotalModel *group = _qyParm_faceGroups[qyParm_groupIndex];
    
    NSNumber *index = [_qyParm_itemIndexs objectForKey:indexPath];
    
    
    if(index.integerValue >= group.items.count){
        
        return;
    }
   
    
    
    if(index.integerValue < group.items.count){
        

        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_detailViewDidSelectItemAtIndexPath:)]) {
            [self.delegate qyFunc_detailViewDidSelectItemAtIndexPath:[NSIndexPath indexPathForItem:index.integerValue inSection:qyParm_groupIndex]];
        }
    }
    else{
        
    }
 
}







- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat collectionViewX = 0;
    CGFloat collectionViewY = 0;
    CGFloat collectionViewW = self.width - collectionViewX * 0.5;
    CGFloat collectionViewH = (ITEM_HEIGHE + LINE_SPACE) * 2 - LINE_SPACE;
    self.collectionView.frame = CGRectMake(collectionViewX, collectionViewY, collectionViewW, collectionViewH);
    
    
    self.pageControl.top = self.collectionView.bottom + kScaleWidth(6);
    self.pageControl.centerX = self.width * 0.5;
    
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
        
        _pageControl.hidden = pageCount.integerValue <= 1;
        
        if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_detailViewScrollToMenuIndex:)]){
            [_delegate qyFunc_detailViewScrollToMenuIndex:_qyParm_curGroupIndex];
        }
    }
    _pageControl.currentPage = curSection - startSection.integerValue;
}


- (void)scrollToFaceGroupIndex:(NSInteger)index
{
    if(index > _qyParm_sectionIndexInGroup.count){
        return;
    }
    NSNumber *start = _qyParm_sectionIndexInGroup[index];
    NSNumber *count = _qyParm_pageCountInGroup[index];
    NSInteger curSection = ceil(_collectionView.contentOffset.x / _collectionView.frame.size.width);
    if(curSection > start.integerValue && curSection < start.integerValue + count.integerValue){
        return;
    }
    CGRect rect = CGRectMake(start.integerValue * _collectionView.frame.size.width, 0, _collectionView.frame.size.width, _collectionView.frame.size.height);
    [_collectionView scrollRectToVisible:rect animated:NO];
    [self scrollViewDidScroll:_collectionView];
}




- (NSMutableArray *)qyParm_faceGroups {
    
    if (!_qyParm_faceGroups) {
        _qyParm_faceGroups = [NSMutableArray array];
    }
    return _qyParm_faceGroups;
    
}



@end

 








