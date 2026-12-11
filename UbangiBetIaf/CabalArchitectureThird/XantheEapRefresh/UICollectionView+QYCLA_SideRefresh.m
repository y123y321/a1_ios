

#import "UICollectionView+QYCLA_SideRefresh.h"
#import <objc/runtime.h>

@interface UICollectionView ()
@property (nonatomic, strong) QYCLA_SideRefreshEmptyFooter *qyParm_sideRefreshEmptyFooter;
@end

@implementation UICollectionView (QYCLA_SideRefresh)

static const NSString *SideRefreshHeaderKey = @"SideRefreshHeaderKey";
static const NSString *SideRefreshFooterKey = @"SideRefreshFooterKey";
static const NSString *SideRefreshEmptyFooterKey = @"SideRefreshEmptyFooterKey";
static const NSString *SideRefreshIsShowEmptyFooterKey = @"SideRefreshIsShowEmptyFooterKey";

- (void)setQyParm_sideRefreshFooter:(QYCLA_SideRefreshFooter *)qyParm_sideRefreshFooter {
    if(self.qyParm_sideRefreshFooter != qyParm_sideRefreshFooter) {
        [self.qyParm_sideRefreshFooter removeFromSuperview];
        [self willChangeValueForKey:kHMD("sideRefreshFooter")];

        objc_setAssociatedObject(self, &SideRefreshFooterKey, qyParm_sideRefreshFooter, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [self didChangeValueForKey:kHMD("sideRefreshFooter")];

        [self addSubview:qyParm_sideRefreshFooter];
    }
    if(self.qyParm_sideRefreshEmptyFooter) {
        [self.qyParm_sideRefreshEmptyFooter removeFromSuperview];
    }
    self.qyParm_isShowEmptyFooter = NO;
}

- (QYCLA_SideRefreshFooter *)qyParm_sideRefreshFooter {
   return objc_getAssociatedObject(self, &SideRefreshFooterKey);
}

- (void)setQyParm_sideRefreshHeader:(QYCLA_SideRefreshHeader *)qyParm_sideRefreshHeader {
    if(self.qyParm_sideRefreshHeader != qyParm_sideRefreshHeader) {
        [self.qyParm_sideRefreshHeader removeFromSuperview];
        [self willChangeValueForKey:kHMD("sideRefreshHeader")];

        objc_setAssociatedObject(self, &SideRefreshHeaderKey, qyParm_sideRefreshHeader, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [self didChangeValueForKey:kHMD("sideRefreshHeader")];

        [self insertSubview:qyParm_sideRefreshHeader atIndex:0];
    }
}

- (QYCLA_SideRefreshHeader *)qyParm_sideRefreshHeader {
    return objc_getAssociatedObject(self, &SideRefreshHeaderKey);
}

- (void)setQyParm_sideRefreshEmptyFooter:(QYCLA_SideRefreshEmptyFooter *)qyParm_sideRefreshEmptyFooter {
    if(self.qyParm_sideRefreshEmptyFooter != qyParm_sideRefreshEmptyFooter) {
        [self.qyParm_sideRefreshEmptyFooter removeFromSuperview];
        [self willChangeValueForKey:kHMD("sideRefreshEmptyFooter")];

        objc_setAssociatedObject(self, &SideRefreshEmptyFooterKey, qyParm_sideRefreshEmptyFooter, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [self didChangeValueForKey:kHMD("sideRefreshEmptyFooter")];

        [self addSubview:qyParm_sideRefreshEmptyFooter];
    }
}

- (QYCLA_SideRefreshEmptyFooter *)qyParm_sideRefreshEmptyFooter {
    return objc_getAssociatedObject(self, &SideRefreshEmptyFooterKey);
}

- (void)setQyParm_isShowEmptyFooter:(BOOL)qyParm_isShowEmptyFooter {
    if(self.qyParm_isShowEmptyFooter != qyParm_isShowEmptyFooter) {
        objc_setAssociatedObject(self, &SideRefreshIsShowEmptyFooterKey, [NSNumber numberWithBool:qyParm_isShowEmptyFooter], OBJC_ASSOCIATION_ASSIGN);
    }
}

- (BOOL)qyParm_isShowEmptyFooter {
    return [objc_getAssociatedObject(self, &SideRefreshIsShowEmptyFooterKey) boolValue];
}

- (void)showEmptyFooter {
    [self showEmptyFooterWithMessage:nil];
}

- (void)showEmptyFooterWithMessage:(NSString *)message {
    if(!message) {
        message = @"没有更多数据了";
    }
    [self.qyParm_sideRefreshFooter removeFromSuperview];
    CGFloat frameX = self.contentSize.width + self.contentInset.right;
    self.qyParm_sideRefreshEmptyFooter = [[QYCLA_SideRefreshEmptyFooter alloc] initWithFrame:CGRectMake(frameX, 0, SideRefreshEmptyFooterWidth, self.frame.size.height)];
    self.qyParm_sideRefreshEmptyFooter.message = message;
    self.qyParm_isShowEmptyFooter = YES;
}

- (void)hideEmptyFooter {
    [self.qyParm_sideRefreshEmptyFooter removeFromSuperview];
    self.qyParm_isShowEmptyFooter = NO;
    if(self.qyParm_sideRefreshFooter) {
        [self addSubview:self.qyParm_sideRefreshFooter];
    }
}

@end
