
#import "QYCLA_Loading.h"

@interface QYCLA_Loading (){
    CAShapeLayer *_qyParm_trackLayer;
    CAShapeLayer *_qyParm_progressLayer;
}
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, strong) NSMutableArray *qyParm_loadingArray;
@property (nonatomic, weak) YYAnimatedImageView *animatedImageView;
@end
//QYCLA_Loading
static NSString * const kbudn7 = @"QYCLA_GIFHeaderRefresh.bundle";

@implementation QYCLA_Loading


- (NSMutableArray *)qyParm_loadingArray {

    if (!_qyParm_loadingArray) {

        _qyParm_loadingArray = [NSMutableArray array];

        NSString *basePath = [[NSBundle mainBundle].bundlePath stringByAppendingPathComponent:kbudn7];


        
        
        NSArray *array = [[NSFileManager defaultManager] subpathsAtPath:basePath];
        
        NSStringCompareOptions comparisonOptions = NSCaseInsensitiveSearch|NSNumericSearch|
        NSWidthInsensitiveSearch|NSForcedOrderingSearch;
        NSComparator sort = ^(NSString *obj1,NSString *obj2){
            NSRange range = NSMakeRange(0,obj1.length);
            return [obj1 compare:obj2 options:comparisonOptions range:range];
        };
        
        NSArray *qyParm_resultArray = [array sortedArrayUsingComparator:sort];
        
        for (NSString *string in qyParm_resultArray) {
            
            NSString *giftImagePath = [basePath stringByAppendingPathComponent:string];
            
            
            [_qyParm_loadingArray addObject:giftImagePath];
        }
        
        
    }
    return _qyParm_loadingArray;
}

singtonImplement(QYCLA_Loading)

- (instancetype)init {
    if (self = [super init]) {
        
        self.frame = CGRectMake(0, 0, kWidth, kHeight);
  
        
        UIImage *image = [[YYFrameImage alloc] initWithImagePaths:self.qyParm_loadingArray oneFrameDuration:0.04 loopCount:MAXFLOAT];
        
        
        CGFloat imageViewW = kScaleWidth(40);
        CGFloat imageViewH = kScaleWidth(40);
        CGFloat imageViewX = (kWidth - imageViewW) * 0.5;
        CGFloat imageViewY = (kHeight - imageViewH) * 0.5;
        CGRect imageViewF = CGRectMake(imageViewX, imageViewY, imageViewW, imageViewH);
        
        YYAnimatedImageView *imageView = [[YYAnimatedImageView alloc] initWithImage:image];
        imageView.contentMode = UIViewContentModeScaleAspectFill;
        imageView.frame = imageViewF;
        [self addSubview:imageView];
        self.animatedImageView = imageView;
        
    }
    return self;
}

- (void)qyFunc_showLoading {
    dispatch_async(dispatch_get_main_queue(), ^{
        [[UIApplication sharedApplication].keyWindow addSubview:self];
        
        [self.animatedImageView startAnimating];
    });
    



}

- (void)qyFunc_showLoading2 {
    dispatch_async(dispatch_get_main_queue(), ^{
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].view addSubview:self];
        
        [self.animatedImageView startAnimating];
    });
}

- (void)qyFunc_hideLoading {
    
    
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.animatedImageView stopAnimating];
        [self removeFromSuperview];
    });

}


@end
