
#import "QYCLA_JPTreasureOperation.h"
#import "QYCLA_JPTreasureShowView.h"
#import "JPGiftModel.h"


@implementation QYCLA_JPTreasureOperation

@synthesize finished = _finished;
@synthesize executing = _executing;

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        _executing = NO;
        _finished  = NO;
        _isUp = NO;
    }
    return self;
}

+ (instancetype)addOperationWithView:(QYCLA_JPTreasureShowView *)qyParm_giftShowView OnView:(UIView *)qyParm_backView Info:(JPGiftModel *)model completeBlock:(completeOpBlock)completeBlock {
    
    QYCLA_JPTreasureOperation *op = [[QYCLA_JPTreasureOperation alloc] init];
    op.qyParm_giftShowView = qyParm_giftShowView;
    op.model = model;
    op.qyParm_backView = qyParm_backView;
    op.qyParm_opFinishedBlock = completeBlock;
    
    return op;
}

-(void)restView{
    if ([self isExecuting]) {
        [self start];
    }
}
- (void)start {
    
    if ([self isCancelled]) {
        _finished = YES;
        return;
    }
    
    _executing = YES;
    kLog(@"当前队列-- %@",self.model.giftName);
    
    @weakify(self)
    [[NSOperationQueue mainQueue] addOperationWithBlock:^{
        @strongify(self)
        CGFloat showViewW = kScaleWidth(300);
        CGFloat showViewHeight = kScaleWidth(50);
        
        CGFloat showGiftView_up_space = kScaleWidth(56);
        
        CGFloat showViewY = showGiftView_up_space +kScaleWidth(16);
        CGFloat showViewY2 = showViewY - showGiftView_up_space;
        
        [self.qyParm_backView insertSubview:self.qyParm_giftShowView  atIndex:self.qyParm_backView.subviews.count - 3];

        if (self.position == 1 && self.isUp == false) {
            self.position = 1;
            self.qyParm_giftShowView.frame = CGRectMake(-showViewW, showViewY, showViewW, showViewHeight);
            
            [self.qyParm_giftShowView showGiftShowViewWithModel:self.model position:self.position completeBlock:^(BOOL finished, NSString *giftKey, NSInteger qyParm_giftCount, JPGiftModel *model) {
                    self.finished = finished;
                    if (self.qyParm_opFinishedBlock) {
                        self.qyParm_opFinishedBlock(finished,giftKey,qyParm_giftCount,model);
                    }
                self.qyParm_giftShowView = nil;
                
            }];
        }else if (self.position == 1 && self.isUp == true){
            self.position = 2;
            //上下平移
            self.qyParm_giftShowView.frame = CGRectMake(0, showViewY, showViewW, showViewHeight);
            
            [self.qyParm_giftShowView showGiftUPViewWithModel:self.model completeBlock:^(BOOL finished, NSString *giftKey, NSInteger qyParm_giftCount, JPGiftModel *model) {
                    self.finished = finished;
                    
                    if (self.qyParm_opFinishedBlock) {
                        self.qyParm_opFinishedBlock(finished,giftKey,qyParm_giftCount,model);
                    }
                self.qyParm_giftShowView = nil;
                
            }];
        
        }else {
            
            //2楼的时候 就没有上升 这个一种说法 都是一个样子
            //这时候要判断他是 从左到右还是从下到上的顺序去执行的
            // self.position == 2
            self.qyParm_giftShowView.frame = CGRectMake(-showViewW, showViewY2, showViewW, showViewHeight);
            [self.qyParm_giftShowView showGiftShowViewWithModel:self.model position:self.position completeBlock:^(BOOL finished, NSString *giftKey, NSInteger qyParm_giftCount, JPGiftModel *model) {
                    self.finished = finished;
                
                    if (self.qyParm_opFinishedBlock) {
                        self.qyParm_opFinishedBlock(finished,giftKey,qyParm_giftCount,model);
                    }
                
                self.qyParm_giftShowView = nil;
            }];
        }
        
        
        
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
