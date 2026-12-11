
#import "QYCLA_JPTreasureShowManager.h"
#import "QYCLA_JPTreasureShowView.h"
#import "QYCLA_JPTreasureOperation.h"
#import "JPGiftModel.h"

#define SCREEN_WIDTH ([UIScreen mainScreen].bounds.size.width)
#define SCREEN_HEIGHT ([UIScreen mainScreen].bounds.size.height)

#define iPhoneX ([UIScreen instancesRespondToSelector:@selector(currentMode)] ? CGSizeEqualToSize(CGSizeMake(1125, 2436), [[UIScreen mainScreen] currentMode].size) : NO)
#define STATUS_BAR_HEIGHT (iPhoneX ? 44.f : 20.f)
#define Nav_Bar_HEIGHT (iPhoneX ? 88.f : 64.f)
#define Nav_Status_Height (STATUS_BAR_HEIGHT+Nav_Bar_HEIGHT)
#define TAB_BAR_HEIGHT (iPhoneX ? (49.f+34.f) : 49.f)
#define HOME_INDICATOR_HEIGHT (iPhoneX ? 34.f : 0.f)
#define Bottom_Margin(margin) ((margin)+HOME_INDICATOR_HEIGHT)


static const NSInteger giftMaxNum = 9999;

@interface QYCLA_JPTreasureShowManager()



@property(nonatomic,strong) NSOperationQueue *giftQueue;

@property(nonatomic,strong) NSMutableArray *giftArray;
@property(nonatomic,strong) NSMutableArray *waitArray;

@end

@implementation QYCLA_JPTreasureShowManager




- (NSOperationQueue *)giftQueue{
    
    if (!_giftQueue) {
        
        _giftQueue = [[NSOperationQueue alloc] init];
        _giftQueue.maxConcurrentOperationCount = 2;
    }
    return _giftQueue;
}


- (NSMutableArray *)giftArray{
    
    if (!_giftArray) {
        
        _giftArray = [NSMutableArray array];
    }
    return _giftArray;
}

- (NSMutableArray *)waitArray{
    
    if (!_waitArray) {
        
        _waitArray = [NSMutableArray array];
    }
    return _waitArray;
}

+ (instancetype)sharedManager {
    
    static QYCLA_JPTreasureShowManager *manager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        manager = [[QYCLA_JPTreasureShowManager alloc] init];
    });
    return manager;
}

- (void)showGiftViewWithBackView:(UIView *)qyParm_backView info:(JPGiftModel *)qyParm_giftModel completeBlock:(completeBlock)completeBlock {
    NSLog(@"qyParm_giftModel.giftKey ==== %@",qyParm_giftModel.giftKey);
    NSLog(@"qyParm_giftModel.currentime ==== %@",qyParm_giftModel.current_time);

    //先判断当前这个礼物的key是否存在 存在就直接展示出来
    
    QYCLA_JPTreasureShowView *showView = [[QYCLA_JPTreasureShowView alloc] init];

    kWeakSelf
    QYCLA_JPTreasureOperation *operation = [QYCLA_JPTreasureOperation addOperationWithView:showView OnView:qyParm_backView Info:qyParm_giftModel completeBlock:^(BOOL finished, NSString *giftKey, NSInteger qyParm_giftCount, JPGiftModel *model) {
        if (completeBlock) {
            completeBlock(finished,qyParm_giftCount,model);
        }
        
        QYCLA_JPTreasureOperation * showOp = nil;
        for (QYCLA_JPTreasureOperation *op in self.waitArray) {
            if ([op.model.giftKey isEqualToString:giftKey] && [op.model.current_time isEqualToString:model.current_time]) {
                showOp = op;
            }
        }
     
        [weakSelf.waitArray removeObject:showOp];
        QYCLA_JPTreasureOperation *newOp = [self sameOp];
        [self startAnimate:newOp];
      
        
    }];
    [self.giftArray addObject:operation];

    operation.isUp = false;
    operation.position = 1;
    
    QYCLA_JPTreasureOperation *newOp = [self sameOp];
    [self startAnimate:newOp];
    
  
}


//开始添加的时候 相同排序，结束的时候按照 时间排序

