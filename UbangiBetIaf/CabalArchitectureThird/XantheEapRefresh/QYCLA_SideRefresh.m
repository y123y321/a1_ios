
#import "QYCLA_SideRefresh.h"
#import "UICollectionView+QYCLA_SideExtension.h"
#import "UICollectionView+QYCLA_SideRefresh.h"
#import <POP.h>


@implementation QYCLA_SideRefresh

- (void)willMoveToSuperview:(UIView *)newSuperview {
    [super willMoveToSuperview:newSuperview];
    [self removeObserver];
    if ([newSuperview isKindOfClass:[UICollectionView class]]) {
        self.collectionView = (UICollectionView *)newSuperview;
        self.collectionView.alwaysBounceHorizontal = YES;
        self.qyParm_originalContentInset = self.collectionView.qyParm_side_inset;
        self.collectionViewPageEnabel = self.collectionView.pagingEnabled;
        [self addObserver];
    }
}

- (void)startLoadingAction {
    if(self.qyParm_loadActionBlock && self.superview) {
        self.qyParm_loadActionBlock();
    }
}

- (void)beginLoading {
    self.qyParm_refreshStatus = SideRefreshStatusLoading;
}

- (void)endLoading {
    self.qyParm_refreshStatus = SideRefreshStatusNormal;
    [self.collectionView hideEmptyFooter];
}

- (void)removeObserver {
    [self.superview removeObserver:self forKeyPath:kHMD("contentOffset")];

    [self.superview removeObserver:self forKeyPath:kHMD("contentSize")];

}

- (void)addObserver {
    NSKeyValueObservingOptions options = NSKeyValueObservingOptionNew | NSKeyValueObservingOptionOld;
    [self.collectionView addObserver:self forKeyPath:kHMD("contentOffset") options:options context:nil];

    [self.collectionView addObserver:self forKeyPath:kHMD("contentSize") options:options context:nil];

}

- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary<NSKeyValueChangeKey,id> *)change context:(void *)context {
    if(![self.superview isEqual:self.collectionView]) {
        return;
    }
    if([keyPath isEqualToString:kHMD("contentOffset")]) {

        [self handleContentOffsetChanged];
    }
    else if([keyPath isEqualToString:kHMD("contentSize")]) {

        [self handleContentSizeChanged];
    }
}

- (void)handleContentOffsetChanged {
    if(self.collectionView.dragging) {
        if([self pullToReadyRefresh]) {
            if(self.qyParm_refreshStatus == SideRefreshStatusNormal) {
                self.qyParm_refreshStatus = SideRefreshStatusPulling;
            }
        } else {
            if(self.qyParm_refreshStatus == SideRefreshStatusPulling) {
                self.qyParm_refreshStatus = SideRefreshStatusNormal;
            } else if(self.qyParm_refreshStatus == SideRefreshStatusLoading) {
                self.qyParm_refreshStatus = SideRefreshStatusNormal;
            }
        }
    } else {
        if(self.qyParm_refreshStatus == SideRefreshStatusPulling) {
            self.qyParm_refreshStatus = SideRefreshStatusLoading;
        }
        else if(self.qyParm_refreshStatus == SideRefreshStatusLoading) {
            [self keepRefreshingOffset];
        }
    }
    [self updateRefreshFrame];
}

- (void)handleContentSizeChanged {
    [self resetRefreshFrame];
}

- (void)updateRefreshFrame {
    if(!self.hidden) {
        return;
    }
    [self resetRefreshFrame];
    [self updateRefreshContentFrame];
}

- (void)updateRefreshContentFrame {
    CGFloat indicatorWidth = 14.0;
    self.backgroundColor = self.collectionView.backgroundColor;
    
    CGFloat imgFitY = (self.frame.size.height / 2) - (indicatorWidth / 2);
    if(self.qyParm_hideMessage) {
        self.messageLabel.hidden = YES;
    } else {
        self.messageLabel.frame = CGRectMake(35, 0, 15, self.collectionView.frame.size.height);
        NSString *maxLengthMessage = self.qyParm_normalMessage;
        if(self.qyParm_pullingMessage.length > maxLengthMessage.length) {
            maxLengthMessage = self.qyParm_pullingMessage;
        }
        if(self.qyParm_loadingMessage.length > maxLengthMessage.length) {
            maxLengthMessage = self.qyParm_loadingMessage;
        }
        imgFitY = (self.collectionView.frame.size.height-indicatorWidth)/2;
    }
    
    if(self.qyParm_hideIndicator) {
        self.qyParm_loadingImageView.hidden = YES;
        [self.qyParm_defaultIndicator removeFromSuperview];
    } else {
        self.qyParm_loadingImageView.hidden = NO;
        if([self.qyParm_loadingImages count] > 0) {
            [self.qyParm_defaultIndicator removeFromSuperview];
            self.qyParm_loadingImageView.frame = CGRectMake(12, imgFitY, indicatorWidth, indicatorWidth);
            self.qyParm_loadingImageView.animationImages = self.qyParm_loadingImages;
            self.qyParm_loadingImageView.animationDuration = 0.5;
            self.qyParm_loadingImageView.animationRepeatCount = NSIntegerMax;
            self.qyParm_loadingImageView.image = self.qyParm_loadingImages.firstObject;
        } else {
            self.qyParm_loadingImageView.hidden = YES;
            self.qyParm_defaultIndicator.frame = CGRectMake(12, imgFitY, indicatorWidth, indicatorWidth);
            self.qyParm_defaultIndicator.hidesWhenStopped = NO;
        }
    }
}


