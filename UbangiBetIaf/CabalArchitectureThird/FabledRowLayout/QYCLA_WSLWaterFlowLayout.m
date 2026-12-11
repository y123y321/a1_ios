//  Copyright © 2017年 https://www.jianshu.com/u/e15d1f644bea All rights reserved.

#import "QYCLA_WSLWaterFlowLayout.h"




static const NSInteger WSLDefaultColumeCount = 2;



static const NSInteger WSLDefaultRowCount = 5;




static const NSInteger WSLDefaultColumeMargin = 10;



static const CGFloat WSLDefaultRowMargin = 10;



static const UIEdgeInsets WSLDefaultEdgeInset = {10, 10, 10, 10};



@interface QYCLA_WSLWaterFlowLayout ()




@property (strong, nonatomic) NSMutableArray *qyParm_attrsArray;




@property (nonatomic, strong) NSMutableArray *qyParm_columnHeights;



@property (nonatomic, strong) NSMutableArray *qyParm_rowWidths;




@property (nonatomic, assign) CGFloat maxColumnHeight;



@property (nonatomic, assign) CGFloat maxRowWidth;




-(NSInteger)qyParm_columnCount;



-(NSInteger)rowCount;




-(CGFloat)rowMargin;



-(CGFloat)columnMargin;



-(UIEdgeInsets)edgeInsets;

@end

@implementation QYCLA_WSLWaterFlowLayout


-(CGFloat)columnMargin {
    if ([self.delegate respondsToSelector:@selector(columnMarginInWaterFlowLayout:)]) {
        return [self.delegate columnMarginInWaterFlowLayout:self];
    } else {
        return  WSLDefaultColumeMargin;
    }
}

-(CGFloat)rowMargin {
    if ([self.delegate respondsToSelector:@selector(rowMarginInWaterFlowLayout:)]) {
        return [self.delegate rowMarginInWaterFlowLayout:self];
    } else {
        return WSLDefaultRowMargin;
    }
}

-(NSInteger)qyParm_columnCount {
    if ([self.delegate respondsToSelector:@selector(columnCountInWaterFlowLayout:)]) {
        return [self.delegate columnCountInWaterFlowLayout:self];
    } else {
        return  WSLDefaultColumeCount;
    }
}

-(NSInteger)rowCount{
    
    if ([self.delegate respondsToSelector:@selector(rowCountInWaterFlowLayout:)]) {
        return [self.delegate rowCountInWaterFlowLayout:self];
    } else {
        return  WSLDefaultRowCount;
    }
}

-(UIEdgeInsets)edgeInsets {
    if ([self.delegate respondsToSelector:@selector(edgeInsetInWaterFlowLayout:)]) {
        return [self.delegate edgeInsetInWaterFlowLayout:self];
    } else {
        return  WSLDefaultEdgeInset;
    }
}

- (NSMutableArray *)qyParm_columnHeights {
    if (!_qyParm_columnHeights) {
        _qyParm_columnHeights = [NSMutableArray array];
    }
    return _qyParm_columnHeights;
}
- (NSMutableArray *)qyParm_rowWidths {
    if (!_qyParm_rowWidths) {
        _qyParm_rowWidths = [NSMutableArray array];
    }
    return _qyParm_rowWidths;
}

-(NSMutableArray *)qyParm_attrsArray {
    if (_qyParm_attrsArray == nil) {
        _qyParm_attrsArray = [NSMutableArray array];
    }
    return _qyParm_attrsArray;
}





