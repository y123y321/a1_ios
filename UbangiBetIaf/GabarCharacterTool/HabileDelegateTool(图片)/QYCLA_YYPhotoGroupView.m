

#import "QYCLA_YYPhotoGroupView.h"
#import <AssetsLibrary/AssetsLibrary.h>
#import <Photos/Photos.h>

#define kPadding 20
#define kHiColor [UIColor colorWithRGBHex:0x2dd6b8]


@interface YYPhotoGroupItem()<NSCopying>
@property (nonatomic, readonly) UIImage *thumbImage;
@property (nonatomic, readonly) BOOL qyParm_thumbClippedToTop;
- (BOOL)shouldClipToTop:(CGSize)imageSize forView:(UIView *)view;
@end
@implementation YYPhotoGroupItem

- (UIImage *)thumbImage {
    if ([_qyParm_thumbView respondsToSelector:@selector(image)]) {
        return self.qyParm_isNeedWatermark ? [UIImage qyFunc_normalizedImage:((UIImageView *)_qyParm_thumbView).image withText:@"派对陪练"] : ((UIImageView *)_qyParm_thumbView).image;
    }
    return nil;
}

- (BOOL)qyParm_thumbClippedToTop {
    if (_qyParm_thumbView) {
        if (_qyParm_thumbView.layer.contentsRect.size.height < 1) {
            return YES;
        }
    }
    return NO;
}

- (BOOL)shouldClipToTop:(CGSize)imageSize forView:(UIView *)view {
    if (imageSize.width < 1 || imageSize.height < 1) return NO;
    if (view.width < 1 || view.height < 1) return NO;
    return imageSize.height / imageSize.width > view.width / view.height;
}

- (id)copyWithZone:(NSZone *)zone {
    YYPhotoGroupItem *item = [self.class new];
    return item;
}

@end



@interface YYPhotoGroupCell : UIScrollView <UIScrollViewDelegate>
@property (nonatomic, strong) UIView *imageContainerView;
@property (nonatomic, strong) YYAnimatedImageView *imageView;
@property (nonatomic, assign) NSInteger page;

@property (nonatomic, assign) BOOL showProgress;
@property (nonatomic, assign) CGFloat progress;
@property (nonatomic, strong) CAShapeLayer *qyParm_progressLayer;

@property (nonatomic, strong) YYPhotoGroupItem *item;
@property (nonatomic, readonly) BOOL qyParm_itemDidLoad;
@property (nonatomic, copy) void (^imageLoadCompletion)(void);
- (void)resizeSubviewSize;
@end

@implementation YYPhotoGroupCell

- (instancetype)init {
    self = super.init;
    if (!self) return nil;
    self.delegate = self;
    self.bouncesZoom = YES;
    self.maximumZoomScale = 3;
    self.multipleTouchEnabled = YES;
    self.alwaysBounceVertical = NO;
    self.showsVerticalScrollIndicator = YES;
    self.showsHorizontalScrollIndicator = NO;
    self.frame = [UIScreen mainScreen].bounds;
    
    _imageContainerView = [UIView new];
    _imageContainerView.clipsToBounds = YES;
    [self addSubview:_imageContainerView];
    
    _imageView = [YYAnimatedImageView new];
    _imageView.clipsToBounds = YES;
    _imageView.backgroundColor = [UIColor colorWithWhite:1.000 alpha:0.500];
    [_imageContainerView addSubview:_imageView];
    
    _qyParm_progressLayer = [CAShapeLayer layer];
    _qyParm_progressLayer.size = CGSizeMake(40, 40);
    _qyParm_progressLayer.cornerRadius = 20;
    _qyParm_progressLayer.backgroundColor = [UIColor colorWithWhite:0.000 alpha:0.500].CGColor;
    UIBezierPath *path = [UIBezierPath bezierPathWithRoundedRect:CGRectInset(_qyParm_progressLayer.bounds, 7, 7) cornerRadius:(40 / 2 - 7)];
    _qyParm_progressLayer.path = path.CGPath;
    _qyParm_progressLayer.fillColor = [UIColor clearColor].CGColor;
    _qyParm_progressLayer.strokeColor = [UIColor whiteColor].CGColor;
    _qyParm_progressLayer.lineWidth = 4;
    _qyParm_progressLayer.lineCap = kCALineCapRound;
    _qyParm_progressLayer.strokeStart = 0;
    _qyParm_progressLayer.strokeEnd = 0;
    _qyParm_progressLayer.hidden = YES;
    [self.layer addSublayer:_qyParm_progressLayer];
    
    
    
    return self;
}



- (void)layoutSubviews {
    [super layoutSubviews];
    _qyParm_progressLayer.center = CGPointMake(self.width / 2, self.height / 2);
}

