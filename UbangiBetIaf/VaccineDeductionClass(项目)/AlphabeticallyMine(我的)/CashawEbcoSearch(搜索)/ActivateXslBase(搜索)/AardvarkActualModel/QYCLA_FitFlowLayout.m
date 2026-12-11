
#import "QYCLA_FitFlowLayout.h"

@interface QYCLA_FitFlowLayout ()
@property (nonatomic, strong) NSMutableArray *qyParm_itemAttributes;
@end

@implementation QYCLA_FitFlowLayout
- (id)init
{
    if (self = [super init]) {
        self.scrollDirection = UICollectionViewScrollDirectionVertical;
        self.minimumInteritemSpacing = 0;
        self.minimumLineSpacing = 0;
        self.sectionInset = UIEdgeInsetsMake(0, 0, 0, 0);
    }
    
    return self;
}

- (void)prepareLayout
{
    [super prepareLayout];
    
    NSInteger qyParm_itemCount = [[self collectionView] numberOfItemsInSection:0];
    self.qyParm_itemAttributes = [NSMutableArray arrayWithCapacity:qyParm_itemCount];
    
    CGFloat qyParm_xOffset = self.sectionInset.left;
    CGFloat qyParm_yOffset = self.sectionInset.top;
    CGFloat xNextOffset = self.sectionInset.left;
    for (NSInteger idx = 0; idx < qyParm_itemCount; idx++) {
        NSIndexPath *indexPath = [NSIndexPath indexPathForItem:idx inSection:0];
        CGSize itemSize = [self.delegate collectionView:self.collectionView layout:self sizeForItemAtIndexPath:indexPath];
        
        xNextOffset+=(self.minimumInteritemSpacing + itemSize.width);
        if (xNextOffset - self.minimumInteritemSpacing > [self collectionView].bounds.size.width - self.sectionInset.right) {
            qyParm_xOffset = self.sectionInset.left;
            xNextOffset = (self.sectionInset.left + self.minimumInteritemSpacing + itemSize.width);
            qyParm_yOffset += (itemSize.height + self.minimumLineSpacing);
        }
        else
        {
            qyParm_xOffset = xNextOffset - (self.minimumInteritemSpacing + itemSize.width);
        }
        
        UICollectionViewLayoutAttributes *layoutAttributes =
        [UICollectionViewLayoutAttributes layoutAttributesForCellWithIndexPath:indexPath];
        
        layoutAttributes.frame = CGRectMake(qyParm_xOffset, qyParm_yOffset, itemSize.width, itemSize.height);
        [_qyParm_itemAttributes addObject:layoutAttributes];
    }
}

- (UICollectionViewLayoutAttributes *)layoutAttributesForItemAtIndexPath:(NSIndexPath *)indexPath
{
    return (self.qyParm_itemAttributes)[indexPath.item];
}

- (NSArray *)layoutAttributesForElementsInRect:(CGRect)rect
{
    return [self.qyParm_itemAttributes filteredArrayUsingPredicate:[NSPredicate predicateWithBlock:^BOOL(UICollectionViewLayoutAttributes *evaluatedObject, NSDictionary *bindings) {
        return CGRectIntersectsRect(rect, [evaluatedObject frame]);
    }]];
}

- (BOOL)shouldInvalidateLayoutForBoundsChange:(CGRect)newBounds
{
    return NO;
}

@end
