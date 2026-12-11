// Copyright (c) 2016年 任子丰 ( http://github.com/renzifeng )

#import "UIScrollView+NewTT_ZFPlayer.h"
#import <objc/runtime.h>
#import "QYCLA_ZFReachabilityManager.h"
#import "ZFPlayer.h"
#import "QYCLA_ZFKVOController.h"


@interface UIScrollView ()

@property (nonatomic) CGFloat qyParm_zf_lastOffsetY;
@property (nonatomic) CGFloat qyParm_zf_lastOffsetX;
@property (nonatomic) ZFPlayerScrollDirection qyParm_zf_scrollDirection;

@end

@implementation UIScrollView (ZFPlayer)


- (void)_scrollViewDidStopScroll {
    @weakify(self)
    [self zf_filterShouldPlayCellWhileScrolled:^(NSIndexPath * _Nonnull indexPath) {
        @strongify(self)
        if (self.qyParm_zf_scrollViewDidStopScrollCallback) self.qyParm_zf_scrollViewDidStopScrollCallback(indexPath);
    }];
}

- (void)_scrollViewBeginDragging {
    if (self.qyParm_zf_scrollViewDirection == ZFPlayerScrollViewDirectionVertical) {
        self.qyParm_zf_lastOffsetY = self.contentOffset.y;
    } else {
        self.qyParm_zf_lastOffsetX = self.contentOffset.x;
    }
}




- (void)_scrollViewScrollingDirectionVertical {
    CGFloat offsetY = self.contentOffset.y;
    self.qyParm_zf_scrollDirection = (offsetY - self.qyParm_zf_lastOffsetY > 0) ? ZFPlayerScrollDirectionUp : ZFPlayerScrollDirectionDown;
    self.qyParm_zf_lastOffsetY = offsetY;
    if (self.qyParm_zf_stopPlay) return;
    
    UIView *playerView;
    if (self.qyParm_zf_containerType == ZFPlayerContainerTypeCell) {
        if (self.contentOffset.y < 0) return;
        if (!self.qyParm_zf_playingIndexPath) return;
        
        UIView *cell = [self zf_getCellForIndexPath:self.qyParm_zf_playingIndexPath];
        if (!cell) {
            if (self.qyParm_zf_playerDidDisappearInScrollView) self.qyParm_zf_playerDidDisappearInScrollView(self.qyParm_zf_playingIndexPath);
            return;
        }
        playerView = [cell viewWithTag:self.qyParm_zf_containerViewTag];
    } else if (self.qyParm_zf_containerType == ZFPlayerContainerTypeView) {
        if (!self.qyParm_zf_containerView) return;
        playerView = self.qyParm_zf_containerView;
    }
    
    CGRect rect1 = [playerView convertRect:playerView.frame toView:self];
    CGRect rect = [self convertRect:rect1 toView:self.superview];
    CGFloat topSpacing = CGRectGetMinY(rect) - CGRectGetMinY(self.frame) - CGRectGetMinY(playerView.frame);
    CGFloat bottomSpacing = CGRectGetMaxY(self.frame) - CGRectGetMaxY(rect) + CGRectGetMinY(playerView.frame);
    CGFloat contentInsetHeight = CGRectGetMaxY(self.frame) - CGRectGetMinY(self.frame);
    
    CGFloat qyParm_playerDisapperaPercent = 0;
    CGFloat qyParm_playerApperaPercent = 0;
    
    if (self.qyParm_zf_scrollDirection == ZFPlayerScrollDirectionUp) { 
        if (topSpacing <= 0 && CGRectGetHeight(rect) != 0) {
            qyParm_playerDisapperaPercent = -topSpacing/CGRectGetHeight(rect);
            if (qyParm_playerDisapperaPercent > 1.0) qyParm_playerDisapperaPercent = 1.0;
            if (self.qyParm_zf_playerDisappearingInScrollView) self.qyParm_zf_playerDisappearingInScrollView(self.qyParm_zf_playingIndexPath, qyParm_playerDisapperaPercent);
        }
        
        if (topSpacing <= 0 && topSpacing > -CGRectGetHeight(rect)/2) {
            if (self.qyParm_zf_playerWillDisappearInScrollView) self.qyParm_zf_playerWillDisappearInScrollView(self.qyParm_zf_playingIndexPath);
        } else if (topSpacing <= -CGRectGetHeight(rect)) {
            if (self.qyParm_zf_playerDidDisappearInScrollView) self.qyParm_zf_playerDidDisappearInScrollView(self.qyParm_zf_playingIndexPath);
        } else if (topSpacing > 0 && topSpacing <= contentInsetHeight) {
            if (CGRectGetHeight(rect) != 0) {
                qyParm_playerApperaPercent = -(topSpacing-contentInsetHeight)/CGRectGetHeight(rect);
                if (qyParm_playerApperaPercent > 1.0) qyParm_playerApperaPercent = 1.0;
                if (self.qyParm_zf_playerAppearingInScrollView) self.qyParm_zf_playerAppearingInScrollView(self.qyParm_zf_playingIndexPath, qyParm_playerApperaPercent);
            }
            if (topSpacing <= contentInsetHeight && topSpacing > contentInsetHeight-CGRectGetHeight(rect)/2) {
                if (self.qyParm_zf_playerWillAppearInScrollView) self.qyParm_zf_playerWillAppearInScrollView(self.qyParm_zf_playingIndexPath);
            } else {
                if (self.qyParm_zf_playerDidAppearInScrollView) self.qyParm_zf_playerDidAppearInScrollView(self.qyParm_zf_playingIndexPath);
            }
        }
        
    } else if (self.qyParm_zf_scrollDirection == ZFPlayerScrollDirectionDown) { 
        if (bottomSpacing <= 0 && CGRectGetHeight(rect) != 0) {
            qyParm_playerDisapperaPercent = -bottomSpacing/CGRectGetHeight(rect);
            if (qyParm_playerDisapperaPercent > 1.0) qyParm_playerDisapperaPercent = 1.0;
            if (self.qyParm_zf_playerDisappearingInScrollView) self.qyParm_zf_playerDisappearingInScrollView(self.qyParm_zf_playingIndexPath, qyParm_playerDisapperaPercent);
        }
        
        if (bottomSpacing <= 0 && bottomSpacing > -CGRectGetHeight(rect)/2) {
            if (self.qyParm_zf_playerWillDisappearInScrollView) self.qyParm_zf_playerWillDisappearInScrollView(self.qyParm_zf_playingIndexPath);
        } else if (bottomSpacing <= -CGRectGetHeight(rect)) {
            if (self.qyParm_zf_playerDidDisappearInScrollView) self.qyParm_zf_playerDidDisappearInScrollView(self.qyParm_zf_playingIndexPath);
        } else if (bottomSpacing > 0 && bottomSpacing <= contentInsetHeight) {
            if (CGRectGetHeight(rect) != 0) {
                qyParm_playerApperaPercent = -(bottomSpacing-contentInsetHeight)/CGRectGetHeight(rect);
                if (qyParm_playerApperaPercent > 1.0) qyParm_playerApperaPercent = 1.0;
                if (self.qyParm_zf_playerAppearingInScrollView) self.qyParm_zf_playerAppearingInScrollView(self.qyParm_zf_playingIndexPath, qyParm_playerApperaPercent);
            }
            if (bottomSpacing <= contentInsetHeight && bottomSpacing > contentInsetHeight-CGRectGetHeight(rect)/2) {
                if (self.qyParm_zf_playerWillAppearInScrollView) self.qyParm_zf_playerWillAppearInScrollView(self.qyParm_zf_playingIndexPath);
            } else {
                if (self.qyParm_zf_playerDidAppearInScrollView) self.qyParm_zf_playerDidAppearInScrollView(self.qyParm_zf_playingIndexPath);
            }
        }
    }
}




