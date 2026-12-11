
#import "QYCLA_NBLEditGalleryView.h"
#import "QYCLA_NBLEditGalleryItemCell.h"

@interface QYCLA_NBLEditGalleryView()<UICollectionViewDelegate, UICollectionViewDataSource>

@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) NSArray *qyParm_editArr;

@end

static NSString *editItemCellIdentifier = @"editItemCellIdentifier";

@implementation QYCLA_NBLEditGalleryView


- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self initUI];
    }
    
    return self;
}


- (void)dealloc
{
    _collectionView.delegate = nil;
    _collectionView.dataSource = nil;
}


- (void)initUI
{
    [self addSubview:self.collectionView];
}


- (void)showFromView:(UIView *)view
{
    for (UIView *childView in view.subviews) {
        if ([childView isKindOfClass:[self class]]) {
            return;
        }
    }
    
    [view addSubview:self];
    [UIView animateWithDuration:0.3 animations:^{
        CGRect rect = view.frame;
        CGFloat originY = rect.size.height - self.frame.size.height;
        CGRect changedRect = self.frame;
        changedRect.origin.y = originY;
        self.frame = changedRect;
    }];
}


- (void)dismiss
{
    [UIView animateWithDuration:0.3 animations:^{
        CGRect rect = self.frame;
        rect.origin.y = rect.origin.y + rect.size.height;
        self.frame = rect;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}


- (UICollectionView *)collectionView
{
    if (!_collectionView) {
        UICollectionViewFlowLayout *qyParm_flowLayout = [[UICollectionViewFlowLayout alloc] init];
        qyParm_flowLayout.minimumLineSpacing = 0;
        qyParm_flowLayout.minimumInteritemSpacing = 1;
        UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:self.bounds collectionViewLayout:qyParm_flowLayout];
        collectionView.delegate = self;
        collectionView.dataSource = self;
        collectionView.backgroundColor = [UIColor whiteColor];
        [collectionView registerClass:[QYCLA_NBLEditGalleryItemCell class]
           forCellWithReuseIdentifier:editItemCellIdentifier];
        _collectionView = collectionView;
    }
    
    return _collectionView;
}


- (NSArray *)qyParm_editArr
{
    if (!_qyParm_editArr) {
        QYCLA_NBLEditInfo *copyInfo = [[QYCLA_NBLEditInfo alloc] init];
        copyInfo.qyParm_editType = kNBLEditTypeCopy;
        QYCLA_NBLEditInfo *cutInfo = [[QYCLA_NBLEditInfo alloc] init];
        cutInfo.qyParm_editType = kNBLEditTypeCut;
        QYCLA_NBLEditInfo *renameInfo = [[QYCLA_NBLEditInfo alloc] init];
        renameInfo.qyParm_editType = kNBLEditTypeRename;
        QYCLA_NBLEditInfo *deleteInfo = [[QYCLA_NBLEditInfo alloc] init];
        deleteInfo.qyParm_editType = kNBLEditTypeDelete;
        NSArray *qyParm_editArr = @[copyInfo, cutInfo, renameInfo, deleteInfo];
        _qyParm_editArr = qyParm_editArr;
    }
    
    return _qyParm_editArr;
}


- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView
{
    return 1;
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    return self.qyParm_editArr.count;
}


- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath
{
    QYCLA_NBLEditGalleryItemCell *itemCell = [collectionView dequeueReusableCellWithReuseIdentifier:editItemCellIdentifier
                                                                                 forIndexPath:indexPath];
    QYCLA_NBLEditInfo *editInfo = self.qyParm_editArr[indexPath.row];
    [itemCell updateCellWithFileInfo:editInfo];
    return itemCell;
}


- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    return CGSizeMake(([[UIScreen mainScreen] bounds].size.width - 3) / 4, 60);
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath
{
    [collectionView deselectItemAtIndexPath:indexPath animated:YES];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(editCollectionViewDidSelectEditInfo:)]) {
        [self.delegate editCollectionViewDidSelectEditInfo:self.qyParm_editArr[indexPath.row]];
    }
}


@end
