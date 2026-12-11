//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "QYCLA_PYPhotoView.h"
#import <SDWebImage/SDWebImage.h>
#import "QYCLA_PYPhoto.h"
#import "QYCLA_PYPhotosView.h"
#import "QYCLA_PYPhotoBrowserConst.h"
#import "QYCLA_PYPhotosReaderController.h"
#import "QYCLA_PYPhotoCell.h"
#import "QYCLA_PYProgressView.h"
#import "MBProgressHUD+NewTT_PYExtension.h"
#import "QYCLA_PYPhotoBrowseView.h"

#define PYPhotoCellW (_qyParm_photoCell.qyParm_py_width > 0 ? _qyParm_photoCell.qyParm_py_width : PYScreenW)
#define PYPhotoCellH (_qyParm_photoCell.qyParm_py_height > 0 ? _qyParm_photoCell.qyParm_py_height : PYScreenH)

#define PYHorizontal (ABS(_rotation) < 0.01 || ABS(_rotation - M_PI) < 0.01 || ABS(_rotation - M_PI * 2) < 0.01)

#define PYVertical (ABS(_rotation - M_PI_2) < 0.01 || ABS(_rotation - M_PI_2 * 3) < 0.01)

@interface QYCLA_PYPhotoView ()<UIActionSheetDelegate, UIGestureRecognizerDelegate>



@property (nonatomic, weak) UIGestureRecognizer *qyParm_singleTap;




@property (nonatomic, weak) UIGestureRecognizer *qyParm_photoCellSingleTap;




@property (nonatomic, assign) CGPoint scrollViewAnchorPoint;



@property (nonatomic, assign) CGPoint qyParm_photoCellAnchorPoint;




@property (nonatomic, strong) NSURL *qyParm_lastUrl;



@property (nonatomic, assign) CGFloat rotation;




@property (nonatomic, assign) UIGestureRecognizerState state;




@property (nonatomic, weak) UIImageView *qyParm_deleteImageView;

@end

@implementation QYCLA_PYPhotoView

- (instancetype)init
{
    if (self = [super init]) {
        self.userInteractionEnabled = YES;

        UITapGestureRecognizer *qyParm_singleTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(imageDidClicked:)];
        [self addGestureRecognizer:qyParm_singleTap];
        self.qyParm_singleTap = qyParm_singleTap;

        NSNotificationCenter *center = [NSNotificationCenter defaultCenter];
        [center addObserver:self selector:@selector(collectionViewDidScroll:) name:PYCollectionViewDidScrollNotification object:nil];

        QYCLA_PYProgressView *progressView = [[QYCLA_PYProgressView alloc] init];
        progressView.qyParm_py_size = CGSizeMake(100, 100);
        progressView.hidden = YES;
        [self addSubview:progressView];
        self.progressView = progressView;

        UIImageView *qyParm_loadFailureView = [[UIImageView alloc] initWithFrame:progressView.frame];
        qyParm_loadFailureView.image = PYLoadFailureImage;
        qyParm_loadFailureView.hidden = YES;
        [self addSubview:qyParm_loadFailureView];
        self.qyParm_loadFailureView = qyParm_loadFailureView;

        self.scrollViewAnchorPoint = self.layer.anchorPoint;

        self.scale = 1.0;
        self.rotation = 0.0;

        UIImageView *qyParm_deleteImageView = [[UIImageView alloc] init];
        [qyParm_deleteImageView setImage:PYDeleteImage];
        qyParm_deleteImageView.qyParm_py_size = CGSizeMake(15, 15);
        qyParm_deleteImageView.backgroundColor = [UIColor colorWithRed:0 green:0 blue:0 alpha:0.5];
        qyParm_deleteImageView.userInteractionEnabled = YES;
        [qyParm_deleteImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_deleteImage)]];
        qyParm_deleteImageView.hidden = YES;
        [self addSubview:qyParm_deleteImageView];
        self.qyParm_deleteImageView = qyParm_deleteImageView;
        self.autoresizingMask = UIViewAutoresizingNone;
        self.image = PYPlaceholderImage;
    }
    return self;
}