- (void)_scrollViewScrollingDirectionHorizontal {
    CGFloat offsetX = self.contentOffset.x;
    self.qyParm_zf_scrollDirection = (offsetX - self.qyParm_zf_lastOffsetX > 0) ? ZFPlayerScrollDirectionLeft : ZFPlayerScrollDirectionRight;
    self.qyParm_zf_lastOffsetX = offsetX;
    if (self.qyParm_zf_stopPlay) return;
    
    UIView *playerView;
    if (self.qyParm_zf_containerType == ZFPlayerContainerTypeCell) {
        if (self.contentOffset.x < 0) return;
        if (!self.qyParm_zf_playingIndexPath) return;
        
        UIView *cell = [self zf_getCellForIndexPath:self.qyParm_zf_playingIndexPath];
        if (!cell) {
            if (self.qyParm_zf_playerDidDisappearInScrollView) self.qyParm_zf_playerDidDisappearInScrollView(self.qyParm_zf_playingIndexPath);
            return;
        }
       playerView = [cell viewWithTag:self.qyParm_zf_containerViewTag];
    } else if (self.qyParm_zf_containerType == ZFPlayerContainerTypeView) {
        if (!self.qyParm_zf_containerView) return;
        playerView = self.qyParm_zf_containerView;
    }
    
    CGRect rect1 = [playerView convertRect:playerView.frame toView:self];
    CGRect rect = [self convertRect:rect1 toView:self.superview];
    CGFloat leftSpacing = CGRectGetMinX(rect) - CGRectGetMinX(self.frame) - CGRectGetMinX(playerView.frame);
    CGFloat rightSpacing = CGRectGetMaxX(self.frame) - CGRectGetMaxX(rect) + CGRectGetMinX(playerView.frame);
    CGFloat contentInsetWidth = CGRectGetMaxX(self.frame) - CGRectGetMinX(self.frame);
    
    CGFloat qyParm_playerDisapperaPercent = 0;
    CGFloat qyParm_playerApperaPercent = 0;
    
    if (self.qyParm_zf_scrollDirection == ZFPlayerScrollDirectionLeft) { 
        if (leftSpacing <= 0 && CGRectGetWidth(rect) != 0) {
            qyParm_playerDisapperaPercent = -leftSpacing/CGRectGetWidth(rect);
            if (qyParm_playerDisapperaPercent > 1.0) qyParm_playerDisapperaPercent = 1.0;
            if (self.qyParm_zf_playerDisappearingInScrollView) self.qyParm_zf_playerDisappearingInScrollView(self.qyParm_zf_playingIndexPath, qyParm_playerDisapperaPercent);
        }
        
        if (leftSpacing <= 0 && leftSpacing > -CGRectGetWidth(rect)/2) {
            if (self.qyParm_zf_playerWillDisappearInScrollView) self.qyParm_zf_playerWillDisappearInScrollView(self.qyParm_zf_playingIndexPath);
        } else if (leftSpacing <= -CGRectGetWidth(rect)) {
            if (self.qyParm_zf_playerDidDisappearInScrollView) self.qyParm_zf_playerDidDisappearInScrollView(self.qyParm_zf_playingIndexPath);
        } else if (leftSpacing > 0 && leftSpacing <= contentInsetWidth) {
            if (CGRectGetWidth(rect) != 0) {
                qyParm_playerApperaPercent = -(leftSpacing-contentInsetWidth)/CGRectGetWidth(rect);
                if (qyParm_playerApperaPercent > 1.0) qyParm_playerApperaPercent = 1.0;
                if (self.qyParm_zf_playerAppearingInScrollView) self.qyParm_zf_playerAppearingInScrollView(self.qyParm_zf_playingIndexPath, qyParm_playerApperaPercent);
            }
            if (leftSpacing <= contentInsetWidth && leftSpacing > contentInsetWidth-CGRectGetWidth(rect)/2) {
                if (self.qyParm_zf_playerWillAppearInScrollView) self.qyParm_zf_playerWillAppearInScrollView(self.qyParm_zf_playingIndexPath);
            } else {
                if (self.qyParm_zf_playerDidAppearInScrollView) self.qyParm_zf_playerDidAppearInScrollView(self.qyParm_zf_playingIndexPath);
            }
        }
        
    } else if (self.qyParm_zf_scrollDirection == ZFPlayerScrollDirectionRight) { 
        if (rightSpacing <= 0 && CGRectGetWidth(rect) != 0) {
            qyParm_playerDisapperaPercent = -rightSpacing/CGRectGetWidth(rect);
            if (qyParm_playerDisapperaPercent > 1.0) qyParm_playerDisapperaPercent = 1.0;
            if (self.qyParm_zf_playerDisappearingInScrollView) self.qyParm_zf_playerDisappearingInScrollView(self.qyParm_zf_playingIndexPath, qyParm_playerDisapperaPercent);
        }
        
        if (rightSpacing <= 0 && rightSpacing > -CGRectGetWidth(rect)/2) {
            if (self.qyParm_zf_playerWillDisappearInScrollView) self.qyParm_zf_playerWillDisappearInScrollView(self.qyParm_zf_playingIndexPath);
        } else if (rightSpacing <= -CGRectGetWidth(rect)) {
            if (self.qyParm_zf_playerDidDisappearInScrollView) self.qyParm_zf_playerDidDisappearInScrollView(self.qyParm_zf_playingIndexPath);
        } else if (rightSpacing > 0 && rightSpacing <= contentInsetWidth) {
            if (CGRectGetWidth(rect) != 0) {
                qyParm_playerApperaPercent = -(rightSpacing-contentInsetWidth)/CGRectGetWidth(rect);
                if (qyParm_playerApperaPercent > 1.0) qyParm_playerApperaPercent = 1.0;
                if (self.qyParm_zf_playerAppearingInScrollView) self.qyParm_zf_playerAppearingInScrollView(self.qyParm_zf_playingIndexPath, qyParm_playerApperaPercent);
            }
            if (rightSpacing <= contentInsetWidth && rightSpacing > contentInsetWidth-CGRectGetWidth(rect)/2) {
                if (self.qyParm_zf_playerWillAppearInScrollView) self.qyParm_zf_playerWillAppearInScrollView(self.qyParm_zf_playingIndexPath);
            } else {
                if (self.qyParm_zf_playerDidAppearInScrollView) self.qyParm_zf_playerDidAppearInScrollView(self.qyParm_zf_playingIndexPath);
            }
        }
    }
}