- (void)setItem:(YYPhotoGroupItem *)item {
    if (_item == item) return;
    _item = item;
    _qyParm_itemDidLoad = NO;
    
    
    [self setZoomScale:1.0 animated:NO];
    self.maximumZoomScale = 1;
    [_imageView yy_cancelCurrentImageRequest];
    [_imageView.layer removePreviousFadeAnimation];
    
    _qyParm_progressLayer.hidden = NO;
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    _qyParm_progressLayer.strokeEnd = 0;
    _qyParm_progressLayer.hidden = YES;
    [CATransaction commit];
    
    if (!_item) {
        _imageView.image = nil;
        return;
    }
    
    @weakify(self);
    [_imageView yy_setImageWithURL:item.qyParm_largeImageURL placeholder:item.thumbImage options:kNilOptions progress:^(NSInteger receivedSize, NSInteger expectedSize) {
        @strongify(self);
        if (!self) return;
        CGFloat progress = receivedSize / (float)expectedSize;
        progress = progress < 0.01 ? 0.01 : progress > 1 ? 1 : progress;
        if (isnan(progress)) progress = 0;
        self.qyParm_progressLayer.hidden = NO;
        self.qyParm_progressLayer.strokeEnd = progress;
    } transform:nil completion:^(UIImage *image, NSURL *url, YYWebImageFromType from, YYWebImageStage stage, NSError *error) {
        @strongify(self);
        if (!self) return;
        
        if (self.imageLoadCompletion) {
            self.imageLoadCompletion();
        }
        
        if (item.qyParm_isNeedWatermark) {
            
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                self.imageView.image = [UIImage qyFunc_normalizedImage:image withText:@"派对陪练"];
            });
        }
        
        
        
        self.qyParm_progressLayer.hidden = YES;
        if (stage == YYWebImageStageFinished) {
            self.maximumZoomScale = 3;
            if (image) {
                self->_qyParm_itemDidLoad = YES;
                
                [self resizeSubviewSize];
                [self.imageView.layer addFadeAnimationWithDuration:0.1 curve:UIViewAnimationCurveLinear];
            }
        }
        
    }];
    [self resizeSubviewSize];
}


- (void)resizeSubviewSize {
    _imageContainerView.origin = CGPointZero;
    _imageContainerView.width = self.width;
    
    UIImage *image = _imageView.image;
    if (image.size.height / image.size.width > self.height / self.width) {
        _imageContainerView.height = floor(image.size.height / (image.size.width / self.width));
    } else {
        CGFloat height = image.size.height / image.size.width * self.width;
        if (height < 1 || isnan(height)) height = self.height;
        height = floor(height);
        _imageContainerView.height = height;
        _imageContainerView.centerY = self.height / 2;
    }
    if (_imageContainerView.height > self.height && _imageContainerView.height - self.height <= 1) {
        _imageContainerView.height = self.height;
    }
    self.contentSize = CGSizeMake(self.width, MAX(_imageContainerView.height, self.height));
    [self scrollRectToVisible:self.bounds animated:NO];
    
    if (_imageContainerView.height <= self.height) {
        self.alwaysBounceVertical = NO;
    } else {
        self.alwaysBounceVertical = YES;
    }
    
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    _imageView.frame = _imageContainerView.bounds;
    [CATransaction commit];
}

- (UIView *)viewForZoomingInScrollView:(UIScrollView *)scrollView{
    return _imageContainerView;
}

- (void)scrollViewDidZoom:(UIScrollView *)scrollView {
    UIView *subView = _imageContainerView;
    
    CGFloat offsetX = (scrollView.bounds.size.width > scrollView.contentSize.width)?
    (scrollView.bounds.size.width - scrollView.contentSize.width) * 0.5 : 0.0;
    
    CGFloat offsetY = (scrollView.bounds.size.height > scrollView.contentSize.height)?
    (scrollView.bounds.size.height - scrollView.contentSize.height) * 0.5 : 0.0;
    
    subView.center = CGPointMake(scrollView.contentSize.width * 0.5 + offsetX,
                                 scrollView.contentSize.height * 0.5 + offsetY);
}

@end












@interface QYCLA_YYPhotoGroupView() <UIScrollViewDelegate, UIGestureRecognizerDelegate>
@property (nonatomic, weak) UIView *qyParm_fromView;
@property (nonatomic, weak) UIView *qyParm_toContainerView;

@property (nonatomic, strong) UIImage *qyParm_snapshotImage;
@property (nonatomic, strong) UIImage *qyParm_snapshorImageHideFromView;

@property (nonatomic, strong) UIImageView *background;
@property (nonatomic, strong) UIImageView *qyParm_blurBackground;

@property (nonatomic, strong) UIView *contentView;
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) NSMutableArray *cells;
@property (nonatomic, strong) UIPageControl *qyParm_pager;
@property (nonatomic, assign) CGFloat qyParm_pagerCurrentPage;
@property (nonatomic, assign) BOOL qyParm_fromNavigationBarHidden;

@property (nonatomic, assign) NSInteger qyParm_fromItemIndex;
@property (nonatomic, assign) BOOL qyParm_isPresented;

@property (nonatomic, strong) UIPanGestureRecognizer *qyParm_panGesture;
@property (nonatomic, assign) CGPoint qyParm_panGestureBeginPoint;
@property (nonatomic, strong) UILabel *showLabel;

@property (nonatomic, copy) void (^imageLoadCompletion)(void);
@property (nonatomic, assign) NSInteger qyParm_selectPage;

@property (nonatomic, assign) BOOL qyParm_isFlash;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;

@property (nonatomic, assign) BOOL qyFunc_dismissAnimated;
@property (nonatomic, strong) NSTimer *qyParm_countDownTimer;
@end

@implementation QYCLA_YYPhotoGroupView

