
#import "QYCLA_SideRefreshHeader.h"
#import "UICollectionView+QYCLA_SideExtension.h"

@implementation QYCLA_SideRefreshHeader

+ (instancetype)refreshWithLoadAction:(loadAction)qyParm_loadActionBlock {
    QYCLA_SideRefreshHeader *freshHeader = [[QYCLA_SideRefreshHeader alloc] init];
    freshHeader.qyParm_loadActionBlock = qyParm_loadActionBlock;
    return freshHeader;
}

- (instancetype)init {
    self = [super init];
    if(self) {
        self.qyParm_normalMessage = @"右拉刷新...";
        self.qyParm_pullingMessage = @"松开刷新...";
        self.qyParm_loadingMessage = @"刷新中...";
        self.hidden = YES;
    }
    return self;
}

- (void)updateContentOffsetToNormal {
    self.collectionView.pagingEnabled = self.collectionViewPageEnabel;
    [UIView animateWithDuration:0.3 animations:^{
        [self.collectionView setContentInset:self.qyParm_originalContentInset];
    }];
}

- (void)updateContentOffsetToLoading {
    self.collectionView.pagingEnabled = NO;
    CGFloat targetLeft = (SideRefreshWidth + self.qyParm_originalContentInset.left);
    [UIView animateWithDuration:0.3 animations:^{
        [self.collectionView setQyParm_side_insetL:targetLeft];
    }];
}

- (BOOL)pullToReadyRefresh {
    CGFloat offsetX = self.collectionView.contentOffset.x * -1;
    offsetX = offsetX - self.collectionView.contentInset.left;
    return offsetX > SideRefreshWidth;
}

- (void)resetRefreshFrame {
    CGFloat frameX = (SideRefreshWidth + self.qyParm_originalContentInset.left) * - 1;
    self.frame = CGRectMake(frameX, 0, SideRefreshWidth, self.collectionView.frame.size.height);
    self.hidden = NO;
}

- (void)keepRefreshingOffset {
    if(!self.collectionViewPageEnabel) {
        return;
    }
    CGFloat targetX = (SideRefreshWidth + self.qyParm_originalContentInset.left) * - 1;
    [self.collectionView setContentOffset:CGPointMake(targetX, self.collectionView.contentOffset.y) animated:NO];
}

@end