- (void)_findCorrectCellWhenScrollViewDirectionVertical:(void (^ __nullable)(NSIndexPath *indexPath))handler {
    if (!self.qyParm_zf_shouldAutoPlay) return;
    if (self.qyParm_zf_containerType == ZFPlayerContainerTypeView) return;

    NSArray *visiableCells = nil;
    NSIndexPath *indexPath = nil;
    if ([self isTableView]) {
        UITableView *tableView = (UITableView *)self;
        visiableCells = [tableView visibleCells];
        indexPath = tableView.indexPathsForVisibleRows.firstObject;
        if (self.contentOffset.y <= 0 && (!self.qyParm_zf_playingIndexPath || [indexPath compare:self.qyParm_zf_playingIndexPath] == NSOrderedSame)) {
            UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
            UIView *playerView = [cell viewWithTag:self.qyParm_zf_containerViewTag];
            if (playerView) {
                if (handler) handler(indexPath);
                self.qyParm_zf_shouldPlayIndexPath = indexPath;
                return;
            }
        }
        
        indexPath = tableView.indexPathsForVisibleRows.lastObject;
        if (self.contentOffset.y + self.frame.size.height >= self.contentSize.height && (!self.qyParm_zf_playingIndexPath || [indexPath compare:self.qyParm_zf_playingIndexPath] == NSOrderedSame)) {
            UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
            UIView *playerView = [cell viewWithTag:self.qyParm_zf_containerViewTag];
            if (playerView) {
                if (handler) handler(indexPath);
                self.qyParm_zf_shouldPlayIndexPath = indexPath;
                return;
            }
        }
    } else if ([self isCollectionView]) {
        UICollectionView *collectionView = (UICollectionView *)self;
        visiableCells = [collectionView visibleCells];
        NSArray *sortedIndexPaths = [collectionView.indexPathsForVisibleItems sortedArrayUsingComparator:^NSComparisonResult(id obj1, id obj2) {
            return [obj1 compare:obj2];
        }];
        
        visiableCells = [visiableCells sortedArrayUsingComparator:^NSComparisonResult(id obj1, id obj2) {
            NSIndexPath *path1 = (NSIndexPath *)[collectionView indexPathForCell:obj1];
            NSIndexPath *path2 = (NSIndexPath *)[collectionView indexPathForCell:obj2];
            return [path1 compare:path2];
        }];
        
        indexPath = sortedIndexPaths.firstObject;
        if (self.contentOffset.y <= 0 && (!self.qyParm_zf_playingIndexPath || [indexPath compare:self.qyParm_zf_playingIndexPath] == NSOrderedSame)) {
            UICollectionViewCell *cell = [collectionView cellForItemAtIndexPath:indexPath];
            UIView *playerView = [cell viewWithTag:self.qyParm_zf_containerViewTag];
            if (playerView) {
                if (handler) handler(indexPath);
                self.qyParm_zf_shouldPlayIndexPath = indexPath;
                return;
            }
        }
        
        indexPath = sortedIndexPaths.lastObject;
        if (self.contentOffset.y + self.frame.size.height >= self.contentSize.height && (!self.qyParm_zf_playingIndexPath || [indexPath compare:self.qyParm_zf_playingIndexPath] == NSOrderedSame)) {
            UICollectionViewCell *cell = [collectionView cellForItemAtIndexPath:indexPath];
            UIView *playerView = [cell viewWithTag:self.qyParm_zf_containerViewTag];
            if (playerView) {
                if (handler) handler(indexPath);
                self.qyParm_zf_shouldPlayIndexPath = indexPath;
                return;
            }
        }
    }
    
    NSArray *cells = nil;
    if (self.qyParm_zf_scrollDirection == ZFPlayerScrollDirectionUp) {
        cells = visiableCells;
    } else {
        cells = [visiableCells reverseObjectEnumerator].allObjects;
    }
    
    CGFloat scrollViewMidY = CGRectGetHeight(self.frame)/2;
    __block NSIndexPath *finalIndexPath = nil;
    __block CGFloat finalSpace = 0;
    @weakify(self)
    [cells enumerateObjectsUsingBlock:^(UIView *cell, NSUInteger idx, BOOL * _Nonnull stop) {
        @strongify(self)
        UIView *playerView = [cell viewWithTag:self.qyParm_zf_containerViewTag];
        if (!playerView) return;
        CGRect rect1 = [playerView convertRect:playerView.frame toView:self];
        CGRect rect = [self convertRect:rect1 toView:self.superview];
        CGFloat topSpacing = CGRectGetMinY(rect) - CGRectGetMinY(self.frame) - CGRectGetMinY(playerView.frame);
        CGFloat bottomSpacing = CGRectGetMaxY(self.frame) - CGRectGetMaxY(rect) + CGRectGetMinY(playerView.frame);
        CGFloat centerSpacing = ABS(scrollViewMidY - CGRectGetMidY(rect));
        NSIndexPath *indexPath = [self zf_getIndexPathForCell:cell];
        
        if ((topSpacing >= -(1 - self.qyParm_zf_playerApperaPercent) * CGRectGetHeight(rect)) && (bottomSpacing >= -(1 - self.qyParm_zf_playerApperaPercent) * CGRectGetHeight(rect))) {
            if (self.qyParm_zf_playingIndexPath) {
                indexPath = self.qyParm_zf_playingIndexPath;
                finalIndexPath = indexPath;
                *stop = YES;
                return;
            }
            if (!finalIndexPath || centerSpacing < finalSpace) {
                finalIndexPath = indexPath;
                finalSpace = centerSpacing;
            }
        }
    }];
    if (finalIndexPath) {
        if (handler) handler(finalIndexPath);
        self.qyParm_zf_shouldPlayIndexPath = finalIndexPath;
    }
}