- (void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)setScrollViewAnchorPoint:(CGPoint)scrollViewAnchorPoint
{
    if (scrollViewAnchorPoint.x < 0.01 || scrollViewAnchorPoint.y < 0.01) return;
    _scrollViewAnchorPoint = scrollViewAnchorPoint;
}

- (void)setTransform:(CGAffineTransform)transform
{
    [super setTransform:transform];
    if (self.isRotationGesture) return;

    self.qyParm_py_origin = CGPointZero;
    UIScrollView *qyParm_contentScrollView = self.qyParm_photoCell.qyParm_contentScrollView;
    qyParm_contentScrollView.qyParm_py_height = self.qyParm_py_height < PYPhotoCellH ? self.qyParm_py_height : PYPhotoCellH;
    qyParm_contentScrollView.qyParm_py_width = self.qyParm_py_width < PYPhotoCellW ? self.qyParm_py_width : PYPhotoCellW;
    qyParm_contentScrollView.contentSize = self.qyParm_py_size;
    CGFloat offsetX = qyParm_contentScrollView.contentSize.width * self.scrollViewAnchorPoint.x - qyParm_contentScrollView.qyParm_py_width * self.qyParm_photoCellAnchorPoint.x;
    CGFloat offsetY = qyParm_contentScrollView.contentSize.height * self.scrollViewAnchorPoint.y - qyParm_contentScrollView.qyParm_py_height * self.qyParm_photoCellAnchorPoint.y;

    if (ABS(offsetX) + qyParm_contentScrollView.qyParm_py_width > qyParm_contentScrollView.contentSize.width) { 
        offsetX = offsetX > 0 ? qyParm_contentScrollView.contentSize.width - qyParm_contentScrollView.qyParm_py_width : qyParm_contentScrollView.qyParm_py_width - qyParm_contentScrollView.contentSize.width;
    }
    if (ABS(offsetY) + qyParm_contentScrollView.qyParm_py_height > qyParm_contentScrollView.contentSize.height) {  
        offsetY = offsetY > 0 ? qyParm_contentScrollView.contentSize.height - qyParm_contentScrollView.qyParm_py_height :
        qyParm_contentScrollView.qyParm_py_height - qyParm_contentScrollView.contentSize.height;
    }
    offsetX = offsetX < 0 ? 0 : offsetX;
    offsetY = offsetY < 0 ? 0 : offsetY;
    qyParm_contentScrollView.contentOffset = CGPointMake(offsetX, offsetY);
    qyParm_contentScrollView.center = CGPointMake(PYPhotoCellW * 0.5, PYPhotoCellH * 0.5);
}

- (void)addGestureRecognizers
{
    UITapGestureRecognizer *qyParm_doubleTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(imageDidDoubleClicked:)];
    [qyParm_doubleTap setNumberOfTapsRequired:2];
    [self.qyParm_photoCell addGestureRecognizer:qyParm_doubleTap];

    [self.qyParm_photoCellSingleTap requireGestureRecognizerToFail:qyParm_doubleTap];

    UILongPressGestureRecognizer *longPress = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(imageDidLongPress:)];
    [self.qyParm_photoCell addGestureRecognizer:longPress];

    UIPinchGestureRecognizer *pinch = [[UIPinchGestureRecognizer alloc] initWithTarget:self action:@selector(imageDidPinch:)];
    [self.qyParm_photoCell addGestureRecognizer:pinch];
    UIRotationGestureRecognizer *qyParm_rotation = [[UIRotationGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_photoDidRotation:)];
    [self.qyParm_photoCell addGestureRecognizer:qyParm_rotation];

    if (self.qyParm_isBig) { 
        UITapGestureRecognizer *qyParm_doubleTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(imageDidDoubleClicked:)];
        [qyParm_doubleTap setNumberOfTapsRequired:2];
        [self addGestureRecognizer:qyParm_doubleTap];
        [self.qyParm_singleTap requireGestureRecognizerToFail:qyParm_doubleTap];
    }
}

