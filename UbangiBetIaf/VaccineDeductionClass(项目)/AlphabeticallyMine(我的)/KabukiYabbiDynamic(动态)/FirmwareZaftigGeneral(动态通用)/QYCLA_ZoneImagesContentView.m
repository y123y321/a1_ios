#define TOTAL_IMAGE_COUNT 9
#import "QYCLA_ZoneImagesContentView.h"
#import "HNZoneModel.h"
#import "QYCLA_YYPhotoGroupView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_ZoneImagesContentView ()<UIGestureRecognizerDelegate>
@property (nonatomic, strong) HNZoneModel *qyParm_zoneModel;
@end

@implementation QYCLA_ZoneImagesContentView

- (instancetype)init {
    
    if (self = [super init]) {
        self.hidden = YES;
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    for (NSInteger i = 0; i < TOTAL_IMAGE_COUNT; i++) {
        
        UIImageView *imageView = [[UIImageView alloc] init];
        imageView.contentMode = UIViewContentModeScaleAspectFill;
        imageView.hidden = YES;
        imageView.tag = i;
        imageView.layer.cornerRadius = kScaleWidth(6);
        imageView.clipsToBounds = YES;
        imageView.userInteractionEnabled = YES;
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(imageTap:)];
        tap.delegate = self;
        [tap setDelaysTouchesBegan:YES];
        [imageView addGestureRecognizer:tap];
        
        
        UITapGestureRecognizer *tap2 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(imageTap:)];
        tap2.delegate = self;
        tap2.numberOfTapsRequired = 2;
        [tap requireGestureRecognizerToFail: tap2];
        [imageView addGestureRecognizer:tap2];
        
        imageView.size = CGSizeMake(IMAGE_WIDTH_HEIGHT, IMAGE_WIDTH_HEIGHT);
        [self addSubview:imageView];
        
        
        CGFloat gifLabelW = kScaleWidth(30);
        CGFloat gifLabelH = kScaleWidth(15);
        CGFloat gifLabelX = IMAGE_WIDTH_HEIGHT - gifLabelW - kScaleWidth(5);
        CGFloat gifLabelY = IMAGE_WIDTH_HEIGHT - gifLabelH - kScaleWidth(5);
        CGRect gifLabelF = CGRectMake(gifLabelX, gifLabelY, gifLabelW, gifLabelH);
        UILabel *qyParm_gifLabel = [[UILabel alloc] init];
        qyParm_gifLabel.frame = gifLabelF;
        qyParm_gifLabel.text = kHMD("GIF");

        qyParm_gifLabel.tag = 1000;
        qyParm_gifLabel.textColor = kColor(0xffffff);
        qyParm_gifLabel.backgroundColor = kColor(0x759AC6);
        qyParm_gifLabel.textAlignment = NSTextAlignmentCenter;
        qyParm_gifLabel.font = kGlobelRegularFont(12);
        qyParm_gifLabel.hidden = YES;
        [imageView addSubview:qyParm_gifLabel];
        qyParm_gifLabel.whc_RightSpaceEqualView(imageView).whc_TopSpaceEqualView(imageView);
        
    }
    
}

- (void)qyFunc_setImagesContentViewDataWithModel:(HNZoneModel *)qyParm_zoneModel {
    self.qyParm_zoneModel = qyParm_zoneModel;
    
    if (qyParm_zoneModel.zoneType == TTZZoneTypeImage) {
        if (qyParm_zoneModel.imageArray.count > 0) {
            self.hidden = NO;
            [self ttz_setImageView];
            
        } else {
            self.hidden = YES;
            [self ttz_hideImageViews];
        }
    } else {
        self.hidden = YES;
        [self ttz_hideImageViews];
    }
}


- (void)ttz_setImageView {
    
    
    HNZoneModel *model = self.qyParm_zoneModel;
    
    NSInteger count = model.imageArray.count;
    
    for (NSInteger i = 0; i < TOTAL_IMAGE_COUNT; i++) {
        
        UIImageView *imageView = self.subviews[i];
        imageView.contentMode = UIViewContentModeScaleAspectFill;
        UILabel *qyParm_gifLabel = [imageView viewWithTag:1000];
        
        if (i >= count) {
            imageView.hidden = YES;
            qyParm_gifLabel.hidden = YES;
        } else {
            
            CGFloat imageViewX = 0;
            CGFloat imageViewY = 0;
            CGFloat imageViewW = IMAGE_WIDTH_HEIGHT;
            CGFloat imageViewH = IMAGE_WIDTH_HEIGHT;
            
            if (count == 1) {
                imageViewW = kScaleWidth(242);
                imageViewH = imageViewW;
            }else if (count == 2 || count == 4) {
                imageViewW = kScaleWidth(150);
                imageViewH = imageViewW;
                imageViewY = (i / 2) * (imageViewW + IMAGE_MARGIN);
                imageViewX = (i % 2) * (imageViewW + IMAGE_MARGIN);
            } else {
                imageViewY = (i / 3) * (IMAGE_WIDTH_HEIGHT + IMAGE_MARGIN);
                imageViewX = (i % 3) * (IMAGE_WIDTH_HEIGHT + IMAGE_MARGIN);
            }
            
            imageView.frame = CGRectMake(imageViewX, imageViewY, imageViewW, imageViewH);
            imageView.hidden = NO;
            
            NSString *imageUrl = model.imageArray[i];
            
            [imageView qyFunc_setImagePlaceWithUrl:imageUrl];
            
            if ([imageUrl hasSuffix:kHMD(".gif")]) {

                qyParm_gifLabel.hidden = NO;
            } else {
                qyParm_gifLabel.hidden = YES;
            }
            
        }
    }
    
}


- (void)ttz_hideImageViews {
    for (UIImageView *imageView in self.subviews) {
        imageView.hidden = YES;
    }
}



- (void)imageTap:(UITapGestureRecognizer *)gr {
    
    UIImageView *imageView = (UIImageView *)gr.view;
    
    HNZoneModel *model = self.qyParm_zoneModel;
    
    NSInteger count = model.imageArray.count;
    
    UIView *qyParm_fromView = nil;
    
    NSMutableArray *items = [NSMutableArray new];
    
    for (NSInteger i = 0; i < count; i++) {
        
        YYPhotoGroupItem *item = [YYPhotoGroupItem new];
        item.qyParm_thumbView = self.subviews[i];
        item.qyParm_largeImageURL = [NSURL URLWithString:model.imageArray[i]];
        [items addObject:item];
        
        if (i == imageView.tag) {
            qyParm_fromView = imageView;
        }
    }
    
    QYCLA_YYPhotoGroupView *view = [[QYCLA_YYPhotoGroupView alloc] initWithGroupItems:items];
    [view qyFunc_presentFromImageView:qyParm_fromView toContainer:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController.tabBarController.view animated:YES completion:nil];
    
}


@end

 








