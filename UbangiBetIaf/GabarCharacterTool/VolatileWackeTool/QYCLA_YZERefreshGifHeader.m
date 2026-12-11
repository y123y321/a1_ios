
#import "QYCLA_YZERefreshGifHeader.h"
#import "QYCLA_YZEUIKit.h"
@interface QYCLA_YZERefreshGifHeader ()
@property (nonatomic, strong) NSMutableArray *qyParm_loadingArray;
@end

@implementation QYCLA_YZERefreshGifHeader


- (NSMutableArray *)qyParm_loadingArray {
    
    if (!_qyParm_loadingArray) {
        
        _qyParm_loadingArray = [NSMutableArray array];
        
        
        
        NSArray *array = [[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_headerGifArray;
        for (NSString *string in array) {
            UIImage *image = [[[QYCLA_YZEUIKit sharedInstance] getConfig] getGifHeaderFromCache:string];;
            if (image) {
                [_qyParm_loadingArray addObject:image];
            }
        }
        
        
    }
    return _qyParm_loadingArray;
}

- (void)prepare
{
    [super prepare];
    
    self.stateLabel.hidden = YES;
    
    self.lastUpdatedTimeLabel.hidden = YES;
    
    self.gifView.contentMode = UIViewContentModeCenter;
    
    self.gifView.animationDuration = 1;
    

    [self setImages:self.qyParm_loadingArray forState:MJRefreshStateIdle];
    

    [self setImages:self.qyParm_loadingArray forState:MJRefreshStatePulling];
    
    [self setImages:self.qyParm_loadingArray forState:MJRefreshStateRefreshing];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self.gifView.contentMode = UIViewContentModeScaleAspectFill;
        self.gifView.hidden = false;
        [self.gifView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(40), kScaleWidth(40)));
        }];
    });
}

- (void)placeSubviews
{
    [super placeSubviews];
    
}

@end