- (void)removeGestureRecognizers
{
    for (UIGestureRecognizer *gr in self.qyParm_photoCell.gestureRecognizers) {
        if (!([gr isKindOfClass:[UITapGestureRecognizer class]] && ((UITapGestureRecognizer *)gr).numberOfTapsRequired == 1)) { 
            [self.qyParm_photoCell removeGestureRecognizer:gr];
        }
    }
    for (UIGestureRecognizer *gr in self.gestureRecognizers) {
        if ([gr isKindOfClass:[UITapGestureRecognizer class]] && ((UITapGestureRecognizer *)gr).numberOfTapsRequired == 2) { 
            [self removeGestureRecognizer:gr];
        }
    }
}

- (void)setQyParm_photoCell:(QYCLA_PYPhotoCell *)qyParm_photoCell
{
    _qyParm_photoCell = qyParm_photoCell;

    UITapGestureRecognizer *qyParm_singleTap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(imageDidClicked:)];
    [qyParm_photoCell addGestureRecognizer:qyParm_singleTap];
    self.qyParm_photoCellSingleTap = qyParm_singleTap;
}

- (void)setImage:(UIImage *)image
{
    if (!image) return;
    CGFloat height = PYPhotoCellW * image.size.height / image.size.width;
    self.contentMode = UIViewContentModeScaleAspectFill;
    self.clipsToBounds = YES;
    if (height > PYPhotoCellH) { 
        if (self.qyParm_isBig) { 
            self.qyParm_py_size = CGSizeMake(PYPhotoCellW, PYPhotoCellW * image.size.height / image.size.width);
        } else {
            self.qyParm_py_size = CGSizeMake(PYPhotoCellW, PYPhotoCellH);
            UIGraphicsBeginImageContextWithOptions(self.qyParm_py_size,YES, 0.0);
            CGFloat width = self.qyParm_py_width;
            CGFloat height = width * image.size.height / image.size.width;
            [image drawInRect:CGRectMake(0, 0, width, height)];
            image = UIGraphicsGetImageFromCurrentImageContext();
            UIGraphicsEndImageContext();
        }
    }
    [super setImage:image];

    CGFloat width = PYPhotoCellW;
    qyParm_originalSize = self.image.size;
    if (PYPhotoCellW > PYPhotoCellH) { 
        if (qyParm_originalSize.width > qyParm_originalSize.height * 2) { 
            width = PYPhotoCellW;
            height = width * qyParm_originalSize.height / qyParm_originalSize.width;
        } else {
            height = PYPhotoCellH;
            width = height * qyParm_originalSize.width / qyParm_originalSize.height;
        }
    }
    self.qyParm_py_size = self.qyParm_isBig ? CGSizeMake(width, height) : self.image.size;
    self.qyParm_photoCell.qyParm_contentScrollView.qyParm_py_height = self.qyParm_py_height < PYPhotoCellH ? self.qyParm_py_height : PYPhotoCellH;
    self.qyParm_photoCell.qyParm_contentScrollView.qyParm_py_width = self.qyParm_py_width < PYPhotoCellW ? self.qyParm_py_width : PYPhotoCellW;
    self.qyParm_photoCell.qyParm_contentScrollView.center = CGPointMake(PYPhotoCellW * 0.5, PYPhotoCellH * 0.5);
    self.qyParm_photoCell.qyParm_contentScrollView.contentSize = self.qyParm_py_size;

    self.progressView.center = CGPointMake(self.qyParm_py_width * 0.5, self.qyParm_py_height * 0.5);

    [self setNeedsLayout];
}

static CGSize qyParm_originalSize;

