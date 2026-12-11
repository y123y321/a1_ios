
#import "QYCLA_HorizontalFitFlowLayout.h"

@interface QYCLA_HorizontalFitFlowLayout ()
@property (nonatomic, strong) NSMutableArray<UICollectionViewLayoutAttributes *> *qyParm_attrsArray;
@property (nonatomic, assign) CGFloat qyParm_contentWidth;
@end

@implementation QYCLA_HorizontalFitFlowLayout

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        
        self.sectionInset = UIEdgeInsetsMake(0, kScaleWidth(15), 0, kScaleWidth(15));
        
         self.qyParm_contentWidth = self.sectionInset.left;
    }
    return self;
}

-(void)prepareLayout
{
    
   
    [self qyParm_defaultConfig];
    
}

- (void)qyParm_defaultConfig {
    
    
    
    for (NSInteger i = self.qyParm_attrsArray.count; i < [self.collectionView numberOfItemsInSection:0]; i++) {
        NSIndexPath *indexPath = [NSIndexPath indexPathForItem:i inSection:0];
        [self.qyParm_attrsArray addObject:[self layoutAttributesForItemAtIndexPath:indexPath]];
    }
}

- (NSArray<UICollectionViewLayoutAttributes *> *)layoutAttributesForElementsInRect:(CGRect)rect
{
    return self.qyParm_attrsArray;
}

-(UICollectionViewLayoutAttributes *)layoutAttributesForItemAtIndexPath:(NSIndexPath *)indexPath
{
    UICollectionViewLayoutAttributes *qyParm_arrs = [UICollectionViewLayoutAttributes layoutAttributesForCellWithIndexPath:indexPath];
    
    CGSize size = [self.delegate collectionView:self.collectionView layout:self sizeForItemAtIndexPath:indexPath];
    
    CGFloat x = self.qyParm_contentWidth;
    
    self.qyParm_contentWidth = x + size.width + self.minimumLineSpacing;
    
    kLog(@"---%f---%f---%f", x, self.qyParm_contentWidth, size.width);
    
    qyParm_arrs.frame = CGRectMake(x, 0, size.width, size.height);
    

    return qyParm_arrs;
}

- (void)calculateFrames {
    
    self.qyParm_contentWidth = self.sectionInset.left;

    CGFloat w = 0;

    if (self.qyParm_attrsArray.count == 1) {
        w = kScaleWidth(100);
    } else {
        w = kScaleWidth(100);
    }
    self.qyParm_contentWidth += w;

    self.qyParm_contentWidth += self.sectionInset.right;
}


- (CGSize)collectionViewContentSize {
    
    return CGSizeMake(self.qyParm_contentWidth + self.sectionInset.right, self.collectionView.frame.size.height);
    
}

- (NSMutableArray<UICollectionViewLayoutAttributes *> *)qyParm_attrsArray {
    
    if (!_qyParm_attrsArray) {
        _qyParm_attrsArray = [NSMutableArray array];
    }
    return _qyParm_attrsArray;
    
}
@end