-(void)prepareLayout {
    
    [super prepareLayout];
    
    if (self.qyParm_flowLayoutStyle == WSLWaterFlowVerticalEqualWidth) {
        
        self.maxColumnHeight = 0;
        [self.qyParm_columnHeights removeAllObjects];
        for (NSInteger i = 0; i < self.qyParm_columnCount; i++) {
            [self.qyParm_columnHeights addObject:@(self.edgeInsets.top)];
        }
        
    }else if (self.qyParm_flowLayoutStyle == WSLWaterFlowHorizontalEqualHeight){
        
        self.maxRowWidth = 0;
        [self.qyParm_rowWidths removeAllObjects];
        for (NSInteger i = 0; i < self.rowCount; i++) {
            [self.qyParm_rowWidths addObject:@(self.edgeInsets.left)];
        }
        
    }else if (self.qyParm_flowLayoutStyle == WSLWaterFlowVerticalEqualHeight || self.qyParm_flowLayoutStyle == WSLLineWaterFlow){
        
        self.maxColumnHeight = 0;
        [self.qyParm_columnHeights removeAllObjects];
        [self.qyParm_columnHeights addObject:@(self.edgeInsets.top)];
        
        self.maxRowWidth = 0;
        [self.qyParm_rowWidths removeAllObjects];
        [self.qyParm_rowWidths addObject:@(self.edgeInsets.left)];
        
    }else if(self.qyParm_flowLayoutStyle == WSLWaterFlowHorizontalGrid){
        
        self.maxColumnHeight = 0;
        
        self.maxRowWidth = 0;
        [self.qyParm_rowWidths removeAllObjects];
        for (NSInteger i = 0; i < 2; i++) {
            [self.qyParm_rowWidths addObject:@(self.edgeInsets.left)];
        }
        
    }
    
    [self.qyParm_attrsArray removeAllObjects];
    
    NSInteger qyParm_sectionCount =  [self.collectionView numberOfSections];
    for(NSInteger section = 0; section < qyParm_sectionCount; section++){
        
        if([self.delegate respondsToSelector:@selector(waterFlowLayout:sizeForHeaderViewInSection:)]){
            UICollectionViewLayoutAttributes *headerAttrs = [self layoutAttributesForSupplementaryViewOfKind:UICollectionElementKindSectionHeader atIndexPath:[NSIndexPath indexPathForItem:0 inSection:section]];
            [self.qyParm_attrsArray addObject:headerAttrs];
        }
        
        NSInteger rowCount = [self.collectionView numberOfItemsInSection:section];
        for (NSInteger row = 0; row < rowCount; row++) {
            NSIndexPath *indexPath = [NSIndexPath indexPathForItem:row inSection:section];
            UICollectionViewLayoutAttributes *qyParm_attrs = [self layoutAttributesForItemAtIndexPath:indexPath];
            [self.qyParm_attrsArray addObject:qyParm_attrs];
        }
        
        if([self.delegate respondsToSelector:@selector(waterFlowLayout:sizeForFooterViewInSection:)]){
            UICollectionViewLayoutAttributes *footerAttrs = [self layoutAttributesForSupplementaryViewOfKind:UICollectionElementKindSectionFooter atIndexPath:[NSIndexPath indexPathForItem:0 inSection:section]];
            [self.qyParm_attrsArray addObject:footerAttrs];
        }
        
    }
}




-(NSArray<UICollectionViewLayoutAttributes *> *)layoutAttributesForElementsInRect:(CGRect)rect {
    return self.qyParm_attrsArray;
}




-(UICollectionViewLayoutAttributes *)layoutAttributesForItemAtIndexPath:(NSIndexPath *)indexPath {
    UICollectionViewLayoutAttributes *qyParm_attrs = [UICollectionViewLayoutAttributes  layoutAttributesForCellWithIndexPath:indexPath];
    
    if (self.qyParm_flowLayoutStyle == WSLWaterFlowVerticalEqualWidth) {
        
        qyParm_attrs.frame = [self itemFrameOfVerticalWaterFlow:indexPath];
        
    }else if (self.qyParm_flowLayoutStyle == WSLWaterFlowHorizontalEqualHeight){
        
        qyParm_attrs.frame = [self itemFrameOfHorizontalWaterFlow:indexPath];
        
    }else if(self.qyParm_flowLayoutStyle == WSLWaterFlowVerticalEqualHeight){
        
        qyParm_attrs.frame = [self itemFrameOfVHWaterFlow:indexPath];
        
    }else if(self.qyParm_flowLayoutStyle == WSLLineWaterFlow){
        
        qyParm_attrs.frame = [self itemFrameOfLineWaterFlow:indexPath];
        
        CGFloat delta = fabs((qyParm_attrs.center.x - self.collectionView.contentOffset.x) - self.collectionView.frame.size.width * 0.5);
        
        CGFloat scale = 1 - delta / (self.collectionView.frame.size.width * 0.5) * 0.25;
        
        qyParm_attrs.transform = CGAffineTransformMakeScale(scale, scale);
        
    }else if (self.qyParm_flowLayoutStyle == WSLWaterFlowHorizontalGrid){
        
        qyParm_attrs.frame = [self itemFrameOfHorizontalGridWaterFlow:indexPath];
    }
    
    return qyParm_attrs;
}