- (void)_findCorrectCellWhenScrollViewDirectionHorizontal:(void (^ __nullable)(NSIndexPath *indexPath))handler {
    if (!self.qyParm_zf_shouldAutoPlay) return;
    if (self.qyParm_zf_containerType == ZFPlayerContainerTypeView) return;
    
    NSArray *visiableCells = nil;
    NSIndexPath *indexPath = nil;
    if ([self isTableView]) {
        UITableView *tableView = (UITableView *)self;
        visiableCells = [tableView visibleCells];
        indexPath = tableView.indexPathsForVisibleRows.firstObject;
        if (self.contentOffset.x <= 0 && (!self.qyParm_zf_playingIndexPath || [indexPath compare:self.qyParm_zf_playingIndexPath] == NSOrderedSame)) {
            UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
            UIView *playerView = [cell viewWithTag:self.qyParm_zf_containerViewTag];
            if (playerView) {
                if (handler) handler(indexPath);
                self.qyParm_zf_shouldPlayIndexPath = indexPath;
                return;
            }
        }
        
        indexPath = tableView.indexPathsForVisibleRows.lastObject;
        if (self.contentOffset.x + self.frame.size.width >= self.contentSize.width && (!self.qyParm_zf_playingIndexPath || [indexPath compare:self.qyParm_zf_playingIndexPath] == NSOrderedSame)) {
            UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
            UIView *playerView = [cell viewWithTag:self.qyParm_zf_containerViewTag];
            if (playerView) {
                if (handler) handler(indexPath);
                self.qyParm_zf_shouldPlayIndexPath = indexPath;
                return;
            }
        }
    } else if ([self isCollectionView]) {
        UICollectionView *collectionView = (UICollectionView *)self;
        visiableCells = [collectionView visibleCells];
        NSArray *sortedIndexPaths = [collectionView.indexPathsForVisibleItems sortedArrayUsingComparator:^NSComparisonResult(id obj1, id obj2) {
            return [obj1 compare:obj2];
        }];
        
        visiableCells = [visiableCells sortedArrayUsingComparator:^NSComparisonResult(id obj1, id obj2) {
            NSIndexPath *path1 = (NSIndexPath *)[collectionView indexPathForCell:obj1];
            NSIndexPath *path2 = (NSIndexPath *)[collectionView indexPathForCell:obj2];
            return [path1 compare:path2];
        }];
        
        indexPath = sortedIndexPaths.firstObject;
        if (self.contentOffset.x <= 0 && (!self.qyParm_zf_playingIndexPath || [indexPath compare:self.qyParm_zf_playingIndexPath] == NSOrderedSame)) {
            UICollectionViewCell *cell = [collectionView cellForItemAtIndexPath:indexPath];
            UIView *playerView = [cell viewWithTag:self.qyParm_zf_containerViewTag];
            if (playerView) {
                if (handler) handler(indexPath);
                self.qyParm_zf_shouldPlayIndexPath = indexPath;
                return;
            }
        }
        
        indexPath = sortedIndexPaths.lastObject;
        if (self.contentOffset.x + self.frame.size.width >= self.contentSize.width && (!self.qyParm_zf_playingIndexPath || [indexPath compare:self.qyParm_zf_playingIndexPath] == NSOrderedSame)) {
            UICollectionViewCell *cell = [collectionView cellForItemAtIndexPath:indexPath];
            UIView *playerView = [cell viewWithTag:self.qyParm_zf_containerViewTag];
            if (playerView) {
                if (handler) handler(indexPath);
                self.qyParm_zf_shouldPlayIndexPath = indexPath;
                return;
            }
        }
    }
    
    NSArray *cells = nil;
    if (self.qyParm_zf_scrollDirection == ZFPlayerScrollDirectionUp) {
        cells = visiableCells;
    } else {
        cells = [visiableCells reverseObjectEnumerator].allObjects;
    }
    
    CGFloat scrollViewMidX = CGRectGetWidth(self.frame)/2;
    __block NSIndexPath *finalIndexPath = nil;
    __block CGFloat finalSpace = 0;
    @weakify(self)
    [cells enumerateObjectsUsingBlock:^(UIView *cell, NSUInteger idx, BOOL * _Nonnull stop) {
        @strongify(self)
        UIView *playerView = [cell viewWithTag:self.qyParm_zf_containerViewTag];
        if (!playerView) return;
        CGRect rect1 = [playerView convertRect:playerView.frame toView:self];
        CGRect rect = [self convertRect:rect1 toView:self.superview];
        CGFloat leftSpacing = CGRectGetMinX(rect) - CGRectGetMinX(self.frame) - CGRectGetMinX(playerView.frame);
        CGFloat rightSpacing = CGRectGetMaxX(self.frame) - CGRectGetMaxX(rect) + CGRectGetMinX(playerView.frame);
        CGFloat centerSpacing = ABS(scrollViewMidX - CGRectGetMidX(rect));
        NSIndexPath *indexPath = [self zf_getIndexPathForCell:cell];
        
        if ((leftSpacing >= -(1 - self.qyParm_zf_playerApperaPercent) * CGRectGetWidth(rect)) && (rightSpacing >= -(1 - self.qyParm_zf_playerApperaPercent) * CGRectGetWidth(rect))) {
            if (self.qyParm_zf_playingIndexPath) {
                indexPath = self.qyParm_zf_playingIndexPath;
                finalIndexPath = indexPath;
                *stop = YES;
                return;
            }
            if (!finalIndexPath || centerSpacing < finalSpace) {
                finalIndexPath = indexPath;
                finalSpace = centerSpacing;
            }
        }
    }];
    if (finalIndexPath) {
        if (handler) handler(finalIndexPath);
        self.qyParm_zf_shouldPlayIndexPath = finalIndexPath;
    }
}

