//
//  HistoryCollectionViewFlowLayout.m
//  OpenMall
//
//  Created by 猫王之王 on 9/10/20.
//  Copyright © 2020 tudu. All rights reserved.
//

#import "HistoryCollectionViewFlowLayout.h"



@implementation HistoryCollectionViewFlowLayout


//设置两个item之间的最小距离固定为5

//自己声明两个item之间的最大距离属性maximumInteritemSpacing 通过下面方法设置。


//- (NSArray<UICollectionViewLayoutAttributes *> *)layoutAttributesForElementsInRect:(CGRect)rect
//{
//    //使用系统帮我们计算好的结果。
//    NSArray *attributes = [super layoutAttributesForElementsInRect:rect];
//
//    //第0个cell没有上一个cell，所以从1开始
//    for(int i = 1; i < [attributes count]; ++i) {
//        //这里 UICollectionViewLayoutAttributes 的排列总是按照 indexPath的顺序来的。
//        UICollectionViewLayoutAttributes *curAttr = attributes[i];
//        UICollectionViewLayoutAttributes *preAttr = attributes[i-1];
//
//        NSInteger origin = CGRectGetMaxX(preAttr.frame);
//        //根据  maximumInteritemSpacing 计算出的新的 x 位置
//        CGFloat targetX = origin + 10;
//        // 只有系统计算的间距大于  maximumInteritemSpacing 时才进行调整
//        if (CGRectGetMinX(curAttr.frame) > targetX) {
//            // 换行时不用调整
//            if (targetX + CGRectGetWidth(curAttr.frame) < self.collectionViewContentSize.width) {
//                CGRect frame = curAttr.frame;
//                frame.origin.x = targetX;
//                curAttr.frame = frame;
//            }
//        }
//    }
//    return attributes;
//}


- (instancetype)init {
    if (self = [super init]) {
    }
    return self;
}

- (void)prepareLayout {
    [super prepareLayout];
}

//定义屏幕展示的范围和数量
- (NSArray *)layoutAttributesForElementsInRect:(CGRect)rect {
    // 获取系统计算好的Attributes
    NSArray * attributesToReturn = [[NSArray alloc] initWithArray:[super layoutAttributesForElementsInRect:rect] copyItems:YES];//copyItems将系统的Attributes进行拷贝
    // 遍历
    for (UICollectionViewLayoutAttributes* attributes in attributesToReturn) {

        if (nil == attributes.representedElementKind) {
            NSIndexPath* indexPath = attributes.indexPath;
            //对每个attributes的frame重新布局
            attributes.frame = [self layoutAttributesForItemAtIndexPath:indexPath].frame;
        }
    }
    return attributesToReturn;
}

//定义cell的布局
- (UICollectionViewLayoutAttributes *)layoutAttributesForItemAtIndexPath:(NSIndexPath *)indexPath {
    // 获取系统计算好的当前的Attributes
    UICollectionViewLayoutAttributes * currentItemAttributes =
    [[super layoutAttributesForItemAtIndexPath:indexPath] copy];

    //设置内边距
    UIEdgeInsets sectionInset = [(UICollectionViewFlowLayout *)self.collectionView.collectionViewLayout sectionInset];

    //如果是第一个item。则其frame.origin.x直接在内边距的左边。重置currentItemAttributes的frame 返回currentItemAttributes

    if (indexPath.item == 0) { // first item of section
        CGRect frame = currentItemAttributes.frame;
        frame.origin.x = sectionInset.left; // first item of the section should always be left aligned
        currentItemAttributes.frame = frame;
        //返回currentItemAttributes
        return currentItemAttributes;
    }

    //如果不是第一个item。则需要获取前一个item的Attributes的frame属性

    NSIndexPath* previousIndexPath = [NSIndexPath indexPathForItem:indexPath.item-1 inSection:indexPath.section];
    CGRect previousFrame = [self layoutAttributesForItemAtIndexPath:previousIndexPath].frame;

    //前一个item与当前的item的相邻点
    CGFloat previousFrameRightPoint = previousFrame.origin.x + previousFrame.size.width + self.listItemSpace;
    //当前的frame
    CGRect currentFrame = currentItemAttributes.frame;
    //
    CGRect strecthedCurrentFrame = CGRectMake(0,
                                              currentFrame.origin.y,
                                              self.collectionView.frame.size.width,
                                              currentFrame.size.height);

    if (!CGRectIntersectsRect(previousFrame, strecthedCurrentFrame)) {

        CGRect frame = currentItemAttributes.frame;
        frame.origin.x = sectionInset.left; // first item on the line should always be left aligned
        currentItemAttributes.frame = frame;
        //返回currentItemAttributes
        return currentItemAttributes;
    }
    //如果如果两个结构体有交错。将前一个item与当前的item的相邻点previousFrameRightPoint赋值给当前的item的frame.origin.x
    CGRect frame = currentItemAttributes.frame;
    frame.origin.x = previousFrameRightPoint;
    currentItemAttributes.frame = frame;
    //返回currentItemAttributes
    return currentItemAttributes;
}



@end