-(void)startAnimate:(QYCLA_JPTreasureOperation *)operation{
    
    if (operation == nil) {
        return;
    }
    
    //判断是否是连击的效果
    NSInteger time = operation.model.treasure_float_creen_time * 1000;

    NSMutableArray * array = [[NSMutableArray alloc] initWithArray:self.giftArray];
    [array sortUsingComparator:^NSComparisonResult(QYCLA_JPTreasureOperation*  _Nonnull obj1, QYCLA_JPTreasureOperation*  _Nonnull obj2) {
         return [obj1.model.current_time compare:obj2.model.current_time];
    }];
    
    
    BOOL isContain = false;
    QYCLA_JPTreasureOperation *waiteOp = nil;
    for ( QYCLA_JPTreasureOperation *modelOp in self.waitArray) {
        if ([operation.model.giftKey isEqualToString:modelOp.model.giftKey]) {
            if (operation.model.current_time.integerValue  <  modelOp.model.current_time.integerValue + time && operation.model.sendCount > modelOp.model.sendCount) {
                waiteOp = modelOp;
                isContain = true;
                break;
            }
        }
    }
    
    
    if (!isContain) { //self.waitArray.count == 1
        
        if (self.waitArray.count < 2) {
            if (self.waitArray.count == 1) {
                QYCLA_JPTreasureOperation *animateOperation = self.waitArray.firstObject;
                if (animateOperation.position == 1) {
                    animateOperation.isUp = true;
                    //上升的动画效果
                    [animateOperation restView];
                }
            }//等于0 时候
            [self.waitArray addObject:operation];
            [self.giftQueue addOperation:operation];
            
          
            [self sameArrayForAnimate:array watieOp:operation currentOp:operation];
            //自动循环播放
            if (self.giftArray.count > 0 && self.waitArray.count == 1){
                
                u_int32_t randomMilliseconds = arc4random_uniform(501);
                double randomDelay = randomMilliseconds / 1000.0;
                
                AsyncRunAfter(^{
                    QYCLA_JPTreasureOperation *operation = [self sameOp];
                    [self startAnimate:operation];
                }, randomDelay);
            }
        }
    }else{
        //包含的时候 需要可能有已经满了 有两天数据
        if (self.waitArray.count <= 2) {
            [self sameArrayForAnimate:array watieOp:waiteOp currentOp:operation];
        }
    }
}

-(void)sameArrayForAnimate:(NSArray *)array watieOp:(QYCLA_JPTreasureOperation *)waiteOp currentOp:(QYCLA_JPTreasureOperation *)operation{
    
    NSInteger time = operation.model.treasure_float_creen_time * 1000;
    
    NSMutableArray * sameArray = [[NSMutableArray alloc] init];
    QYCLA_JPTreasureOperation *currentOp = waiteOp;
    for (QYCLA_JPTreasureOperation * op in array) {
        //一定会走下面的方法 相同的key
        if ([op.model.giftKey isEqualToString:currentOp.model.giftKey] ) {
            //相同的key 并且在时间范围内
            if (op.model.current_time.integerValue  <  currentOp.model.current_time.integerValue + time && op.model.sendCount > currentOp.model.sendCount) {
                currentOp = op;
                [sameArray addObject:op];
             }
        }
    }
    [sameArray insertObject:operation atIndex:0];
    
    AsyncRunAfter(^{
        for (QYCLA_JPTreasureOperation * op in sameArray) {
            waiteOp.model.current_time = op.model.current_time;
            waiteOp.model.sendCount = op.model.sendCount;
            waiteOp.qyParm_giftShowView.qyParm_giftCount = op.model.sendCount;
        }
    }, 0.2);
    [self.giftArray removeObjectsInArray:sameArray];
}

-(QYCLA_JPTreasureOperation *)sameOp{
    NSMutableArray * array = [[NSMutableArray alloc] initWithArray:self.giftArray];
    [array sortUsingComparator:^NSComparisonResult(QYCLA_JPTreasureOperation*  _Nonnull obj1, QYCLA_JPTreasureOperation*  _Nonnull obj2) {
         return [obj1.model.current_time compare:obj2.model.current_time];
    }];
    return array.firstObject;
}
@end