- (instancetype)initWithGroupItems:(NSArray *)qyParm_groupItems {
    self = [super init];
    if (qyParm_groupItems.count == 0) return nil;
    _qyParm_groupItems = qyParm_groupItems.copy;
    _qyParm_blurEffectBackground = YES;
    
    NSString *model = [UIDevice currentDevice].machineModel;
    static NSMutableSet *oldDevices;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        oldDevices = [NSMutableSet new];
        [oldDevices addObject:kHMD("iPod1,1")];

        [oldDevices addObject:kHMD("iPod2,1")];

        [oldDevices addObject:kHMD("iPod3,1")];

        [oldDevices addObject:kHMD("iPod4,1")];

        [oldDevices addObject:kHMD("iPod5,1")];

        
        [oldDevices addObject:kHMD("iPhone1,1")];

        [oldDevices addObject:kHMD("iPhone1,1")];

        [oldDevices addObject:kHMD("iPhone1,2")];

        [oldDevices addObject:kHMD("iPhone2,1")];

        [oldDevices addObject:kHMD("iPhone3,1")];

        [oldDevices addObject:kHMD("iPhone3,2")];

        [oldDevices addObject:kHMD("iPhone3,3")];

        [oldDevices addObject:kHMD("iPhone4,1")];

        
        [oldDevices addObject:kHMD("iPad1,1")];

        [oldDevices addObject:kHMD("iPad2,1")];

        [oldDevices addObject:kHMD("iPad2,2")];

        [oldDevices addObject:kHMD("iPad2,3")];

        [oldDevices addObject:kHMD("iPad2,4")];

        [oldDevices addObject:kHMD("iPad2,5")];

        [oldDevices addObject:kHMD("iPad2,6")];

        [oldDevices addObject:kHMD("iPad2,7")];

        [oldDevices addObject:kHMD("iPad3,1")];

        [oldDevices addObject:kHMD("iPad3,2")];

        [oldDevices addObject:kHMD("iPad3,3")];

    });
    if ([oldDevices containsObject:model]) {
        _qyParm_blurEffectBackground = NO;
    }
    
    self.backgroundColor = [UIColor clearColor];
    self.frame = CGRectMake(0, 0, YYScreenSize().width, YYScreenSize().height);
    self.clipsToBounds = YES;
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(dismiss)];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
    
    UITapGestureRecognizer *tap2 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_doubleTap:)];
    tap2.delegate = self;
    tap2.numberOfTapsRequired = 2;
    [tap requireGestureRecognizerToFail: tap2];
    [self addGestureRecognizer:tap2];
    
    UILongPressGestureRecognizer *press = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(longPress)];
    press.delegate = self;
    [self addGestureRecognizer:press];
    
    if (kSystemVersion >= 7) {
        UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(pan:)];
        [self addGestureRecognizer:pan];
        _qyParm_panGesture = pan;
    }
    
    
    _cells = @[].mutableCopy;
    
    _background = UIImageView.new;
    _background.frame = self.bounds;
    _background.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    
    _qyParm_blurBackground = UIImageView.new;
    _qyParm_blurBackground.frame = self.bounds;
    _qyParm_blurBackground.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    
    _contentView = UIView.new;
    _contentView.frame = self.bounds;
    _contentView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    
    _scrollView = UIScrollView.new;
    _scrollView.frame = CGRectMake(-kPadding / 2, 0, self.width + kPadding, self.height);
    _scrollView.delegate = self;
    _scrollView.scrollsToTop = NO;
    _scrollView.pagingEnabled = YES;
    _scrollView.alwaysBounceHorizontal = qyParm_groupItems.count > 1;
    _scrollView.showsHorizontalScrollIndicator = NO;
    _scrollView.showsVerticalScrollIndicator = NO;
    _scrollView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    _scrollView.delaysContentTouches = NO;
    _scrollView.canCancelContentTouches = YES;
    
    _qyParm_pager = [[UIPageControl alloc] init];
    _qyParm_pager.hidesForSinglePage = YES;
    _qyParm_pager.userInteractionEnabled = NO;
    _qyParm_pager.width = self.width - 36;
    _qyParm_pager.height = 10;
    _qyParm_pager.center = CGPointMake(self.width / 2, self.height - 18);
    _qyParm_pager.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleTopMargin;
    
    [self addSubview:_background];
    [self addSubview:_qyParm_blurBackground];
    [self addSubview:_contentView];
    [_contentView addSubview:_scrollView];
    [_contentView addSubview:_qyParm_pager];
        
    _showLabel = [[UILabel alloc] init];
    _showLabel.textColor = [UIColor whiteColor];
    _showLabel.font = [UIFont systemFontOfSize:17];
    _showLabel.textAlignment = NSTextAlignmentCenter;
    _showLabel.frame =CGRectMake((self.bounds.size.width - 80) * 0.5, 30, 80, 30);
    _showLabel.layer.cornerRadius = 15;
    _showLabel.clipsToBounds = YES;
    _showLabel.backgroundColor = [UIColor colorWithRed:0.0 green:0.0 blue:0.0 alpha:0.6];
    [self addSubview:_showLabel];
    
    
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    _background.frame = self.bounds;
    _qyParm_blurBackground.frame = self.bounds;
    _contentView.frame = self.bounds;
    _scrollView.frame = CGRectMake(-kPadding / 2, 0, self.width + kPadding, self.height);
    _qyParm_pager.width = self.width - 36;
    _qyParm_pager.height = 10;
    _qyParm_pager.center = CGPointMake(self.width / 2, self.height - 18);
    _showLabel.frame =CGRectMake((self.bounds.size.width - 80) * 0.5, 30, 80, 30);
}
//保存图片到相册
- (void)saveImage:(UIButton *)sender {
    
    NSInteger currentPage = self.currentPage;
    YYPhotoGroupCell *cell = [self cellForPage:currentPage];
    
    YYImage *image = (YYImage *)cell.imageView.image;
    @try {
        if (image.animatedImageType == YYImageTypeGIF) {
            ALAssetsLibrary *library = [[ALAssetsLibrary alloc] init];
            [library writeImageDataToSavedPhotosAlbum:image.animatedImageData metadata:nil completionBlock:^(NSURL *qyParm_assetURL, NSError *error) {
                
                [self saveToAlbumWithError:error];
            }] ;
        } else {
            UIImageWriteToSavedPhotosAlbum(cell.imageView.image, self, @selector(image:didFinishSavingWithError:contextInfo:), NULL);
        }
    } @catch (NSException *exception) {
        sender.hidden = true;
    } @finally {
    }
}