- (void)qyParm_photoDidRotation:(UIRotationGestureRecognizer *)qyParm_rotation
{
    self.state = qyParm_rotation.state;
    self.qyParm_rotationGesture = YES;

    UIScrollView *qyParm_contentScrollView = self.qyParm_photoCell.qyParm_contentScrollView;
    qyParm_contentScrollView.contentOffset = CGPointZero;
    qyParm_contentScrollView.contentInset = UIEdgeInsetsZero;
    qyParm_contentScrollView.frame = CGRectMake(0, 0, PYPhotoCellW, PYPhotoCellH);
    self.center = CGPointMake(PYPhotoCellW * 0.5, PYPhotoCellH * 0.5);

    self.transform = CGAffineTransformRotate(self.transform, qyParm_rotation.rotation);

    if (qyParm_rotation.state == UIGestureRecognizerStateEnded
        || qyParm_rotation.state == UIGestureRecognizerStateFailed
        || qyParm_rotation.state == UIGestureRecognizerStateCancelled) { 

        CGAffineTransform temp = CGAffineTransformScale(self.transform, 1 / self.scale, 1 / self.scale);

        qyParm_originalSize = self.photo.qyParm_originalSize;
        CGFloat angle = acosf(temp.a);
        if (ABS(asinf(self.transform.b) + M_PI_2) < 0.01) { 
            angle += M_PI;
        }
        CGFloat factor = ((int)(temp.b + 0.5)) == 1 ? 1 : -1;
        __block CGFloat width = 0;
        __block CGFloat height = 0;
        if (qyParm_originalSize.width > qyParm_originalSize.height * 2 || PYPhotoCellW > PYPhotoCellH) { 
            height = PYPhotoCellH;
            width = height * qyParm_originalSize.height / qyParm_originalSize.width;
        } else { 
            height = PYPhotoCellW * qyParm_originalSize.width / qyParm_originalSize.height;
            width = PYPhotoCellW;
        }

        if (angle < M_PI_4 || angle > M_PI * 7 / 4) { 
            angle = 0;
        } else if (angle < M_PI * 3 / 4) { 
            angle = M_PI_2;
        } else if (angle < M_PI * 5 / 4) { 
            angle = M_PI;
        } else if (angle < M_PI * 7 / 4) { 
            angle = M_PI_2 * 3 ;
        }

        [UIView animateWithDuration:0.25 delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{
            self.transform = CGAffineTransformMakeRotation(angle * factor);
            self.rotation = acosf(self.transform.a);
            if (ABS(asinf(self.transform.b) + M_PI_2) < 0.01) { 
                self.rotation += M_PI;
            }
            if (PYHorizontal) { 
                height = qyParm_originalSize.height;
                width = qyParm_originalSize.width;
            }

            self.photo.qyParm_verticalWidth = width > PYPhotoCellW ? PYPhotoCellW : width;
            self.qyParm_py_origin = CGPointZero;
            self.qyParm_py_size = CGSizeMake(width, height);
            qyParm_contentScrollView.qyParm_py_size = CGSizeMake(self.qyParm_py_width > PYPhotoCellW ? PYPhotoCellW : self.qyParm_py_width, self.qyParm_py_height > PYPhotoCellH ? PYPhotoCellH : self.qyParm_py_height);
            qyParm_contentScrollView.contentSize = self.qyParm_py_size;
            qyParm_contentScrollView.center = CGPointMake(PYPhotoCellW * 0.5, PYPhotoCellH * 0.5);
            qyParm_contentScrollView.contentOffset = CGPointZero;
        } completion:^(BOOL finished) {
            self.qyParm_rotationGesture = NO;
        }];
    }
    qyParm_rotation.rotation = 0;
}

