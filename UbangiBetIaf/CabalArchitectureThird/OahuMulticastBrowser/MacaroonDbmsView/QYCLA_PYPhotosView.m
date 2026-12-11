//  代码地址: https://github.com/iphone5solo/QYCLA_PYPhotosView
//  代码地址: http://code4app.com/thread-8612-1-1.html

#import "QYCLA_PYPhotosView.h"
#import "QYCLA_PYPhotoView.h"
#import "QYCLA_PYPhoto.h"
#import "QYCLA_PYPhotoBrowserConst.h"
#import "QYCLA_PYPhotosViewController.h"
#import "QYCLA_PYPhotosReaderController.h"
#import "QYCLA_PYPhotosPreviewController.h"
#import <SDWebImage/SDWebImage.h>
NS_ASSUME_NONNULL_BEGIN
@interface QYCLA_PYPhotosView()




@property (nonatomic, assign) CGSize qyParm_photoSize;




@property (nonatomic, strong) UIButton *qyParm_addImageButton;




@property (nonatomic, assign) CGFloat qyParm_originalX;

@end

static QYCLA_PYPhotosViewController *_handleController;
static NSInteger _photosViewCount;

@implementation QYCLA_PYPhotosView

@dynamic delegate;

- (instancetype)initWithFrame:(CGRect)frame
{
    if (self = [super initWithFrame:frame]) {
        if (!_handleController) _handleController = [[QYCLA_PYPhotosViewController alloc] init];
        _photosViewCount++;
    }
    return self;
}

- (nullable instancetype)initWithCoder:(NSCoder *)aDecoder {
    self = [super initWithCoder:aDecoder];
    if (self) {
        if (!_handleController) _handleController = [[QYCLA_PYPhotosViewController alloc] init];
        _photosViewCount++;
        [self setupBaseConfig];
    }
    return self;
}

- (instancetype)init
{
    if (self = [super init]) {
        [self setupBaseConfig];
    }
    return self;
}

- (void)setupBaseConfig {
    self.qyParm_photoMargin = PYPhotoMargin;
    self.qyParm_photoWidth = PYPhotoWidth;
    self.qyParm_photoHeight = PYPhotoHeight;
    self.qyParm_photosMaxCol = PYPhotosMaxCol;
    self.imagesMaxCountWhenWillCompose = PYImagesMaxCountWhenWillCompose;
    self.showsVerticalScrollIndicator = NO;
    self.showsHorizontalScrollIndicator = NO;
    self.qyParm_autoRotateImage = YES;
    self.qyParm_autoSetPhotoState = YES;
    self.qyParm_pageType = PYPhotosViewPageTypeControll;
    self.qyParm_originalX = 0;
    self.pagingEnabled = NO;
    self.qyParm_autoLayoutWithWeChatSytle = YES;
    self.showDuration = 0.5;
    self.qyParm_hiddenDuration = 0.5;
    self.qyParm_oneImageFullFrame = NO;
    self.qyParm_replaceThumbnailWhenOriginalDownloaded = YES;
}

+ (instancetype)qyParm_photosView
{
    return [[self alloc] init];
}

+ (instancetype)qyParm_photosViewWithThumbnailUrls:(NSArray<NSString *> *)qyParm_thumbnailUrls qyParm_originalUrls:(NSArray<NSString *> *)qyParm_originalUrls
{
    QYCLA_PYPhotosView *qyParm_photosView = [self qyParm_photosView];
    qyParm_photosView.qyParm_thumbnailUrls = qyParm_thumbnailUrls;
    qyParm_photosView.qyParm_originalUrls = qyParm_originalUrls;
    return qyParm_photosView;
}

+ (instancetype)qyParm_photosViewWithImages:(NSMutableArray<UIImage *> *)images
{
    QYCLA_PYPhotosView *qyParm_photosView = [self qyParm_photosView];
    qyParm_photosView.images = images;
    return qyParm_photosView;
}