- (UICollectionViewLayoutAttributes *)layoutAttributesForSupplementaryViewOfKind:(NSString *)elementKind atIndexPath:(NSIndexPath *)indexPath{
    
    UICollectionViewLayoutAttributes *attri;
    
    if ([UICollectionElementKindSectionHeader isEqualToString:elementKind]) {
        
        attri = [UICollectionViewLayoutAttributes layoutAttributesForSupplementaryViewOfKind:UICollectionElementKindSectionHeader withIndexPath:indexPath];
        
        attri.frame = [self headerViewFrameOfVerticalWaterFlow:indexPath];
        
    }else {
        
        attri = [UICollectionViewLayoutAttributes layoutAttributesForSupplementaryViewOfKind:UICollectionElementKindSectionFooter withIndexPath:indexPath];
        
        attri.frame = [self footerViewFrameOfVerticalWaterFlow:indexPath];
        
    }
    
    return attri;
    
}







-(CGSize)collectionViewContentSize {
    
    if (self.qyParm_flowLayoutStyle == WSLWaterFlowVerticalEqualWidth) {
        
        return CGSizeMake(0, self.maxColumnHeight + self.edgeInsets.bottom);
        
    }else if (self.qyParm_flowLayoutStyle == WSLWaterFlowHorizontalEqualHeight){
        
        return CGSizeMake(self.maxRowWidth + self.edgeInsets.right, 0);
        
    }else if(self.qyParm_flowLayoutStyle == WSLWaterFlowVerticalEqualHeight){
        
        return CGSizeMake(0 , self.maxColumnHeight + self.edgeInsets.bottom);
    }else if(self.qyParm_flowLayoutStyle == WSLLineWaterFlow){
        
        return CGSizeMake(self.maxRowWidth + self.edgeInsets.right , 0);
    }else if(self.qyParm_flowLayoutStyle == WSLWaterFlowHorizontalGrid){
        
        return CGSizeMake(self.maxRowWidth + self.edgeInsets.right,self.collectionView.frame.size.height);
    }
    
    return CGSizeMake(0, 0);
    
}


- (CGRect)itemFrameOfVerticalWaterFlow:(NSIndexPath *)indexPath{
    
    CGFloat collectionW = self.collectionView.frame.size.width;
    CGFloat w = (collectionW - self.edgeInsets.left - self.edgeInsets.right - (self.qyParm_columnCount - 1) * self.columnMargin) / self.qyParm_columnCount;
    CGFloat h = [self.delegate waterFlowLayout:self sizeForItemAtIndexPath:indexPath].height;
    
    NSInteger destColumn = 0;
    CGFloat minColumnHeight = [self.qyParm_columnHeights[0] doubleValue];
    for (NSInteger i = 1; i < self.qyParm_columnCount; i++) {
        CGFloat columnHeight = [self.qyParm_columnHeights[i] doubleValue];
        if (minColumnHeight > columnHeight) {
            minColumnHeight = columnHeight;
            destColumn = i;
        }
    }
    
    CGFloat x = self.edgeInsets.left + destColumn * (w + self.columnMargin);
    CGFloat y = minColumnHeight;
    if (y != self.edgeInsets.top) {
        y += self.rowMargin;
    }
    
    self.qyParm_columnHeights[destColumn] = @(CGRectGetMaxY(CGRectMake(x, y, w, h)));
    CGFloat columnHeight = [self.qyParm_columnHeights[destColumn] doubleValue];
    if (self.maxColumnHeight < columnHeight) {
        self.maxColumnHeight = columnHeight;
    }
    
    return CGRectMake(x, y, w, h);
}