- (void)imageDidPinch:(UIPinchGestureRecognizer *)pinch
{
    if (pinch.numberOfTouches < 2) { 
        [pinch setCancelsTouchesInView:YES];
        [pinch setValue:@(UIGestureRecognizerStateEnded) forKeyPath:kHMD("state")];


    }

    if (pinch.state == UIGestureRecognizerStateChanged) {
        self.scrollViewAnchorPoint = [self setAnchorPointBaseOnGestureRecognizer:pinch];
        CGFloat scaleFactor = 1.0;
        if (self.qyParm_py_width > PYPhotoCellW * PYPreviewPhotoMaxScale && pinch.scale > 1.0) {
            scaleFactor =  (1 + 0.01 * pinch.scale) /  pinch.scale;
        }
        self.state = pinch.state;
        self.qyParm_rotationGesture = NO;
        self.transform = CGAffineTransformScale(self.transform, pinch.scale * scaleFactor, pinch.scale * scaleFactor);
        pinch.scale = 1;
    }

    if (pinch.state == UIGestureRecognizerStateEnded
        || pinch.state == UIGestureRecognizerStateFailed
        || pinch.state == UIGestureRecognizerStateCancelled) { 
        CGFloat scale = 1;
        if (PYHorizontal) { 
            if (self.qyParm_py_width <= self.photo.qyParm_verticalWidth) { 
                scale = self.photo.qyParm_verticalWidth / self.qyParm_py_width;
            } else if (self.qyParm_py_width > self.photo.qyParm_verticalWidth * PYPreviewPhotoMaxScale) { 
                scale = self.photo.qyParm_verticalWidth * PYPreviewPhotoMaxScale / self.qyParm_py_width;
            }
        } else if (PYVertical) { 
            if (qyParm_originalSize.width > qyParm_originalSize.height * 2) { 
                if (self.qyParm_py_height < PYPhotoCellH) { 
                    scale = PYPhotoCellH / self.qyParm_py_height;
                } else if (self.qyParm_py_height > PYPhotoCellH * PYPreviewPhotoMaxScale) { 
                    scale = PYPhotoCellH * PYPreviewPhotoMaxScale / self.qyParm_py_height;
                }
            } else { 
                if (self.qyParm_py_width < self.photo.qyParm_verticalWidth) { 
                    scale = self.photo.qyParm_verticalWidth / self.qyParm_py_width;
                } else if (self.qyParm_py_width > self.photo.qyParm_verticalWidth * PYPreviewPhotoMaxScale) { 
                    scale = self.photo.qyParm_verticalWidth * PYPreviewPhotoMaxScale / self.qyParm_py_width;
                }
            }
        }

        [UIView animateWithDuration:0.25  delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{
            self.transform = CGAffineTransformScale(self.transform, scale, scale);
        } completion:^(BOOL finished) {
            self.scale = self.qyParm_py_width / self.photo.qyParm_verticalWidth;
        }];
    }
}

- (void)imageDidLongPress:(UITapGestureRecognizer *)longPress
{
    if (longPress.state == UIGestureRecognizerStateBegan) {  
        if ([self.delegate respondsToSelector:@selector(qyParm_didLongPress:)])
        {
            [self.delegate qyParm_didLongPress:self];
            QYCLA_PYPhotoBrowseView *browseView = (QYCLA_PYPhotoBrowseView *)self.delegate;
            if([browseView.delegate respondsToSelector:@selector(qyParm_photoBrowseView:didLongPressImage:index:)]) return;
        }

        UIActionSheet *sheet = [[UIActionSheet alloc] initWithTitle:nil delegate:self cancelButtonTitle:@"取消" destructiveButtonTitle:nil otherButtonTitles:@"保存到相册", nil];
        sheet.delegate = self;
        [sheet showInView:self.window];
    }
}

- (void)imageDidDoubleClicked:(UITapGestureRecognizer *)qyParm_singleTap
{
    self.scrollViewAnchorPoint = [self setAnchorPointBaseOnGestureRecognizer:qyParm_singleTap];
    CGFloat scale = PYPreviewPhotoMaxScale;
    if ((self.qyParm_py_width - self.photo.qyParm_verticalWidth) > 0.01) scale = self.photo.qyParm_verticalWidth / self.qyParm_py_width;

    [UIView animateWithDuration:0.25  delay:0 options:UIViewAnimationOptionCurveEaseIn animations:^{
        self.transform = CGAffineTransformScale(self.transform, scale, scale);
    } completion:^(BOOL finished) {
        self.scale = self.qyParm_py_width / self.photo.qyParm_verticalWidth;
    }];
}