+ (instancetype)qyParm_photosViewWithThumbnailUrls:(NSArray<NSString *> *)qyParm_thumbnailUrls qyParm_originalUrls:(NSArray<NSString *> *)qyParm_originalUrls qyParm_layoutType:(PYPhotosViewLayoutType)type
{
    QYCLA_PYPhotosView *qyParm_photosView = [self qyParm_photosViewWithThumbnailUrls:qyParm_thumbnailUrls qyParm_originalUrls:qyParm_originalUrls];
    qyParm_photosView.qyParm_layoutType = type;
    return qyParm_photosView;
}

+ (instancetype)qyParm_photosViewWithThumbnailUrls:(NSArray<NSString *> *)qyParm_thumbnailUrls qyParm_originalUrls:(NSArray<NSString *> *)qyParm_originalUrls qyParm_photosMaxCol:(NSInteger)maxCol
{
    QYCLA_PYPhotosView *qyParm_photosView = [self qyParm_photosViewWithThumbnailUrls:qyParm_thumbnailUrls qyParm_originalUrls:qyParm_originalUrls];
    qyParm_photosView.qyParm_photosMaxCol = maxCol;
    return qyParm_photosView;
}

- (void)dealloc
{
    _photosViewCount--;
    if (0 == _photosViewCount) { 
        _handleController = nil;
    }
}


- (nullable UIView *)hitTest:(CGPoint)point withEvent:(nullable UIEvent *)event{
    for (UIView *subView in self.subviews) {
        if (CGRectContainsPoint(subView.frame, point)) { 
            return [super hitTest:point withEvent:event];
        }
    }
    return nil;
}

- (void)setPlaceholderImage:(UIImage *)placeholderImage
{
    _placeholderImage = placeholderImage;
    
    self.qyParm_photos = self.qyParm_photos;
}

- (void)setQyParm_autoLayoutWithWeChatSytle:(BOOL)qyParm_autoLayoutWithWeChatSytle
{
    _qyParm_autoLayoutWithWeChatSytle = qyParm_autoLayoutWithWeChatSytle;
    
    if (self.qyParm_photos.count > 0) {
        self.qyParm_photos = self.qyParm_photos;
    }
}

- (void)setImagesMaxCountWhenWillCompose:(NSInteger)imagesMaxCountWhenWillCompose
{
    _imagesMaxCountWhenWillCompose = imagesMaxCountWhenWillCompose;
    
    self.images = self.images;
}

- (void)setQyParm_layoutType:(PYPhotosViewLayoutType)qyParm_layoutType
{
    _qyParm_layoutType = qyParm_layoutType;
    
    self.qyParm_photosMaxCol = self.qyParm_photosMaxCol > 0 ? self.qyParm_photosMaxCol : PYPhotosMaxCol;
}

- (void)setQyParm_photosMaxCol:(NSInteger)qyParm_photosMaxCol
{
    if (self.qyParm_layoutType == PYPhotosViewLayoutTypeLine) qyParm_photosMaxCol = self.qyParm_photos.count;
    
    _qyParm_photosMaxCol = qyParm_photosMaxCol;
    
    if (self.qyParm_photos.count) { 
        self.qyParm_photos = self.qyParm_photos;
    } else if (self.images.count) { 
        self.images = self.images;
    }
}

- (void)setPhotosUrl
{
    NSInteger maxPhotosCount = self.qyParm_thumbnailUrls.count > self.qyParm_originalUrls.count ? self.qyParm_thumbnailUrls.count : self.qyParm_originalUrls.count;
    NSMutableArray *photosM = [NSMutableArray array];
    for (NSInteger i = 0; i < maxPhotosCount; i++)
    {
        QYCLA_PYPhoto *photo = [[QYCLA_PYPhoto alloc] init];
        photo.qyParm_original_pic = i < self.qyParm_originalUrls.count ? self.qyParm_originalUrls[i] : nil;
        photo.qyParm_thumbnail_pic = i < self.qyParm_thumbnailUrls.count ? self.qyParm_thumbnailUrls[i] : nil;
        [photosM addObject:photo];
    }
    self.qyParm_photos = photosM;
}

- (void)setQyParm_originalUrls:(NSArray<NSString *> *)qyParm_originalUrls
{
    _qyParm_originalUrls = qyParm_originalUrls;
    
    [self setPhotosUrl];
}