- (CGRect)itemFrameOfVHWaterFlow:(NSIndexPath *)indexPath{
    
    CGFloat collectionW = self.collectionView.frame.size.width;
    
    CGSize headViewSize = CGSizeMake(0, 0);
    if([self.delegate respondsToSelector:@selector(waterFlowLayout:sizeForHeaderViewInSection:)]){
        headViewSize = [self.delegate waterFlowLayout:self sizeForHeaderViewInSection:indexPath.section];
    }
    
    CGFloat w = [self.delegate waterFlowLayout:self sizeForItemAtIndexPath:indexPath].width;
    CGFloat h = [self.delegate waterFlowLayout:self sizeForItemAtIndexPath:indexPath].height;
    
    CGFloat x;
    CGFloat y;
    
    if (collectionW - [[self.qyParm_rowWidths firstObject] floatValue] > w + self.edgeInsets.right) {
        
        x = [[self.qyParm_rowWidths firstObject] floatValue] == ((float)self.edgeInsets.left)  ? self.edgeInsets.left : [[self.qyParm_rowWidths firstObject] floatValue] + self.columnMargin;
        if ([[self.qyParm_columnHeights firstObject] floatValue] == self.edgeInsets.top) {
            y = self.edgeInsets.top;
        }else if ([[self.qyParm_columnHeights firstObject] floatValue] == self.edgeInsets.top + headViewSize.height) {
            y =  self.edgeInsets.top + headViewSize.height + self.rowMargin;
        }else{
            y = [[self.qyParm_columnHeights firstObject] floatValue] - h;
        }
        [self.qyParm_rowWidths replaceObjectAtIndex:0 withObject:@(x + w )];
        
        if ([[self.qyParm_columnHeights firstObject] floatValue] == self.edgeInsets.top || [[self.qyParm_columnHeights firstObject] floatValue] == self.edgeInsets.top + headViewSize.height) {
            [self.qyParm_columnHeights replaceObjectAtIndex:0 withObject:@(y + h)];
        }
        
    }else if(collectionW - [[self.qyParm_rowWidths firstObject] floatValue] == w + self.edgeInsets.right){
        x = self.edgeInsets.left;
        y = [[self.qyParm_columnHeights firstObject] floatValue] + self.rowMargin;
        [self.qyParm_rowWidths replaceObjectAtIndex:0 withObject:@(x + w)];
        [self.qyParm_columnHeights replaceObjectAtIndex:0 withObject:@(y + h)];
        
    }else{
        x = self.edgeInsets.left;
        y = [[self.qyParm_columnHeights firstObject] floatValue]  + self.rowMargin;
        [self.qyParm_rowWidths replaceObjectAtIndex:0 withObject:@(x + w)];
        [self.qyParm_columnHeights replaceObjectAtIndex:0 withObject:@(y + h)];
    }
    
    self.maxColumnHeight = [[self.qyParm_columnHeights firstObject] floatValue] ;
    
    return CGRectMake(x, y, w, h);
    
}