- (void)imageDidClicked:(UITapGestureRecognizer *)sender
{
    if ([self.delegate respondsToSelector:@selector(qyParm_didSingleClick:)]) { 
        [self.delegate qyParm_didSingleClick:self];
        return;
    }

    NSNotificationCenter *center = [NSNotificationCenter defaultCenter];
    NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
    if (self.qyParm_photosView.qyParm_photosState == PYPhotosViewStateDidCompose) { 
        if (!self.qyParm_isBig) { 
            for (QYCLA_PYPhotoView *qyParm_photoView in self.qyParm_photosView.subviews) {
                qyParm_photoView.qyParm_orignalFrame = qyParm_photoView.frame;
            }
            userInfo[PYBigImageDidClikedNotification] = self;
            NSNotification *notification = [[NSNotification alloc] initWithName:PYBigImageDidClikedNotification object:self.qyParm_photosView userInfo:userInfo];
            [center postNotification:notification];
        } else { 
            self.qyParm_loadFailureView.hidden = YES;
            self.progressView.hidden = YES;
            [self.progressView removeFromSuperview];
            userInfo[PYSmallgImageDidClikedNotification] = self;
            NSNotification *notification = [[NSNotification alloc] initWithName:PYSmallgImageDidClikedNotification object:self.qyParm_photosView userInfo:userInfo];
            [center postNotification:notification];
        }
    } else if (self.qyParm_photosView.qyParm_photosState == PYPhotosViewStateWillCompose) { 
        if (self.qyParm_isPreview) { 
            NSNotification *notifaction = [[NSNotification alloc] initWithName:PYChangeNavgationBarStateNotification object:self.qyParm_photosView userInfo:userInfo];
            [center postNotification:notifaction];
        } else { 
            userInfo[PYPreviewImagesDidChangedNotification] = self;
            NSNotification *notifaction = [[NSNotification alloc] initWithName:PYPreviewImagesDidChangedNotification object:self.qyParm_photosView userInfo:userInfo];
            [center postNotification:notifaction];
        }
    }
}

- (void)setPhoto:(QYCLA_PYPhoto *)photo
{
    _photo = photo;

    self.progressView.hidden = YES;
    [self removeGestureRecognizers];

    [self.progressView qyParm_setProgress:photo.progress animated:NO];

    if (photo.qyParm_originalImage) {
        self.image = photo.qyParm_originalImage;
        [self addGestureRecognizers];
        return;
    }

    NSString *urlStr = photo.qyParm_thumbnail_pic ? photo.qyParm_thumbnail_pic : photo.qyParm_original_pic;
    UIImage *placeholdeerImage = PYPlaceholderImage;
    if (self.qyParm_isBig) { 
        placeholdeerImage = self.photo.qyParm_thumbnailImage ? self.photo.qyParm_thumbnailImage : PYPlaceholderImage;
        urlStr = photo.qyParm_original_pic ? photo.qyParm_original_pic : photo.qyParm_thumbnail_pic;
    } else {
        if (self.photo.qyParm_originalImage) { 
            urlStr = photo.qyParm_original_pic ? photo.qyParm_original_pic : photo.qyParm_thumbnail_pic;
        }
    }

    NSURL *url = [NSURL URLWithString:urlStr];
    [self sd_setImageWithURL:url placeholderImage:placeholdeerImage options:0 progress:^(NSInteger receivedSize, NSInteger expectedSize, NSURL * _Nullable targetURL) {
        if (self.qyParm_isBig) {
            NSString *imageUrl = [targetURL absoluteString];
            for (QYCLA_PYPhoto *photo in self.qyParm_photosView.qyParm_photos) {
                if ([imageUrl isEqualToString:photo.qyParm_original_pic] || (!photo.qyParm_original_pic &&
                                                                      [imageUrl isEqualToString:photo.qyParm_thumbnail_pic])) { 
                    CGFloat progress = 1.0 * receivedSize / expectedSize;
                    if (progress >= photo.progress) { 
                        photo.progress = progress;
                    }
                }
            }
            if ([imageUrl isEqualToString:self.photo.qyParm_original_pic] || (!self.photo.qyParm_original_pic &&
                                                                       [imageUrl isEqualToString:self.photo.qyParm_thumbnail_pic])) { 
                self.progressView.hidden = NO;
                [self.progressView qyParm_setProgress:self.photo.progress animated:YES];
            }
        }
    } completed:^(UIImage * _Nullable image, NSError * _Nullable error, SDImageCacheType cacheType, NSURL * _Nullable imageURL) {
        self.progressView.hidden = YES;
        if (image && ([[imageURL absoluteString] isEqualToString:self.photo.qyParm_thumbnail_pic] ||
                      [[imageURL absoluteString] isEqualToString:self.photo.qyParm_original_pic])) { 
            [self addGestureRecognizers];
            self.photo.qyParm_originalSize = CGSizeMake(self.qyParm_py_width, self.qyParm_py_width * image.size.height / image.size.width);
            self.photo.qyParm_verticalWidth = self.photo.qyParm_originalSize.width;

            if (!self.qyParm_isBig) {
                self.photo.qyParm_thumbnailImage = image;
            } else {
                self.photo.qyParm_originalImage = image;
                self.photo.progress = 1.0;
            }
        }
        self.qyParm_loadFailureView.hidden = !self.qyParm_isBig || image;
    }];
}

