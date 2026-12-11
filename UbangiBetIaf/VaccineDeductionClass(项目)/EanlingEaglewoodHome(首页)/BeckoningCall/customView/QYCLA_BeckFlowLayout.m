//
//  QYCLA_BeckFlowLayout.m
//  QYPUCT
//
//  Created by wqw on 2022/3/24.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_BeckFlowLayout.h"

@implementation QYCLA_BeckFlowLayout


- (void)prepareLayout{
    [super prepareLayout];
    
//    self.minimumLineSpacing = kScaleWidth(22);
//    self.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    self.collectionView.decelerationRate = UIScrollViewDecelerationRateFast;//速率
    
}

- (NSArray *)layoutAttributesForElementsInRect:(CGRect)rect
{
    //获得super已经计算好的布局属性
    NSArray *array =[super layoutAttributesForElementsInRect:rect] ;
    //计算collectionView最中心点的X的值(用contentsize的X偏移量+collectionView宽度的一半)
    CGFloat centerX = self.collectionView.contentOffset.x +self.collectionView.frame.size.width*0.5;

    //在原有布局的基础上,进行微调
    for (UICollectionViewLayoutAttributes *attrs in array) {
        CGFloat delta = ABS(attrs.center.x - centerX);
    //根据间距值 计算cell的缩放比例
        CGFloat scale =1- delta/self.collectionView.frame.size.width ;
    //设置缩放比例
        
        if (scale <0.9) {
            scale = 0.9;
        }
        attrs.transform = CGAffineTransformMakeScale(scale, scale);
    }
    return array;
}



- (BOOL)shouldInvalidateLayoutForBoundsChange:(CGRect)newBounds {
    return YES;
}



//返回滚动停止的点 自动对齐中心
- (CGPoint)targetContentOffsetForProposedContentOffset:(CGPoint)proposedContentOffset withScrollingVelocity:(CGPoint)velocity{

    CGFloat  offSetAdjustment = MAXFLOAT;

    //预期停止水平中心点
    CGFloat horizotalCenter = proposedContentOffset.x + self.collectionView.bounds.size.width / 2;

    //预期滚动停止时的屏幕区域
    CGRect targetRect = CGRectMake(proposedContentOffset.x, 0, self.collectionView.bounds.size.width, self.collectionView.bounds.size.height);

    //找出最接近中心点的item
    NSArray *array = [super layoutAttributesForElementsInRect:targetRect];
    for (UICollectionViewLayoutAttributes * attributes in array) {
        CGFloat currentCenterX = attributes.center.x;
        if (ABS(currentCenterX - horizotalCenter) < ABS(offSetAdjustment)) {
            offSetAdjustment = currentCenterX - horizotalCenter;
        }
    }
    //
    
    return CGPointMake(proposedContentOffset.x + offSetAdjustment, proposedContentOffset.y);

}



@end