- (CGRect)itemFrameOfHorizontalWaterFlow:(NSIndexPath *)indexPath{
    
    CGFloat collectionH = self.collectionView.frame.size.height;
    CGFloat h = (collectionH - self.edgeInsets.top - self.edgeInsets.bottom - (self.rowCount - 1) * self.rowMargin) / self.rowCount;
    CGFloat w = [self.delegate waterFlowLayout:self sizeForItemAtIndexPath:indexPath].width;
    
    NSInteger destRow = 0;
    CGFloat minRowWidth = [self.qyParm_rowWidths[0] doubleValue];
    for (NSInteger i = 1; i < self.qyParm_rowWidths.count; i++) {
        CGFloat rowWidth = [self.qyParm_rowWidths[i] doubleValue];
        if (minRowWidth > rowWidth) {
            minRowWidth = rowWidth;
            destRow = i;
        }
    }
    
    CGFloat y = self.edgeInsets.top + destRow * (h + self.rowMargin);
    CGFloat x = minRowWidth;
    if (x != self.edgeInsets.left) {
        x += self.columnMargin;
    }
    
    self.qyParm_rowWidths[destRow] = @(CGRectGetMaxX(CGRectMake(x, y, w, h)));
    CGFloat rowWidth = [self.qyParm_rowWidths[destRow] doubleValue];
    if (self.maxRowWidth < rowWidth) {
        self.maxRowWidth = rowWidth ;
    }
    
    return CGRectMake(x, y, w, h);
    
}

- (CGRect)itemFrameOfHorizontalGridWaterFlow:(NSIndexPath *)indexPath{
    
    CGFloat collectionH = self.collectionView.frame.size.height;
    CGFloat h = [self.delegate waterFlowLayout:self sizeForItemAtIndexPath:indexPath].height;
    CGFloat w = [self.delegate waterFlowLayout:self sizeForItemAtIndexPath:indexPath].width;
    
    CGFloat x = 0;
    CGFloat y = 0;
    
    NSInteger destRow = 0;
    CGFloat minRowWidth = [self.qyParm_rowWidths[destRow] doubleValue];
    for (NSInteger i = 1; i < self.qyParm_rowWidths.count; i++) {
        CGFloat rowWidth = [self.qyParm_rowWidths[i] doubleValue];
        if (minRowWidth > rowWidth) {
            minRowWidth = rowWidth;
            destRow = i;
        }
    }
    
    y = destRow == 0 ? self.edgeInsets.top : self.edgeInsets.top + h + self.rowMargin;
    
    x = [self.qyParm_rowWidths[destRow] doubleValue] == self.edgeInsets.left ? self.edgeInsets.left : [self.qyParm_rowWidths[destRow] doubleValue] + self.columnMargin;
    if (h >= collectionH - self.edgeInsets.bottom - self.edgeInsets.top) {
        x = [self.qyParm_rowWidths[destRow] doubleValue] == self.edgeInsets.left ? self.edgeInsets.left : self.maxRowWidth + self.columnMargin;
        for (NSInteger i = 0; i < 2; i++) {
            self.qyParm_rowWidths[i] = @(x + w);
        }
    }else{
        self.qyParm_rowWidths[destRow] = @(x + w);
    }
    if (self.maxRowWidth < x + w) {
        self.maxRowWidth = x + w ;
    }
    
    return CGRectMake(x, y, w, h);
    
}

- (CGRect)itemFrameOfLineWaterFlow:(NSIndexPath *)indexPath{
    
    CGFloat collectionH = self.collectionView.frame.size.height;
    CGFloat h = [self.delegate waterFlowLayout:self sizeForItemAtIndexPath:indexPath].height;
    CGFloat w = [self.delegate waterFlowLayout:self sizeForItemAtIndexPath:indexPath].width;
    
    CGFloat y = self.edgeInsets.top;
    CGFloat x = [[self.qyParm_rowWidths firstObject] floatValue];
    if (x != self.edgeInsets.left) {
        x += self.columnMargin;
    }
    
    [self.qyParm_rowWidths replaceObjectAtIndex:0 withObject:@(x + w)];
    self.maxRowWidth = [[self.qyParm_rowWidths firstObject] floatValue];
    
    return CGRectMake(x, y, w, h);
}