- (void)saveToAlbumWithError:(NSError *)error {
    UILabel *label = [[UILabel alloc] init];
    label.textColor = [UIColor whiteColor];
    label.backgroundColor = [UIColor colorWithRed:0.1f green:0.1f blue:0.1f alpha:0.90f];
    label.layer.cornerRadius = 5;
    label.clipsToBounds = YES;
    label.bounds = CGRectMake(0, 0, 150, 30);
    label.center = self.center;
    label.textAlignment = NSTextAlignmentCenter;
    label.font = [UIFont boldSystemFontOfSize:17];
    [[UIApplication sharedApplication].keyWindow addSubview:label];
    [[UIApplication sharedApplication].keyWindow bringSubviewToFront:label];
    if (error) {
        label.text = @" >_< 保存失败 ";
    }   else {
        label.text = @" ^_^ 保存成功 ";
    }
    [label performSelector:@selector(removeFromSuperview) withObject:nil afterDelay:1.0];
}

- (void)image:(UIImage *)image didFinishSavingWithError:(NSError *)error contextInfo:(void *)contextInfo;
{
    [self saveToAlbumWithError:error];
    
}

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion {
    [self qyFunc_presentFromImageView:qyParm_fromView toContainer:toContainer animated:animated completion:completion imageLoadCompletion:nil needToSave:YES];
    
}

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion
             qyFunc_dismissAnimated:(BOOL)qyFunc_dismissAnimated {
    
    [self qyFunc_presentFromImageView:qyParm_fromView toContainer:toContainer animated:animated completion:completion imageLoadCompletion:nil needToSave:YES qyParm_isFlash:NO qyFunc_dismissAnimated:qyFunc_dismissAnimated];
}

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion
                     qyParm_isFlash:(BOOL)qyParm_isFlash {
    [self qyFunc_presentFromImageView:qyParm_fromView toContainer:toContainer animated:animated completion:completion imageLoadCompletion:nil needToSave:YES qyParm_isFlash:qyParm_isFlash];
}

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion
         imageLoadCompletion:(void (^)(void))imageLoadCompletion {
    [self qyFunc_presentFromImageView:qyParm_fromView toContainer:toContainer animated:animated completion:completion imageLoadCompletion:imageLoadCompletion needToSave:YES];
}

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion
         imageLoadCompletion:(void (^)(void))imageLoadCompletion
                  needToSave:(BOOL)needToSave {
    [self qyFunc_presentFromImageView:qyParm_fromView toContainer:toContainer animated:animated completion:completion imageLoadCompletion:imageLoadCompletion needToSave:needToSave qyParm_isFlash:NO];
}


- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion
         imageLoadCompletion:(void (^)(void))imageLoadCompletion
                  needToSave:(BOOL)needToSave qyParm_isFlash:(BOOL)qyParm_isFlash{
    
    [self qyFunc_presentFromImageView:qyParm_fromView toContainer:toContainer animated:animated completion:completion imageLoadCompletion:imageLoadCompletion needToSave:needToSave qyParm_isFlash:qyParm_isFlash qyFunc_dismissAnimated:YES];
}

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion
         imageLoadCompletion:(void (^)(void))imageLoadCompletion
                  needToSave:(BOOL)needToSave
                     qyParm_isFlash:(BOOL)qyParm_isFlash
             qyFunc_dismissAnimated:(BOOL)qyFunc_dismissAnimated {
    if (!toContainer) return;
    
    self.qyFunc_dismissAnimated = qyFunc_dismissAnimated;
    
    self.imageLoadCompletion = imageLoadCompletion;
    _qyParm_fromView = qyParm_fromView;
    _qyParm_toContainerView = toContainer;
    self.qyParm_isFlash = qyParm_isFlash;
    
    
    
    NSInteger page = -1;
    for (NSUInteger i = 0; i < self.qyParm_groupItems.count; i++) {
        if (qyParm_fromView == ((YYPhotoGroupItem *)self.qyParm_groupItems[i]).qyParm_thumbView) {
            page = (int)i;
            break;
        }
    }
    if (page == -1) page = 0;
    _qyParm_fromItemIndex = page;
    
    _qyParm_snapshotImage = [_qyParm_toContainerView snapshotImageAfterScreenUpdates:NO];
    BOOL qyParm_fromViewHidden = qyParm_fromView.hidden;
    qyParm_fromView.hidden = YES;
    _qyParm_snapshorImageHideFromView = [_qyParm_toContainerView snapshotImage];
    qyParm_fromView.hidden = qyParm_fromViewHidden;
    
    _background.image = _qyParm_snapshorImageHideFromView;
    if (_qyParm_blurEffectBackground) {
        _qyParm_blurBackground.image = [_qyParm_snapshorImageHideFromView imageByBlurDark]; 
    } else {
        _qyParm_blurBackground.image = [UIImage imageWithColor:[UIColor blackColor]];
    }
    
    self.size = _qyParm_toContainerView.size;
    self.qyParm_blurBackground.alpha = 0;
    self.qyParm_pager.alpha = 0;
    self.qyParm_pager.numberOfPages = self.qyParm_groupItems.count;
    self.qyParm_pager.currentPage = page;
    [_qyParm_toContainerView addSubview:self];
    
    if (self.qyParm_groupItems.count > 1) {
        _showLabel.hidden = NO;
        _showLabel.text = [NSString stringWithFormat:kHMD("%ld/%lu"), page+1, (unsigned long)self.qyParm_groupItems.count];

    } else {
        _showLabel.hidden = YES;
    }
    
    _scrollView.contentSize = CGSizeMake(_scrollView.width * self.qyParm_groupItems.count, _scrollView.height);
    [_scrollView scrollRectToVisible:CGRectMake(_scrollView.width * _qyParm_pager.currentPage, 0, _scrollView.width, _scrollView.height) animated:NO];
    [self scrollViewDidScroll:_scrollView];
    
    [UIView setAnimationsEnabled:YES];
    _qyParm_fromNavigationBarHidden = [UIApplication sharedApplication].statusBarHidden;
    [[UIApplication sharedApplication] setStatusBarHidden:YES withAnimation:animated ? UIStatusBarAnimationFade : UIStatusBarAnimationNone];
    
    
    YYPhotoGroupCell *cell = [self cellForPage:self.currentPage];
    YYPhotoGroupItem *item = _qyParm_groupItems[self.currentPage];
    @weakify(self);
    cell.imageLoadCompletion = ^{
        @strongify(self);
        
        if (self.qyParm_isFlash == YES) {
            [self addTimer];
        }
        
        if (self.imageLoadCompletion) {
            self.imageLoadCompletion();
        }
        
    };
    
    if (!item.qyParm_thumbClippedToTop) {
        NSString *imageKey = [[YYWebImageManager sharedManager] cacheKeyForURL:item.qyParm_largeImageURL];
        if ([[YYWebImageManager sharedManager].cache getImageForKey:imageKey withType:YYImageCacheTypeMemory]) {
            cell.item = item;
        }
    }
    if (!cell.item) {
        cell.imageView.image = item.thumbImage;
        [cell resizeSubviewSize];
    }
    
    if (item.qyParm_thumbClippedToTop) {
        CGRect fromFrame = [_qyParm_fromView convertRect:_qyParm_fromView.bounds toView:cell];
        CGRect originFrame = cell.imageContainerView.frame;
        CGFloat scale = fromFrame.size.width / cell.imageContainerView.width;
        
        cell.imageContainerView.centerX = CGRectGetMidX(fromFrame);
        cell.imageContainerView.height = fromFrame.size.height / scale;
        cell.imageContainerView.layer.transformScale = scale;
        cell.imageContainerView.centerY = CGRectGetMidY(fromFrame);
        
        float qyParm_oneTime = animated ? 0.25 : 0;
        [UIView animateWithDuration:qyParm_oneTime delay:0 options:UIViewAnimationOptionBeginFromCurrentState|UIViewAnimationOptionCurveEaseInOut animations:^{
            _qyParm_blurBackground.alpha = 1;
        }completion:NULL];
        
        _scrollView.userInteractionEnabled = NO;
        [UIView animateWithDuration:qyParm_oneTime delay:0 options:UIViewAnimationOptionCurveEaseInOut animations:^{
            cell.imageContainerView.layer.transformScale = 1;
            cell.imageContainerView.frame = originFrame;
            _qyParm_pager.alpha = 1;
        }completion:^(BOOL finished) {
            _qyParm_isPresented = YES;
            [self scrollViewDidScroll:_scrollView];
            _scrollView.userInteractionEnabled = YES;
            [self hidePager];
            if (completion) completion();
        }];
        
    } else {
        CGRect fromFrame = [_qyParm_fromView convertRect:_qyParm_fromView.bounds toView:cell.imageContainerView];
        
        cell.imageContainerView.clipsToBounds = NO;
        cell.imageView.frame = fromFrame;
        cell.imageView.contentMode = UIViewContentModeScaleAspectFill;
        
        float qyParm_oneTime = animated ? 0.18 : 0;
        [UIView animateWithDuration:qyParm_oneTime*2 delay:0 options:UIViewAnimationOptionBeginFromCurrentState|UIViewAnimationOptionCurveEaseInOut animations:^{
            _qyParm_blurBackground.alpha = 1;
        }completion:NULL];
        
        _scrollView.userInteractionEnabled = NO;
        [UIView animateWithDuration:qyParm_oneTime delay:0 options:UIViewAnimationOptionBeginFromCurrentState|UIViewAnimationOptionCurveEaseInOut animations:^{
            cell.imageView.frame = cell.imageContainerView.bounds;
            cell.imageView.layer.transformScale = 1.01;
        }completion:^(BOOL finished) {
            [UIView animateWithDuration:qyParm_oneTime delay:0 options:UIViewAnimationOptionBeginFromCurrentState|UIViewAnimationOptionCurveEaseInOut animations:^{
                cell.imageView.layer.transformScale = 1.0;
                _qyParm_pager.alpha = 1;
            }completion:^(BOOL finished) {
                cell.imageContainerView.clipsToBounds = YES;
                _qyParm_isPresented = YES;
                [self scrollViewDidScroll:_scrollView];
                _scrollView.userInteractionEnabled = YES;
                [self hidePager];
                if (completion) completion();
            }];
        }];
    }
    
}


- (UIImage *)qyFunc_normalizedImage:(UIImage*)image withText:(NSString *)text {
    UIGraphicsBeginImageContextWithOptions(image.size, NO, image.scale);
    [image drawInRect:(CGRect){0, 0, image.size}];
    [[UIColor whiteColor] set];
    CGRect rect = CGRectMake(image.size.width - 50, image.size.height - 40, 50, 40);
    NSDictionary *dic = @{NSFontAttributeName:[UIFont systemFontOfSize:14],
                          NSForegroundColorAttributeName:[UIColor whiteColor]};
    [text drawInRect:rect withAttributes:dic];
    
    UIImage *qyFunc_normalizedImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return qyFunc_normalizedImage;
}