- (BOOL)isTableView {
    return [self isKindOfClass:[UITableView class]];
}

- (BOOL)isCollectionView {
    return [self isKindOfClass:[UICollectionView class]];
}


- (void)zf_filterShouldPlayCellWhileScrolling:(void (^ __nullable)(NSIndexPath *indexPath))handler {
    if (self.qyParm_zf_scrollViewDirection == ZFPlayerScrollViewDirectionVertical) {
        [self _findCorrectCellWhenScrollViewDirectionVertical:handler];
    } else {
        [self _findCorrectCellWhenScrollViewDirectionHorizontal:handler];
    }
}

- (void)zf_filterShouldPlayCellWhileScrolled:(void (^ __nullable)(NSIndexPath *indexPath))handler {
    if (!self.qyParm_zf_shouldAutoPlay) return;
    @weakify(self)
    [self zf_filterShouldPlayCellWhileScrolling:^(NSIndexPath *indexPath) {
        @strongify(self)
        if (self.qyParm_zf_viewControllerDisappear) return;
        if ([QYCLA_ZFReachabilityManager sharedManager].isReachableViaWWAN && !self.qyParm_zf_WWANAutoPlay) {
            self.qyParm_zf_shouldPlayIndexPath = indexPath;
            return;
        }
        if (handler) handler(indexPath);
        self.qyParm_zf_playingIndexPath = indexPath;
    }];
}

