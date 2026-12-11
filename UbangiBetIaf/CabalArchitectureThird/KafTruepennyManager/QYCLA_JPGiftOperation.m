
#import "QYCLA_JPGiftOperation.h"
#import "QYCLA_JPGiftShowView.h"
#import "JPGiftModel.h"


@implementation QYCLA_JPGiftOperation

@synthesize finished = _finished;
@synthesize executing = _executing;

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        _executing = NO;
        _finished  = NO;
    }
    return self;
}

+ (instancetype)addOperationWithView:(QYCLA_JPGiftShowView *)qyParm_giftShowView OnView:(UIView *)qyParm_backView Info:(JPGiftModel *)model completeBlock:(completeOpBlock)completeBlock {
    
    QYCLA_JPGiftOperation *op = [[QYCLA_JPGiftOperation alloc] init];
    op.qyParm_giftShowView = qyParm_giftShowView;
    op.model = model;
    op.qyParm_backView = qyParm_backView;
    op.qyParm_opFinishedBlock = completeBlock;
    return op;

}

- (void)start {
    
    if ([self isCancelled]) {
        _finished = YES;
        return;
    }
    
    _executing = YES;
    kLog(@"当前队列-- %@",self.model.giftName);
    [[NSOperationQueue mainQueue] addOperationWithBlock:^{
        [self.qyParm_backView insertSubview:self.qyParm_giftShowView  atIndex:self.qyParm_backView.subviews.count - 3];
        [self.qyParm_giftShowView showGiftShowViewWithModel:self.model completeBlock:^(BOOL finished, NSString *giftKey, NSInteger qyParm_giftCount, JPGiftModel *model) {
            
            self.finished = finished;
            if (self.qyParm_opFinishedBlock) {
                self.qyParm_opFinishedBlock(finished,giftKey,qyParm_giftCount,model);
            }
            
        }];
    }];
    
}

- (void)setExecuting:(BOOL)executing
{
    [self willChangeValueForKey:kHMD("isExecuting")];

    _executing = executing;
    [self didChangeValueForKey:kHMD("isExecuting")];

}

- (void)setFinished:(BOOL)finished
{
    [self willChangeValueForKey:kHMD("isFinished")];

    _finished = finished;
    [self didChangeValueForKey:kHMD("isFinished")];

}


@end