- (CGRect)headerViewFrameOfVerticalWaterFlow:(NSIndexPath *)indexPath{
    
    CGSize size = CGSizeZero;
    
    if([self.delegate respondsToSelector:@selector(waterFlowLayout:sizeForHeaderViewInSection:)]){
        size = [self.delegate waterFlowLayout:self sizeForHeaderViewInSection:indexPath.section];
    }
    
    if (self.qyParm_flowLayoutStyle == WSLWaterFlowVerticalEqualWidth) {
        
        CGFloat x = 0;
        CGFloat y = self.maxColumnHeight == 0 ? self.edgeInsets.top : self.maxColumnHeight;
        if (![self.delegate respondsToSelector:@selector(waterFlowLayout:sizeForFooterViewInSection:)] || [self.delegate waterFlowLayout:self sizeForFooterViewInSection:indexPath.section].height == 0) {
            y = self.maxColumnHeight == 0 ? self.edgeInsets.top : self.maxColumnHeight + self.rowMargin;
        }
        
        self.maxColumnHeight = y + size.height ;
        
        [self.qyParm_columnHeights removeAllObjects];
        for (NSInteger i = 0; i < self.qyParm_columnCount; i++) {
            [self.qyParm_columnHeights addObject:@(self.maxColumnHeight)];
        }
        
        return CGRectMake(x , y, self.collectionView.frame.size.width, size.height);
        
    }else if (self.qyParm_flowLayoutStyle == WSLWaterFlowVerticalEqualHeight){
        
        CGFloat x = 0;
        CGFloat y = self.maxColumnHeight == 0 ? self.edgeInsets.top : self.maxColumnHeight;
        if (![self.delegate respondsToSelector:@selector(waterFlowLayout:sizeForFooterViewInSection:)] || [self.delegate waterFlowLayout:self sizeForFooterViewInSection:indexPath.section].height == 0) {
            y = self.maxColumnHeight == 0 ? self.edgeInsets.top : self.maxColumnHeight + self.rowMargin;
        }
        
        self.maxColumnHeight = y + size.height ;
        
        [self.qyParm_rowWidths replaceObjectAtIndex:0 withObject:@(self.collectionView.frame.size.width)];
        [self.qyParm_columnHeights replaceObjectAtIndex:0 withObject:@(self.maxColumnHeight)];
        
        return CGRectMake(x , y, self.collectionView.frame.size.width, size.height);
        
        
    }else if (self.qyParm_flowLayoutStyle == WSLWaterFlowHorizontalEqualHeight){
        
        
        
    }
    
    return CGRectMake(0, 0, 0, 0);
    
}
- (CGRect)footerViewFrameOfVerticalWaterFlow:(NSIndexPath *)indexPath{
    
    CGSize size = CGSizeZero;
    
    if([self.delegate respondsToSelector:@selector(waterFlowLayout:sizeForFooterViewInSection:)]){
        size = [self.delegate waterFlowLayout:self sizeForFooterViewInSection:indexPath.section];
    }
    
    if (self.qyParm_flowLayoutStyle == WSLWaterFlowVerticalEqualWidth ) {
        
        CGFloat x = 0;
        CGFloat y = size.height == 0 ? self.maxColumnHeight : self.maxColumnHeight + self.rowMargin;
        
        self.maxColumnHeight = y + size.height;
        
        [self.qyParm_columnHeights removeAllObjects];
        for (NSInteger i = 0; i < self.qyParm_columnCount; i++) {
            [self.qyParm_columnHeights addObject:@(self.maxColumnHeight)];
        }
        
        return  CGRectMake(x , y, self.collectionView.frame.size.width, size.height);
        
    }else if (self.qyParm_flowLayoutStyle == WSLWaterFlowVerticalEqualHeight){
        
        CGFloat x = 0;
        CGFloat y = size.height == 0 ? self.maxColumnHeight : self.maxColumnHeight + self.rowMargin;
        
        self.maxColumnHeight = y + size.height;
        
        [self.qyParm_rowWidths replaceObjectAtIndex:0 withObject:@(self.collectionView.frame.size.width)];
        [self.qyParm_columnHeights replaceObjectAtIndex:0 withObject:@(self.maxColumnHeight)];
        
        return  CGRectMake(x , y, self.collectionView.frame.size.width, size.height);
        
    }else if (self.qyParm_flowLayoutStyle == WSLWaterFlowHorizontalEqualHeight){
        
        
        
    }
    
    return CGRectMake(0, 0, 0, 0);
    
}

@end