- (void)setQyParm_thumbnailUrls:(NSArray<NSString *> *)qyParm_thumbnailUrls
{
    _qyParm_thumbnailUrls = qyParm_thumbnailUrls;
    
    [self setPhotosUrl];
}

- (void)setQyParm_photos:(NSArray<QYCLA_PYPhoto *> *)qyParm_photos
{
    if (self.qyParm_autoSetPhotoState) {
        self.qyParm_photosState = PYPhotosViewStateDidCompose;
    }
    if (self.qyParm_photosState == PYPhotosViewStateWillCompose) {
        if (qyParm_photos.count > self.imagesMaxCountWhenWillCompose) {
            NSRange range = NSMakeRange(0, self.imagesMaxCountWhenWillCompose);
            NSIndexSet *set = [NSIndexSet indexSetWithIndexesInRange:range];
            qyParm_photos = [NSMutableArray arrayWithArray:[qyParm_photos objectsAtIndexes:set]];
        };
        _images = [qyParm_photos mutableCopy]; 
    }
    
    _qyParm_photos = qyParm_photos;
    [self.qyParm_addImageButton removeFromSuperview];
    
    NSInteger photoCount = self.qyParm_photos.count;
    [self.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];
    while (self.subviews.count < photoCount) { 
        QYCLA_PYPhotoView *qyParm_photoView = [[QYCLA_PYPhotoView alloc] init];
        qyParm_photoView.qyParm_photosView = self;
        qyParm_photoView.qyParm_photos = self.qyParm_photos;
        qyParm_photoView.images = self.images; 
        [self addSubview:qyParm_photoView];
    }
    
    for(int i = 0; i < self.subviews.count; i++)
    {
        QYCLA_PYPhotoView *qyParm_photoView = self.subviews[i];
        
#if DEBUG
        NSCAssert(![qyParm_photos isKindOfClass:[QYCLA_PYPhotoView class]], kHMD("The newtt_photoView must be NewTT_PYPhotoView Class"));

#endif
        qyParm_photoView.tag = i;
        qyParm_photoView.qyParm_photos = self.qyParm_photos;
        qyParm_photoView.images = self.images; 
        if (i < photoCount) {
            qyParm_photoView.hidden = NO;
            qyParm_photoView.photo = self.qyParm_photos[i];
        }else{
            qyParm_photoView.hidden = YES;
        }
    }
    
    CGSize size = [self qyParm_sizeWithPhotoCount:self.qyParm_photos.count qyParm_photosState:self.qyParm_photosState];
    self.contentSize = size;
    CGFloat width = size.width + self.qyParm_py_x > PYScreenW ? PYScreenW - self.qyParm_py_x : size.width;
    self.qyParm_py_size = CGSizeMake(width, size.height);
}

- (void)setImages:(NSMutableArray *)images
{
    if (images.count > self.imagesMaxCountWhenWillCompose) {
        NSRange range = NSMakeRange(0, self.imagesMaxCountWhenWillCompose);
        NSIndexSet *set = [NSIndexSet indexSetWithIndexesInRange:range];
        images = [NSMutableArray arrayWithArray:[images objectsAtIndexes:set]];
    };
    
    _images = images;
    
    [self.qyParm_addImageButton removeFromSuperview];
    
    if (self.qyParm_autoSetPhotoState) {
        self.qyParm_photosState = PYPhotosViewStateWillCompose;
    }
    
    NSInteger imageCount = images.count;
    
    [self.subviews makeObjectsPerformSelector:@selector(removeFromSuperview)];
    while (self.subviews.count < imageCount) { 
        QYCLA_PYPhotoView *qyParm_photoView = [[QYCLA_PYPhotoView alloc] init];
        qyParm_photoView.qyParm_photosView = self;
        [self addSubview:qyParm_photoView];
    }
    
    for(int i = 0; i < self.subviews.count; i++)
    {
        QYCLA_PYPhotoView *qyParm_photoView = self.subviews[i];
#if DEBUG
        NSCAssert([qyParm_photoView isKindOfClass:[QYCLA_PYPhotoView class]], kHMD("The newtt_photoView must be NewTT_PYPhotoView Class"));

#endif
        qyParm_photoView.tag = i;
        qyParm_photoView.images = images;
        if (i < imageCount) {
            qyParm_photoView.hidden = NO;
            id image = images[i];
            if ([image isKindOfClass:[UIImage class]]) {
                qyParm_photoView.image = image;
            } else if ([image isKindOfClass:[QYCLA_PYPhoto class]]) {
                qyParm_photoView.photo = (QYCLA_PYPhoto *)image;
            } else if ([image isKindOfClass:[NSString class]]) {
                [qyParm_photoView sd_setImageWithURL:[NSURL URLWithString:image] placeholderImage:PYPlaceholderImage];
            }
        }else{
            qyParm_photoView.hidden = YES;
        }
    }
    
    CGSize size = [self qyParm_sizeWithPhotoCount:self.images.count qyParm_photosState:self.qyParm_photosState];
    self.contentSize = size;
    CGFloat width = size.width + self.qyParm_py_x > PYScreenW ? PYScreenW - self.qyParm_py_x : size.width;
    self.qyParm_py_size = CGSizeMake(width, size.height);
    
    [self layoutSubviews];
}