- (UIView *)zf_getCellForIndexPath:(NSIndexPath *)indexPath {
    if ([self isTableView]) {
        UITableView *tableView = (UITableView *)self;
        UITableViewCell *cell = [tableView cellForRowAtIndexPath:indexPath];
        return cell;
    } else if ([self isCollectionView]) {
        UICollectionView *collectionView = (UICollectionView *)self;
        UICollectionViewCell *cell = [collectionView cellForItemAtIndexPath:indexPath];
        return cell;
    }
    return nil;
}

- (NSIndexPath *)zf_getIndexPathForCell:(UIView *)cell {
    if ([self isTableView]) {
        UITableView *tableView = (UITableView *)self;
        NSIndexPath *indexPath = [tableView indexPathForCell:(UITableViewCell *)cell];
        return indexPath;
    } else if ([self isCollectionView]) {
        UICollectionView *collectionView = (UICollectionView *)self;
        NSIndexPath *indexPath = [collectionView indexPathForCell:(UICollectionViewCell *)cell];
        return indexPath;
    }
    return nil;
}

- (void)zf_scrollToRowAtIndexPath:(NSIndexPath *)indexPath completionHandler:(void (^ __nullable)(void))completionHandler {
    [self zf_scrollToRowAtIndexPath:indexPath animated:YES completionHandler:completionHandler];
}

- (void)zf_scrollToRowAtIndexPath:(NSIndexPath *)indexPath animated:(BOOL)animated completionHandler:(void (^ __nullable)(void))completionHandler {
    [self zf_scrollToRowAtIndexPath:indexPath animateWithDuration:animated ? 0.4 : 0.0 completionHandler:completionHandler];
}

- (void)zf_scrollToRowAtIndexPath:(NSIndexPath *)indexPath animateWithDuration:(NSTimeInterval)duration completionHandler:(void (^ __nullable)(void))completionHandler {
    BOOL animated = duration > 0.0;
    if ([self isTableView]) {
        UITableView *tableView = (UITableView *)self;
        [tableView scrollToRowAtIndexPath:indexPath atScrollPosition:UITableViewScrollPositionTop animated:animated];
    } else if ([self isCollectionView]) {
        UICollectionView *collectionView = (UICollectionView *)self;
        [collectionView scrollToItemAtIndexPath:indexPath atScrollPosition:UICollectionViewScrollPositionTop animated:animated];
    }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(duration * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (completionHandler) completionHandler();
    });
}