- (void)addTimer {
    
    CGFloat timeY = 20;
    CGFloat timeW = 30;
    CGFloat timeX = YYScreenSize().width - timeW - timeY;
    CGFloat timeH = 30;
    CGRect qyParm_timeF = CGRectMake(timeX, timeY, timeW, timeH);
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.frame = qyParm_timeF;
    qyParm_timeLabel.text = @"5";




    qyParm_timeLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_timeLabel.textColor = [UIColor redColor];
    qyParm_timeLabel.font = [UIFont systemFontOfSize:14];
    qyParm_timeLabel.layer.cornerRadius = timeH * 0.5;
    qyParm_timeLabel.layer.borderWidth = 1;
    qyParm_timeLabel.layer.borderColor = [UIColor redColor].CGColor;
    qyParm_timeLabel.layer.masksToBounds = YES;
    [self addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    
    self.qyParm_countDownTimer = [NSTimer timerWithTimeInterval:1 target:self selector:@selector(qyParm_countDownTime) userInfo:nil repeats:YES];
    [[NSRunLoop mainRunLoop] addTimer:self.qyParm_countDownTimer forMode:NSRunLoopCommonModes];
    
}

- (void)qyParm_countDownTime {
    
    NSInteger qyParm_num = [self.qyParm_timeLabel.text integerValue];
    
    qyParm_num--;
    
    self.qyParm_timeLabel.text = @(qyParm_num).stringValue;
    
    if (qyParm_num <= 0) {
        
        
        
        [self dismiss];
        
    }
}


- (void)qyFunc_dismissAnimated:(BOOL)animated completion:(void (^)(void))completion {
    [UIView setAnimationsEnabled:YES];
    
    if (self.qyParm_countDownTimer) {
        [self.qyParm_countDownTimer invalidate];
        self.qyParm_countDownTimer = nil;
        self.qyParm_timeLabel.hidden = YES;
    }
    
    [[UIApplication sharedApplication] setStatusBarHidden:_qyParm_fromNavigationBarHidden withAnimation:!animated ? UIStatusBarAnimationFade : UIStatusBarAnimationNone];
    NSInteger currentPage = self.currentPage;
    YYPhotoGroupCell *cell = [self cellForPage:currentPage];
    YYPhotoGroupItem *item = _qyParm_groupItems[currentPage];
    
    UIView *qyParm_fromView = nil;
    if (_qyParm_fromItemIndex == currentPage) {
        qyParm_fromView = _qyParm_fromView;
    } else {
        qyParm_fromView = item.qyParm_thumbView;
    }
    
    [self cancelAllImageLoad];
    _qyParm_isPresented = NO;
    BOOL qyParm_isFromImageClipped = qyParm_fromView.layer.contentsRect.size.height < 1;
    
    [CATransaction begin];
    [CATransaction setDisableActions:YES];
    if (qyParm_isFromImageClipped) {
        CGRect frame = cell.imageContainerView.frame;
        cell.imageContainerView.layer.anchorPoint = CGPointMake(0.5, 0);
        cell.imageContainerView.frame = frame;
    }
    cell.qyParm_progressLayer.hidden = YES;
    [CATransaction commit];
    
    
    
    
    if (qyParm_fromView == nil) {
        self.background.image = _qyParm_snapshotImage;
        [UIView animateWithDuration:animated ? 0.25 : 0 delay:0 options:UIViewAnimationOptionBeginFromCurrentState|UIViewAnimationOptionCurveEaseOut animations:^{
            self.alpha = 0.0;
            self.scrollView.layer.transformScale = 0.95;
            self.scrollView.alpha = 0;
            self.qyParm_pager.alpha = 0;
            self.qyParm_blurBackground.alpha = 0;
        }completion:^(BOOL finished) {
            self.scrollView.layer.transformScale = 1;
            [self removeFromSuperview];
            [self cancelAllImageLoad];
            if (completion) completion();
        }];
        return;
    }
    
    if (_qyParm_fromItemIndex != currentPage) {
        _background.image = _qyParm_snapshotImage;
        [_background.layer addFadeAnimationWithDuration:0.25 curve:UIViewAnimationCurveEaseOut];
    } else {
        _background.image = _qyParm_snapshorImageHideFromView;
    }
    
    
    if (qyParm_isFromImageClipped) {
        [cell scrollToTopAnimated:NO];
    }
    
    [UIView animateWithDuration:animated ? 0.2 : 0 delay:0 options:UIViewAnimationOptionBeginFromCurrentState|UIViewAnimationOptionCurveEaseOut animations:^{
        _qyParm_pager.alpha = 0.0;
        _qyParm_blurBackground.alpha = 0.0;
        if (qyParm_isFromImageClipped) {
            
            CGRect fromFrame = [qyParm_fromView convertRect:qyParm_fromView.bounds toView:cell];
            CGFloat scale = fromFrame.size.width / cell.imageContainerView.width * cell.zoomScale;
            CGFloat height = fromFrame.size.height / fromFrame.size.width * cell.imageContainerView.width;
            if (isnan(height)) height = cell.imageContainerView.height;
            
            cell.imageContainerView.height = height;
            cell.imageContainerView.center = CGPointMake(CGRectGetMidX(fromFrame), CGRectGetMinY(fromFrame));
            cell.imageContainerView.layer.transformScale = scale;
            
        } else {
            CGRect fromFrame = [qyParm_fromView convertRect:qyParm_fromView.bounds toView:cell.imageContainerView];
            cell.imageContainerView.clipsToBounds = NO;
            cell.imageView.contentMode = qyParm_fromView.contentMode;
            cell.imageView.frame = fromFrame;
        }
    }completion:^(BOOL finished) {
        [UIView animateWithDuration:animated ? 0.15 : 0 delay:0 options:UIViewAnimationOptionCurveLinear animations:^{
            self.alpha = 0;
        } completion:^(BOOL finished) {
            cell.imageContainerView.layer.anchorPoint = CGPointMake(0.5, 0.5);
            [self removeFromSuperview];
            if (completion) completion();
            
            if (self.qyParm_dissmissHandler) {
                self.qyParm_dissmissHandler();
            }
        }];
    }];
    
    
}

- (void)dismiss {
    
    
    [self qyFunc_dismissAnimated:self.qyFunc_dismissAnimated completion:nil];
}


- (void)cancelAllImageLoad {
    [_cells enumerateObjectsUsingBlock:^(YYPhotoGroupCell *cell, NSUInteger idx, BOOL *stop) {
        [cell.imageView yy_cancelCurrentImageRequest];
    }];
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    [self updateCellsForReuse];
    
    CGFloat floatPage = _scrollView.contentOffset.x / _scrollView.width;
    NSInteger page = _scrollView.contentOffset.x / _scrollView.width + 0.5;
    if (page != self.qyParm_selectPage) {
        self.qyParm_selectPage = page;
        
        if (self.scrollHandler) {
            self.scrollHandler(self.qyParm_selectPage);
        }
        
    }
    
    _showLabel.text = [NSString stringWithFormat:@"%ld/%ld", page+1, self.qyParm_groupItems.count];

    
    for (NSInteger i = page - 1; i <= page + 1; i++) { 
        if (i >= 0 && i < self.qyParm_groupItems.count) {
            YYPhotoGroupCell *cell = [self cellForPage:i];
            if (!cell) {
                YYPhotoGroupCell *cell = [self dequeueReusableCell];
                cell.page = i;
                cell.left = (self.width + kPadding) * i + kPadding / 2;
                
                if (_qyParm_isPresented) {
                    cell.item = self.qyParm_groupItems[i];
                }
                [self.scrollView addSubview:cell];
            } else {
                if (_qyParm_isPresented && !cell.item) {
                    cell.item = self.qyParm_groupItems[i];
                }
            }
        }
    }
    
    NSInteger intPage = floatPage + 0.5;
    intPage = intPage < 0 ? 0 : intPage >= _qyParm_groupItems.count ? (int)_qyParm_groupItems.count - 1 : intPage;
    _qyParm_pager.currentPage = intPage;
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionCurveEaseInOut animations:^{
        _qyParm_pager.alpha = 1;
    }completion:^(BOOL finish) {
    }];
}

- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate{
    if (!decelerate) {
        [self hidePager];
    }
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView{
    [self hidePager];
}


- (void)hidePager {
    [UIView animateWithDuration:0.3 delay:0.8 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionCurveEaseOut animations:^{
        _qyParm_pager.alpha = 0;
    }completion:^(BOOL finish) {
    }];
}

- (void)updateCellsForReuse {
    for (YYPhotoGroupCell *cell in _cells) {
        if (cell.superview) {
            if (cell.left > _scrollView.contentOffset.x + _scrollView.width * 2||
                cell.right < _scrollView.contentOffset.x - _scrollView.width) {
                [cell removeFromSuperview];
                cell.page = -1;
                cell.item = nil;
            }
        }
    }
}

- (YYPhotoGroupCell *)dequeueReusableCell {
    YYPhotoGroupCell *cell = nil;
    for (cell in _cells) {
        if (!cell.superview) {
            return cell;
        }
    }
    
    cell = [YYPhotoGroupCell new];
    cell.frame = self.bounds;
    cell.imageContainerView.frame = self.bounds;
    cell.imageView.frame = cell.bounds;
    cell.page = -1;
    cell.item = nil;
    [_cells addObject:cell];
    return cell;
}

- (YYPhotoGroupCell *)cellForPage:(NSInteger)page {
    for (YYPhotoGroupCell *cell in _cells) {
        if (cell.page == page) {
            return cell;
        }
    }
    return nil;
}

- (NSInteger)currentPage {
    NSInteger page = _scrollView.contentOffset.x / _scrollView.width + 0.5;
    if (page >= _qyParm_groupItems.count) page = (NSInteger)_qyParm_groupItems.count - 1;
    if (page < 0) page = 0;
    return page;
}

- (void)showHUD:(NSString *)msg {
    if (!msg.length) return;
    UIFont *font = [UIFont systemFontOfSize:17];
    CGSize size = [msg sizeForFont:font size:CGSizeMake(200, 200) mode:NSLineBreakByCharWrapping];
    UILabel *label = [UILabel new];
    label.size = CGSizePixelCeil(size);
    label.font = font;
    label.text = msg;
    label.textColor = [UIColor whiteColor];
    label.numberOfLines = 0;
    
    UIView *hud = [UIView new];
    hud.size = CGSizeMake(label.width + 20, label.height + 20);
    hud.backgroundColor = [UIColor colorWithWhite:0.000 alpha:0.650];
    hud.clipsToBounds = YES;
    hud.layer.cornerRadius = 8;
    
    label.center = CGPointMake(hud.width / 2, hud.height / 2);
    [hud addSubview:label];
    
    hud.center = CGPointMake(self.width / 2, self.height / 2);
    hud.alpha = 0;
    [self addSubview:hud];
    
    [UIView animateWithDuration:0.4 animations:^{
        hud.alpha = 1;
    }];
    double qyParm_delayInSeconds = 1.5;
    dispatch_time_t popTime = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(qyParm_delayInSeconds * NSEC_PER_SEC));
    dispatch_after(popTime, dispatch_get_main_queue(), ^(void){
        [UIView animateWithDuration:0.4 animations:^{
            hud.alpha = 0;
        } completion:^(BOOL finished) {
            [hud removeFromSuperview];
        }];
    });
}