- (void)setQyParm_photoWidth:(CGFloat)qyParm_photoWidth
{
    _qyParm_photoWidth = qyParm_photoWidth;
    
    if (self.qyParm_photosState == PYPhotosViewStateWillCompose) { 
        self.images = self.images;
    } else if (self.qyParm_photosState == PYPhotosViewStateDidCompose) { 
        self.qyParm_photos = self.qyParm_photos;
    }
    
    [self layoutSubviews];
}

- (void)setQyParm_photoHeight:(CGFloat)qyParm_photoHeight
{
    _qyParm_photoHeight = qyParm_photoHeight;
    
    if (self.qyParm_photosState == PYPhotosViewStateWillCompose) { 
        self.images = self.images;
    } else if (self.qyParm_photosState == PYPhotosViewStateDidCompose) { 
        self.qyParm_photos = self.qyParm_photos;
    }
    
    [self layoutSubviews];
}

- (void)setX:(CGFloat)x
{
    CGRect frame = self.frame;
    frame.origin.x = x;
    self.frame = frame;
    
    self.qyParm_originalX = x;
    CGFloat width = CGRectGetMaxX(self.frame) > PYScreenW ? PYScreenW - self.qyParm_originalX : self.frame.size.width;
    self.qyParm_py_size = CGSizeMake(width, self.qyParm_py_height);
}




- (void)addImageDidClicked
{
    NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
    userInfo[PYAddImageDidClickedNotification] = self.images;
    NSNotification *notifaction = [[NSNotification alloc] initWithName:PYAddImageDidClickedNotification object:nil userInfo:userInfo];
    [[NSNotificationCenter defaultCenter] postNotification:notifaction];
    
    if ([self.delegate respondsToSelector:@selector(qyParm_photosView:didAddImageClickedWithImages:)]) {
        [self.delegate qyParm_photosView:self didAddImageClickedWithImages:self.images];
    }
}




- (UIButton *)qyParm_addImageButton
{
    if (!_qyParm_addImageButton) {
        UIButton *addImage = [[UIButton alloc] init];
        [addImage addTarget:self action:@selector(addImageDidClicked) forControlEvents:UIControlEventTouchUpInside];
        _qyParm_addImageButton = addImage;
    }
    [_qyParm_addImageButton setBackgroundImage:self.qyParm_addImageButtonImage ? self.qyParm_addImageButtonImage : PYAddImage forState:UIControlStateNormal];
    
    return _qyParm_addImageButton;
}




- (void)reloadDataWithImages:(NSMutableArray *)images
{
    [self setImages:images];
}




- (void)qyParm_refreshContentSizeWithPhotoCount:(NSInteger)photoCount {
    CGSize size = [self qyParm_sizeWithPhotoCount:photoCount qyParm_photosState:self.qyParm_photosState];
    self.contentSize = size;
    CGFloat width = size.width + self.qyParm_py_x > PYScreenW ? PYScreenW - self.qyParm_py_x : size.width;
    self.qyParm_py_size = CGSizeMake(width, size.height);
    
    [self layoutSubviews];
}