- (void)zf_scrollViewDidEndDecelerating {
    BOOL scrollToScrollStop = !self.tracking && !self.dragging && !self.decelerating;
    if (scrollToScrollStop) {
        [self _scrollViewDidStopScroll];
    }
}

- (void)zf_scrollViewDidEndDraggingWillDecelerate:(BOOL)decelerate {
    if (!decelerate) {
        BOOL dragToDragStop = self.tracking && !self.dragging && !self.decelerating;
        if (dragToDragStop) {
            [self _scrollViewDidStopScroll];
        }
    }
}

- (void)zf_scrollViewDidScrollToTop {
    [self _scrollViewDidStopScroll];
}

- (void)zf_scrollViewDidScroll {
    if (self.qyParm_zf_scrollViewDirection == ZFPlayerScrollViewDirectionVertical) {
        [self _scrollViewScrollingDirectionVertical];
    } else {
        [self _scrollViewScrollingDirectionHorizontal];
    }
}

- (void)zf_scrollViewWillBeginDragging {
    [self _scrollViewBeginDragging];
}


- (NSIndexPath *)qyParm_zf_playingIndexPath {
    return objc_getAssociatedObject(self, _cmd);
}

- (NSIndexPath *)qyParm_zf_shouldPlayIndexPath {
    return objc_getAssociatedObject(self, _cmd);
}

- (NSInteger)qyParm_zf_containerViewTag {
    return [objc_getAssociatedObject(self, _cmd) integerValue];
}

- (ZFPlayerScrollDirection)qyParm_zf_scrollDirection {
    return [objc_getAssociatedObject(self, _cmd) integerValue];
}

- (BOOL)qyParm_zf_stopWhileNotVisible {
    return [objc_getAssociatedObject(self, _cmd) boolValue];
}

- (BOOL)zf_isWWANAutoPlay {
    return [objc_getAssociatedObject(self, _cmd) boolValue];
}

- (BOOL)qyParm_zf_shouldAutoPlay {
    NSNumber *number = objc_getAssociatedObject(self, _cmd);
    if (number) return number.boolValue;
    self.qyParm_zf_shouldAutoPlay = YES;
    return YES;
}

- (ZFPlayerScrollViewDirection)qyParm_zf_scrollViewDirection {
    return [objc_getAssociatedObject(self, _cmd) integerValue];
}

- (BOOL)qyParm_zf_stopPlay {
    return [objc_getAssociatedObject(self, _cmd) boolValue];
}

- (ZFPlayerContainerType)qyParm_zf_containerType {
    return [objc_getAssociatedObject(self, _cmd) integerValue];
}

- (UIView *)qyParm_zf_containerView {
    return objc_getAssociatedObject(self, _cmd);
}

- (CGFloat)qyParm_zf_lastOffsetY {
    return [objc_getAssociatedObject(self, _cmd) floatValue];
}

- (CGFloat)qyParm_zf_lastOffsetX {
    return [objc_getAssociatedObject(self, _cmd) floatValue];
}

- (void (^)(NSIndexPath * _Nonnull))qyParm_zf_scrollViewDidStopScrollCallback {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(NSIndexPath * _Nonnull))qyParm_zf_shouldPlayIndexPathCallback {
    return objc_getAssociatedObject(self, _cmd);
}


- (void)setQyParm_zf_playingIndexPath:(NSIndexPath *)qyParm_zf_playingIndexPath {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playingIndexPath), qyParm_zf_playingIndexPath, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (qyParm_zf_playingIndexPath) self.qyParm_zf_shouldPlayIndexPath = qyParm_zf_playingIndexPath;
}

