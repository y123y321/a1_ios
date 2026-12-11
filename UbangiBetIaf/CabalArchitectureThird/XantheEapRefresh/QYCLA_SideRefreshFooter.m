
#import "QYCLA_SideRefreshFooter.h"
#import "UICollectionView+QYCLA_SideRefresh.h"
#import "UICollectionView+QYCLA_SideExtension.h"

@implementation QYCLA_SideRefreshFooter

+ (instancetype)refreshWithLoadAction:(loadAction)qyParm_loadActionBlock {
    QYCLA_SideRefreshFooter *freshFooter = [[QYCLA_SideRefreshFooter alloc] init];
    freshFooter.qyParm_loadActionBlock = qyParm_loadActionBlock;
    return freshFooter;
}

- (instancetype)init {
    self = [super init];
    if(self) {
        self.qyParm_loadingImages = @[kIMAGEMake(@"icon-查看更多")];
        self.qyParm_normalMessage = @"更多";
        self.qyParm_pullingMessage = @"松手查看";
        self.qyParm_loadingMessage = @"";

        self.hidden = YES;
    }
    return self;
}

- (void)updateContentOffsetToNormal {
    __weak typeof(self) weakSelf = self;
    dispatch_async(dispatch_get_main_queue(), ^{
        __strong __typeof(self) strongSelf = weakSelf;
        if(!strongSelf)return;
        [strongSelf.collectionView setQyParm_side_insetR:strongSelf.qyParm_originalContentInset.right];
    });
    if(self.collectionViewPageEnabel) {
        [UIView animateWithDuration:0.3 animations:^{
            [self.collectionView setQyParm_side_insetR:self.qyParm_originalContentInset.right];
        }];
    }
}

- (void)updateContentOffsetToLoading {
    if(self.collectionView.qyParm_isShowEmptyFooter) {
        [self resetRefreshFrame];
        return;
    }
    CGFloat targetRight = self.qyParm_originalContentInset.right + SideRefreshWidth;
    CGFloat showWidth = self.collectionView.frame.size.width - self.qyParm_originalContentInset.right;
    CGFloat spaceWidth = showWidth - self.collectionView.contentSize.width;
    [UIView animateWithDuration:0.3 animations:^{
        if(spaceWidth > 0) {
            [self.collectionView setQyParm_side_insetR:(targetRight + spaceWidth)];
        } else {
            [self.collectionView setQyParm_side_insetR:targetRight];
        }
    }];
}

- (BOOL)pullToReadyRefresh {
    CGFloat offsetX = self.collectionView.contentOffset.x;
    CGFloat mostRightOffset = self.collectionView.contentSize.width - self.collectionView.frame.size.width;
    if(mostRightOffset < 0) {
        mostRightOffset = 0;
    }
    CGFloat targetX = SideRefreshWidth + mostRightOffset;
    return offsetX > targetX;
}

- (void)resetRefreshFrame {
    CGFloat frameX = self.collectionView.contentSize.width + self.qyParm_originalContentInset.right;
    self.frame = CGRectMake(frameX, 0, SideRefreshWidth, self.collectionView.frame.size.height);
    if(!(self.collectionView.contentSize.width > self.collectionView.frame.size.width)) {
        self.frame = CGRectMake(self.collectionView.frame.size.width, 0, SideRefreshWidth, self.collectionView.frame.size.height);
    }
    self.hidden = NO;
}

- (void)keepRefreshingOffset {
    if(!self.collectionView.pagingEnabled) {
        return;
    }
    CGFloat targetX = SideRefreshWidth + self.qyParm_originalContentInset.right + self.collectionView.contentSize.width - self.collectionView.frame.size.width;
    [self.collectionView setContentOffset:CGPointMake(targetX, self.collectionView.contentOffset.y) animated:NO];
}

@end