- (CGSize)qyParm_sizeWithPhotoCount:(NSInteger)count qyParm_photosState:(NSInteger)state
{
    NSInteger maxCount = 0; 
    NSInteger cols = 0; 
    NSInteger rows = 0; 
    CGFloat photosViewW = 0;
    CGFloat photosViewH = 0;
    maxCount = self.qyParm_photosMaxCol > 0 ? self.qyParm_photosMaxCol : 1;
    if (state == PYPhotosViewStateDidCompose) { 
        if (self.qyParm_photos.count > 0 && self.qyParm_layoutType == PYPhotosViewLayoutTypeFlow && self.qyParm_autoLayoutWithWeChatSytle) {
           maxCount = count == 4 ? 2 : maxCount;
        }
    } else if (state == PYPhotosViewStateWillCompose){ 
        if (count < self.imagesMaxCountWhenWillCompose) count ++;
    }
    if (count == 1 && self.qyParm_oneImageFullFrame && !CGSizeEqualToSize(self.bounds.size, CGSizeMake(self.qyParm_photoMargin, self.qyParm_photoMargin))) {
        return self.bounds.size;
    }
    cols = (count >= maxCount) ? maxCount : count;
    rows = (count + maxCount - 1) / maxCount;
    
    photosViewW = cols * self.qyParm_photoWidth + (cols - 1) * self.qyParm_photoMargin;
    photosViewH = rows * self.qyParm_photoHeight + (rows - 1) * self.qyParm_photoMargin;
    
    return CGSizeMake(photosViewW, photosViewH);
}

- (void)layoutSubviews
{
    [super layoutSubviews];
    
    self.contentInset = UIEdgeInsetsZero;
    NSInteger photosCount = self.qyParm_photosState == PYPhotosViewStateDidCompose ?  self.qyParm_photos.count : self.images.count;
    
    NSInteger maxCol = self.qyParm_photosMaxCol;
    
    if (self.qyParm_photos.count == 4 && self.qyParm_layoutType == PYPhotosViewLayoutTypeFlow && self.qyParm_photosState == PYPhotosViewStateDidCompose && self.qyParm_autoLayoutWithWeChatSytle) {
        maxCol = 2;
    }
    if (self.qyParm_photos.count == 1 && self.qyParm_oneImageFullFrame) {
        QYCLA_PYPhotoView *qyParm_photoView = self.subviews[0];
        qyParm_photoView.frame = self.bounds;
        self.contentSize = self.bounds.size;
        return;
    }
    for (int i = 0; i < photosCount; i++) {
        QYCLA_PYPhotoView *qyParm_photoView = self.subviews[i];
        NSInteger col = i % maxCol;
        NSInteger row = i / maxCol;
        
        qyParm_photoView.qyParm_py_y = row * (self.qyParm_photoHeight + self.qyParm_photoMargin);
        qyParm_photoView.qyParm_py_x = col * (self.qyParm_photoWidth + self.qyParm_photoMargin);
        qyParm_photoView.qyParm_py_width = self.qyParm_photoWidth;
        qyParm_photoView.qyParm_py_height = self.qyParm_photoHeight;
    }
    if (self.images.count < self.imagesMaxCountWhenWillCompose && self.qyParm_photosState == PYPhotosViewStateWillCompose) {
        [self addSubview:self.qyParm_addImageButton];
        self.qyParm_addImageButton.qyParm_py_y = (self.images.count / maxCol) * (self.qyParm_photoHeight + self.qyParm_photoMargin);
        self.qyParm_addImageButton.qyParm_py_x = (self.images.count % maxCol) * (self.qyParm_photoWidth + self.qyParm_photoMargin);
        self.qyParm_addImageButton.qyParm_py_width = self.qyParm_photoWidth;
        self.qyParm_addImageButton.qyParm_py_height = self.qyParm_photoHeight;
        if (self.images.count == 0) { 
            self.qyParm_py_size = self.qyParm_addImageButton.qyParm_py_size;
        }
    }
}

@end
NS_ASSUME_NONNULL_END