+ (instancetype)refreshWithLoadAction:(loadAction)qyParm_loadActionBlock {
    [self doesNotRecognizeSelector:_cmd];
    return nil;
}

- (void)updateContentOffsetToNormal {
    [self doesNotRecognizeSelector:_cmd];
}


- (void)updateContentOffsetToLoading {
    [self doesNotRecognizeSelector:_cmd];
}

- (BOOL)pullToReadyRefresh {
    [self doesNotRecognizeSelector:_cmd];
    return NO;
}

- (void)resetRefreshFrame {
    [self doesNotRecognizeSelector:_cmd];
}

- (void)keepRefreshingOffset {
    [self doesNotRecognizeSelector:_cmd];
}

- (void)setQyParm_refreshStatus:(SideRefreshStatus)qyParm_refreshStatus {
    _qyParm_refreshStatus = qyParm_refreshStatus;
    switch (qyParm_refreshStatus) {
        case SideRefreshStatusNormal:{
            self.messageLabel.text = self.qyParm_normalMessage;
            if(self.qyParm_oldRefreshStatus == SideRefreshStatusLoading) {
                [self updateContentOffsetToNormal];
                [self.qyParm_loadingImageView stopAnimating];
                [self.qyParm_defaultIndicator stopAnimating];
            }else if(self.qyParm_oldRefreshStatus == SideRefreshStatusPulling){
                [self.qyParm_loadingImageView.layer pop_removeAllAnimations];
                POPSpringAnimation *rotag = [POPSpringAnimation animationWithPropertyNamed:kPOPLayerRotation];
                rotag.toValue = @(0);
                [self.qyParm_loadingImageView.layer pop_addAnimation:rotag forKey:kHMD("rot")];

            }
        }
            break;
        case SideRefreshStatusPulling:{
            self.messageLabel.text = self.qyParm_pullingMessage;
            
            [self.qyParm_loadingImageView.layer pop_removeAllAnimations];
            POPSpringAnimation *rotag = [POPSpringAnimation animationWithPropertyNamed:kPOPLayerRotation];
            rotag.toValue = @(M_PI);
            [self.qyParm_loadingImageView.layer pop_addAnimation:rotag forKey:kHMD("rot")];

        }
            break;
        case SideRefreshStatusLoading:
            self.messageLabel.text = self.qyParm_loadingMessage;
            [self updateContentOffsetToLoading];
            [self startLoadingAction];
            break;
    }
    self.qyParm_oldRefreshStatus = qyParm_refreshStatus;
}

- (UIImageView *)qyParm_loadingImageView {
    if(!_qyParm_loadingImageView) {
        _qyParm_loadingImageView = [[UIImageView alloc] init];
        [self addSubview:_qyParm_loadingImageView];
    }
    return _qyParm_loadingImageView;
}

- (UILabel *)messageLabel {
    if(!_messageLabel) {
        _messageLabel = [[UILabel alloc] init];
        _messageLabel.numberOfLines = 0;
        _messageLabel.font = [UIFont systemFontOfSize:12];
        _messageLabel.textColor =  [UIColor colorWithRed:102/255.0 green:102/255.0 blue:102/255.0 alpha:1/1.0];
        _messageLabel.textAlignment = NSTextAlignmentCenter;
        _messageLabel.text = self.qyParm_normalMessage;
        [self addSubview:_messageLabel];
    }
    return _messageLabel;
}

- (UIActivityIndicatorView *)qyParm_defaultIndicator {
    if(!_qyParm_defaultIndicator) {
        _qyParm_defaultIndicator = [[UIActivityIndicatorView alloc] initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleGray];
        [self addSubview:_qyParm_defaultIndicator];
    }
    return _qyParm_defaultIndicator;
}

@end