- (void)qyParm_doubleTap:(UITapGestureRecognizer *)g {
    if (!_qyParm_isPresented) return;
    YYPhotoGroupCell *tile = [self cellForPage:self.currentPage];
    if (tile) {
        if (tile.zoomScale > 1) {
            [tile setZoomScale:1 animated:YES];
        } else {
            CGPoint qyParm_touchPoint = [g locationInView:tile.imageView];
            CGFloat newZoomScale = tile.maximumZoomScale;
            CGFloat xsize = self.width / newZoomScale;
            CGFloat ysize = self.height / newZoomScale;
            [tile zoomToRect:CGRectMake(qyParm_touchPoint.x - xsize/2, qyParm_touchPoint.y - ysize/2, xsize, ysize) animated:YES];
        }
    }
}

- (void)longPress {
    if (!_qyParm_isPresented) return;
    
    YYPhotoGroupCell *tile = [self cellForPage:self.currentPage];
    if (!tile.imageView.image) return;
    
    id imageItem = [tile.imageView.image yy_imageDataRepresentation];
    YYImageType type = YYImageDetectType((__bridge CFDataRef)(imageItem));
    if (type != YYImageTypePNG &&
        type != YYImageTypeJPEG &&
        type != YYImageTypeGIF) {
        imageItem = tile.imageView.image;
    }
    
    UIActivityViewController *activityViewController =
    [[UIActivityViewController alloc] initWithActivityItems:@[imageItem] applicationActivities:nil];
    if ([activityViewController respondsToSelector:@selector(popoverPresentationController)]) {
        activityViewController.popoverPresentationController.sourceView = self;
    }
    
    UIViewController *qyParm_toVC = self.qyParm_toContainerView.viewController;
    if (!qyParm_toVC) qyParm_toVC = self.viewController;
    [qyParm_toVC presentViewController:activityViewController animated:YES completion:nil];
}

- (void)pan:(UIPanGestureRecognizer *)g {
    switch (g.state) {
        case UIGestureRecognizerStateBegan: {
            if (_qyParm_isPresented) {
                _qyParm_panGestureBeginPoint = [g locationInView:self];
            } else {
                _qyParm_panGestureBeginPoint = CGPointZero;
            }
        } break;
        case UIGestureRecognizerStateChanged: {
            if (_qyParm_panGestureBeginPoint.x == 0 && _qyParm_panGestureBeginPoint.y == 0) return;
            CGPoint p = [g locationInView:self];
            CGFloat deltaY = p.y - _qyParm_panGestureBeginPoint.y;
            _scrollView.top = deltaY;
            
            CGFloat alphaDelta = 160;
            CGFloat alpha = (alphaDelta - fabs(deltaY) + 50) / alphaDelta;
            alpha = YY_CLAMP(alpha, 0, 1);
            [UIView animateWithDuration:0.1 delay:0 options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionCurveLinear animations:^{
                _qyParm_blurBackground.alpha = alpha;
                _qyParm_pager.alpha = alpha;
            } completion:nil];
            
        } break;
        case UIGestureRecognizerStateEnded: {
            if (_qyParm_panGestureBeginPoint.x == 0 && _qyParm_panGestureBeginPoint.y == 0) return;
            CGPoint v = [g velocityInView:self];
            CGPoint p = [g locationInView:self];
            CGFloat deltaY = p.y - _qyParm_panGestureBeginPoint.y;
            
            if (fabs(v.y) > 1000 || fabs(deltaY) > 120) {
                [self cancelAllImageLoad];
                _qyParm_isPresented = NO;
                
                BOOL qyParm_moveToTop = (v.y < - 50 || (v.y < 50 && deltaY < 0));
                CGFloat vy = fabs(v.y);
                if (vy < 1) vy = 1;
                CGFloat duration = (qyParm_moveToTop ? _scrollView.bottom : self.height - _scrollView.top) / vy;
                duration *= 0.8;
                duration = YY_CLAMP(duration, 0.05, 0.3);
                
                [UIView animateWithDuration:duration delay:0 options:UIViewAnimationOptionCurveLinear | UIViewAnimationOptionBeginFromCurrentState animations:^{
                    _qyParm_blurBackground.alpha = 0;
                    _qyParm_pager.alpha = 0;
                    if (qyParm_moveToTop) {
                        _scrollView.bottom = 0;
                    } else {
                        _scrollView.top = self.height;
                    }
                } completion:^(BOOL finished) {
                    [self removeFromSuperview];
                }];
                
                _background.image = _qyParm_snapshotImage;
                [_background.layer addFadeAnimationWithDuration:0.3 curve:UIViewAnimationCurveEaseInOut];
                
            } else {
                [UIView animateWithDuration:0.4 delay:0 usingSpringWithDamping:0.9 initialSpringVelocity:v.y / 1000 options:UIViewAnimationOptionCurveEaseInOut | UIViewAnimationOptionAllowUserInteraction | UIViewAnimationOptionBeginFromCurrentState animations:^{
                    _scrollView.top = 0;
                    _qyParm_blurBackground.alpha = 1;
                    _qyParm_pager.alpha = 1;
                } completion:^(BOOL finished) {
                    
                }];
            }
            
        } break;
        case UIGestureRecognizerStateCancelled : {
            _scrollView.top = 0;
            _qyParm_blurBackground.alpha = 1;
        }
        default:break;
    }
}

- (void)removeFromSuperview{
    [[UIApplication sharedApplication] setStatusBarHidden:_qyParm_fromNavigationBarHidden withAnimation:UIStatusBarAnimationNone];
    [super removeFromSuperview];
}

@end