- (void)setQyParm_zf_shouldPlayIndexPath:(NSIndexPath *)qyParm_zf_shouldPlayIndexPath {
    if (self.qyParm_zf_shouldPlayIndexPathCallback) self.qyParm_zf_shouldPlayIndexPathCallback(qyParm_zf_shouldPlayIndexPath);
    objc_setAssociatedObject(self, @selector(qyParm_zf_shouldPlayIndexPath), qyParm_zf_shouldPlayIndexPath, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_containerViewTag:(NSInteger)qyParm_zf_containerViewTag {
    objc_setAssociatedObject(self, @selector(qyParm_zf_containerViewTag), @(qyParm_zf_containerViewTag), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_scrollDirection:(ZFPlayerScrollDirection)qyParm_zf_scrollDirection {
    objc_setAssociatedObject(self, @selector(qyParm_zf_scrollDirection), @(qyParm_zf_scrollDirection), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_stopWhileNotVisible:(BOOL)qyParm_zf_stopWhileNotVisible {
    objc_setAssociatedObject(self, @selector(qyParm_zf_stopWhileNotVisible), @(qyParm_zf_stopWhileNotVisible), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_WWANAutoPlay:(BOOL)qyParm_zf_WWANAutoPlay {
    objc_setAssociatedObject(self, @selector(zf_isWWANAutoPlay), @(qyParm_zf_WWANAutoPlay), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_scrollViewDirection:(ZFPlayerScrollViewDirection)qyParm_zf_scrollViewDirection {
    objc_setAssociatedObject(self, @selector(qyParm_zf_scrollViewDirection), @(qyParm_zf_scrollViewDirection), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_stopPlay:(BOOL)qyParm_zf_stopPlay {
    objc_setAssociatedObject(self, @selector(qyParm_zf_stopPlay), @(qyParm_zf_stopPlay), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_containerType:(ZFPlayerContainerType)qyParm_zf_containerType {
    objc_setAssociatedObject(self, @selector(qyParm_zf_containerType), @(qyParm_zf_containerType), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_containerView:(UIView *)qyParm_zf_containerView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_containerView), qyParm_zf_containerView, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_shouldAutoPlay:(BOOL)qyParm_zf_shouldAutoPlay {
    objc_setAssociatedObject(self, @selector(qyParm_zf_shouldAutoPlay), @(qyParm_zf_shouldAutoPlay), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_lastOffsetY:(CGFloat)qyParm_zf_lastOffsetY {
    objc_setAssociatedObject(self, @selector(qyParm_zf_lastOffsetY), @(qyParm_zf_lastOffsetY), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_lastOffsetX:(CGFloat)qyParm_zf_lastOffsetX {
    objc_setAssociatedObject(self, @selector(qyParm_zf_lastOffsetX), @(qyParm_zf_lastOffsetX), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setQyParm_zf_scrollViewDidStopScrollCallback:(void (^)(NSIndexPath * _Nonnull))qyParm_zf_scrollViewDidStopScrollCallback {
    objc_setAssociatedObject(self, @selector(qyParm_zf_scrollViewDidStopScrollCallback), qyParm_zf_scrollViewDidStopScrollCallback, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_shouldPlayIndexPathCallback:(void (^)(NSIndexPath * _Nonnull))qyParm_zf_shouldPlayIndexPathCallback {
    objc_setAssociatedObject(self, @selector(qyParm_zf_shouldPlayIndexPathCallback), qyParm_zf_shouldPlayIndexPathCallback, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

@end

@implementation UIScrollView (ZFPlayerCannotCalled)


- (void (^)(NSIndexPath * _Nonnull, CGFloat))qyParm_zf_playerDisappearingInScrollView {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(NSIndexPath * _Nonnull, CGFloat))qyParm_zf_playerAppearingInScrollView {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerDidAppearInScrollView {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerWillDisappearInScrollView {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerWillAppearInScrollView {
    return objc_getAssociatedObject(self, _cmd);
}

- (void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerDidDisappearInScrollView {
    return objc_getAssociatedObject(self, _cmd);
}

- (CGFloat)qyParm_zf_playerApperaPercent {
    return [objc_getAssociatedObject(self, _cmd) floatValue];
}

- (CGFloat)qyParm_zf_playerDisapperaPercent {
    return [objc_getAssociatedObject(self, _cmd) floatValue];
}

- (BOOL)qyParm_zf_viewControllerDisappear {
    return [objc_getAssociatedObject(self, _cmd) boolValue];
}


- (void)setQyParm_zf_playerDisappearingInScrollView:(void (^)(NSIndexPath * _Nonnull, CGFloat))qyParm_zf_playerDisappearingInScrollView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerDisappearingInScrollView), qyParm_zf_playerDisappearingInScrollView, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_playerAppearingInScrollView:(void (^)(NSIndexPath * _Nonnull, CGFloat))qyParm_zf_playerAppearingInScrollView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerAppearingInScrollView), qyParm_zf_playerAppearingInScrollView, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_playerDidAppearInScrollView:(void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerDidAppearInScrollView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerDidAppearInScrollView), qyParm_zf_playerDidAppearInScrollView, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_playerWillDisappearInScrollView:(void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerWillDisappearInScrollView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerWillDisappearInScrollView), qyParm_zf_playerWillDisappearInScrollView, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_playerWillAppearInScrollView:(void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerWillAppearInScrollView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerWillAppearInScrollView), qyParm_zf_playerWillAppearInScrollView, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_playerDidDisappearInScrollView:(void (^)(NSIndexPath * _Nonnull))qyParm_zf_playerDidDisappearInScrollView {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerDidDisappearInScrollView), qyParm_zf_playerDidDisappearInScrollView, OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_playerApperaPercent:(CGFloat)qyParm_zf_playerApperaPercent {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerApperaPercent), @(qyParm_zf_playerApperaPercent), OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_playerDisapperaPercent:(CGFloat)qyParm_zf_playerDisapperaPercent {
    objc_setAssociatedObject(self, @selector(qyParm_zf_playerDisapperaPercent), @(qyParm_zf_playerDisapperaPercent), OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)setQyParm_zf_viewControllerDisappear:(BOOL)qyParm_zf_viewControllerDisappear {
    objc_setAssociatedObject(self, @selector(qyParm_zf_viewControllerDisappear), @(qyParm_zf_viewControllerDisappear), OBJC_ASSOCIATION_COPY_NONATOMIC);
}

@end