- (void)setImages:(NSMutableArray<UIImage *> *)images
{
    _images = images;

    self.qyParm_deleteImageView.hidden = images.count == 0;
}

- (void)qyParm_deleteImage
{
    [self.images removeObjectAtIndex:self.tag];
    self.qyParm_photosView.images = self.images;
    
    if ([self.qyParm_photosView.delegate respondsToSelector:@selector(qyParm_photosView:didDeleteImageIndex:)]) {
        [self.qyParm_photosView.delegate qyParm_photosView:self.qyParm_photosView didDeleteImageIndex:self.tag];
    }
}

- (void)layoutSubviews
{
    [super layoutSubviews];

    if ((PYVertical && PYPhotoCellH > PYPhotoCellW) || (PYHorizontal && PYPhotoCellW > PYPhotoCellH) || !CGAffineTransformEqualToTransform(self.transform, CGAffineTransformIdentity)) return;
    CGFloat width = PYScreenW;
    CGFloat height = width * self.image.size.height / self.image.size.width;
    if (self.qyParm_isBig || self.qyParm_isPreview) { 
        if (height > PYScreenH) { 
            UIScrollView *qyParm_contentScrollView = self.qyParm_photoCell.qyParm_contentScrollView;
            qyParm_contentScrollView.scrollEnabled = YES;
            qyParm_contentScrollView.contentSize = PYPhotoCellW > PYPhotoCellH ? CGSizeMake(height, width) : CGSizeMake(width, height);
            qyParm_contentScrollView.qyParm_py_size = CGSizeMake(PYPhotoCellW, PYPhotoCellH);
            qyParm_contentScrollView.center = CGPointMake(PYPhotoCellW * 0.5, PYPhotoCellH * 0.5);
        } else {
            self.qyParm_photoCell.qyParm_contentScrollView.contentSize = self.qyParm_py_size;
        }
    }

    self.qyParm_deleteImageView.qyParm_py_x = self.qyParm_py_width - self.qyParm_deleteImageView.qyParm_py_width;
    self.progressView.center = CGPointMake(self.qyParm_py_width * 0.5, self.qyParm_py_height * 0.5);
    self.qyParm_loadFailureView.center = self.progressView.center;
}

- (void)collectionViewDidScroll:(NSNotification *)noti
{
    NSDictionary *info = noti.userInfo;
    UIScrollView *scrollView = info[PYCollectionViewDidScrollNotification];

    if (!CGAffineTransformEqualToTransform(self.transform, CGAffineTransformIdentity) && ((self.qyParm_photoCell.qyParm_py_x >= scrollView.contentOffset.x + scrollView.qyParm_py_width) || (CGRectGetMaxX(self.qyParm_photoCell.frame) < scrollView.contentOffset.x)) && (self.qyParm_py_width >= PYPhotoCellW || self.qyParm_photoCell.qyParm_contentScrollView.transform.a)) { 
        [self.progressView qyParm_setProgress:0.0 animated:NO];
        self.rotation = 0.0;
        self.scale = 1.0;
        self.transform = CGAffineTransformIdentity;
        self.qyParm_py_height = PYPhotoCellW * self.qyParm_py_height / self.qyParm_py_width;
        self.qyParm_py_width = PYPhotoCellW;
        UIScrollView *qyParm_contentScrollView = self.qyParm_photoCell.qyParm_contentScrollView;
        qyParm_contentScrollView.contentSize = self.qyParm_py_size;
        qyParm_contentScrollView.qyParm_py_size = self.qyParm_py_size;
        qyParm_contentScrollView.contentOffset = CGPointZero;
        qyParm_contentScrollView.contentInset = UIEdgeInsetsZero;
        qyParm_contentScrollView.qyParm_py_x = 0;
        qyParm_contentScrollView.qyParm_py_y = (PYRealyScreenH - qyParm_contentScrollView.qyParm_py_height) * 0.5;
        qyParm_contentScrollView.transform = CGAffineTransformIdentity;
    }
}





- (CGPoint)setAnchorPointBaseOnGestureRecognizer:(UIGestureRecognizer *)gr
{
    if (!gr) return CGPointMake(0.5, 0.5);

    CGPoint anchorPoint; 
    CGPoint cellAnchorPoint; 
    UIScrollView *scrollView = (UIScrollView *)[self superview];
    if ([gr isKindOfClass:[UIPinchGestureRecognizer class]]) { 
        if (gr.numberOfTouches == 2) {
            CGPoint point1 = [gr locationOfTouch:0 inView:scrollView];
            CGPoint point2 = [gr locationOfTouch:1 inView:scrollView];
            anchorPoint.x = (point1.x + point2.x) / 2.0 / scrollView.contentSize.width;
            anchorPoint.y = (point1.y + point2.y) / 2.0 / scrollView.contentSize.height;
            CGPoint screenPoint1 = [gr locationOfTouch:0 inView:gr.view];
            CGPoint screenPoint2 = [gr locationOfTouch:1 inView:gr.view];
            cellAnchorPoint.x = (screenPoint1.x + screenPoint2.x) / 2.0 / gr.view.qyParm_py_width;
            cellAnchorPoint.y = (screenPoint1.y + screenPoint2.y) / 2.0 / gr.view.qyParm_py_height;
        }
    } else if ([gr isKindOfClass:[UITapGestureRecognizer class]]) { 
        CGPoint scrollViewPoint = [gr locationOfTouch:0 inView:scrollView];
        anchorPoint.x = scrollViewPoint.x / scrollView.contentSize.width;
        anchorPoint.y = scrollViewPoint.y / scrollView.contentSize.height;
        CGPoint photoCellPoint = [gr locationOfTouch:0 inView:gr.view];
        cellAnchorPoint.x = photoCellPoint.x / gr.view.qyParm_py_width;
        cellAnchorPoint.y = photoCellPoint.y / gr.view.qyParm_py_height;
    };
    self.qyParm_photoCellAnchorPoint = cellAnchorPoint;
    return anchorPoint;
}


- (void)qyParm_actionSheet:(UIActionSheet *)qyParm_actionSheet clickedButtonAtIndex:(NSInteger)buttonIndex
{
    if (buttonIndex == 0) {
        kLog(@"保存到相册");
        UIImageWriteToSavedPhotosAlbum(self.image, self, @selector(image: didFinishSavingWithError: contextInfo:), nil);
    } else if (buttonIndex == 2) {
        kLog(@"取消");
    }
}

- (void)image:(UIImage *)image didFinishSavingWithError:(NSError *)error contextInfo:(void *)contextInfo
{
    error ? [QYCLA_MBProgressHUD qyParm_showError:@"保存失败" toView:nil] : [QYCLA_MBProgressHUD qyParm_showSuccess:@"保存成功" toView:nil];
}

@end
