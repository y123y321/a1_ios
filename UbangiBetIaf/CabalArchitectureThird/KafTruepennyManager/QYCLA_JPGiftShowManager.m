
#import "QYCLA_JPGiftShowManager.h"
#import "QYCLA_JPGiftShowView.h"
#import "QYCLA_JPGiftOperation.h"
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

@interface QYCLA_JPGiftShowManager()




@property(nonatomic,strong) NSOperationQueue *giftQueue1;
@property(nonatomic,strong) NSOperationQueue *giftQueue2;




@property (nonatomic,strong) NSCache *qyParm_operationCache;

@property(nonatomic,copy) completeBlock qyParm_finishedBlock;



@property(nonatomic,strong) NSMutableArray *qyParm_curentGiftKeys;



@property(nonatomic,copy)qyParm_completeShowGifImageBlock qyParm_completeShowGifImageBlock;




@property(nonatomic,strong) NSMutableArray *qyParm_models;

@property(nonatomic,assign) BOOL qyParm_isLock;

@end

@implementation QYCLA_JPGiftShowManager

- (NSOperationQueue *)giftQueue1{
    
    if (!_giftQueue1) {
        
        _giftQueue1 = [[NSOperationQueue alloc] init];
        _giftQueue1.maxConcurrentOperationCount = 1;
    }
    return _giftQueue1;
}

- (NSOperationQueue *)giftQueue2{
    
    if (!_giftQueue2) {
        
        _giftQueue2 = [[NSOperationQueue alloc] init];
        _giftQueue2.maxConcurrentOperationCount = 1;
    }
    return _giftQueue2;
}

- (NSMutableArray *)qyParm_curentGiftKeys{
    
    if (!_qyParm_curentGiftKeys) {
        
        _qyParm_curentGiftKeys = [NSMutableArray array];
    }
    return _qyParm_curentGiftKeys;
}

- (QYCLA_JPGiftShowView *)giftShowView1{
    
    if (!_giftShowView1) {
        CGFloat itemW = kScaleWidth(300);
        
        __weak typeof(self) weakSelf = self;
        CGFloat showViewW = itemW;
        
        CGFloat showViewY = kScaleWidth(180);
        
        _giftShowView1 = [[QYCLA_JPGiftShowView alloc] initWithFrame:CGRectMake(-showViewW, showViewY, showViewW, showGiftView_GiftIcon_H)];
        [_giftShowView1 setShowViewKeyBlock:^(JPGiftModel *qyParm_giftModel) {
            [weakSelf.qyParm_curentGiftKeys addObject:qyParm_giftModel.giftKey];
            if (weakSelf.qyParm_completeShowGifImageBlock) {
                weakSelf.qyParm_completeShowGifImageBlock(qyParm_giftModel);
            }
        }];
    }
    return _giftShowView1;
}

- (QYCLA_JPGiftShowView *)giftShowView2 {
    
    if (!_giftShowView2) {
        CGFloat itemW = kScaleWidth(300);
        
        __weak typeof(self) weakSelf = self;
        CGFloat showViewW = itemW;
        CGFloat showViewY = kScaleWidth(180) + kScaleWidth(56);
        _giftShowView2 = [[QYCLA_JPGiftShowView alloc] initWithFrame:CGRectMake(-showViewW, showViewY, showViewW, showGiftView_GiftIcon_H)];
        [_giftShowView2 setShowViewKeyBlock:^(JPGiftModel *qyParm_giftModel) {
            [weakSelf.qyParm_curentGiftKeys addObject:qyParm_giftModel.giftKey];
            if (weakSelf.qyParm_completeShowGifImageBlock) {
                weakSelf.qyParm_completeShowGifImageBlock(qyParm_giftModel);
            }
        }];
    }
    return _giftShowView2;
}


- (NSCache *)qyParm_operationCache
{
    if (_qyParm_operationCache==nil) {
        _qyParm_operationCache = [[NSCache alloc] init];
    }
    return _qyParm_operationCache;
}

+ (instancetype)sharedManager {
    
    static QYCLA_JPGiftShowManager *manager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        manager = [[QYCLA_JPGiftShowManager alloc] init];
    });
    return manager;
}

- (void)showGiftViewWithBackView:(UIView *)qyParm_backView info:(JPGiftModel *)qyParm_giftModel completeBlock:(completeBlock)completeBlock {
    [self showGiftViewWithBackView:qyParm_backView info:qyParm_giftModel completeBlock:completeBlock qyParm_completeShowGifImageBlock:nil];
}


- (void)xzShowGiftViewWithBackView:(UIView *)qyParm_backView info:(JPGiftModel *)qyParm_giftModel completeBlock:(completeBlock)completeBlock {
    
}


- (void)showGiftViewWithBackView:(UIView *)qyParm_backView info:(JPGiftModel *)qyParm_giftModel completeBlock:(completeBlock)completeBlock qyParm_completeShowGifImageBlock:(qyParm_completeShowGifImageBlock)qyParm_completeShowGifImageBlock {
    self.qyParm_finishedBlock = completeBlock;
    self.qyParm_completeShowGifImageBlock = qyParm_completeShowGifImageBlock;
    
    if (self.qyParm_curentGiftKeys.count && [self.qyParm_curentGiftKeys containsObject:qyParm_giftModel.giftKey]) {
        if ([self.qyParm_operationCache objectForKey:qyParm_giftModel.giftKey]) {
            
            QYCLA_JPGiftOperation *op = [self.qyParm_operationCache objectForKey:qyParm_giftModel.giftKey];
            if (op.qyParm_giftShowView.qyParm_currentGiftCount >= giftMaxNum) {
                [self.qyParm_operationCache removeObjectForKey:qyParm_giftModel.giftKey];
                [self.qyParm_curentGiftKeys removeObject:qyParm_giftModel.giftKey];
            }else {
                op.qyParm_giftShowView.qyParm_giftCount = qyParm_giftModel.sendCount;
            }
            
        }else {
            
            NSOperationQueue *queue;
            QYCLA_JPGiftShowView *showView;
            if (self.giftQueue1.operations.count <= self.giftQueue2.operations.count) {
                queue = self.giftQueue1;
                showView = self.giftShowView1;
            }else {
                queue = self.giftQueue2;
                showView = self.giftShowView2;
            }
            
            QYCLA_JPGiftOperation *operation = [QYCLA_JPGiftOperation addOperationWithView:showView OnView:qyParm_backView Info:qyParm_giftModel completeBlock:^(BOOL finished, NSString *giftKey, NSInteger qyParm_giftCount, JPGiftModel *model) {
                
                if (self.qyParm_finishedBlock) {
                    self.qyParm_finishedBlock(finished,qyParm_giftCount,model);
                }
                [self.qyParm_operationCache removeObjectForKey:giftKey];
                [self.qyParm_curentGiftKeys removeObject:giftKey];
                
            }];
            operation.model.defaultCount += qyParm_giftModel.sendCount;
            [self.qyParm_operationCache setObject:operation forKey:qyParm_giftModel.giftKey];
            [queue addOperation:operation];
        }
        
    }else {
        if ([self.qyParm_operationCache objectForKey:qyParm_giftModel.giftKey]) {
            
            QYCLA_JPGiftOperation *op = [self.qyParm_operationCache objectForKey:qyParm_giftModel.giftKey];
            if (op.model.defaultCount >= giftMaxNum) {
                [self.qyParm_operationCache removeObjectForKey:qyParm_giftModel.giftKey];
                [self.qyParm_curentGiftKeys removeObject:qyParm_giftModel.giftKey];
            }else {
                op.model.defaultCount += qyParm_giftModel.sendCount;
            }
            
        }else {
            
            NSOperationQueue *queue;
            QYCLA_JPGiftShowView *showView;
            if (self.giftQueue1.operations.count <= self.giftQueue2.operations.count) {
                queue = self.giftQueue1;
                showView = self.giftShowView1;
            }else {
                queue = self.giftQueue2;
                showView = self.giftShowView2;
            }
            
            QYCLA_JPGiftOperation *operation = [QYCLA_JPGiftOperation addOperationWithView:showView OnView:qyParm_backView Info:qyParm_giftModel completeBlock:^(BOOL finished, NSString *giftKey, NSInteger qyParm_giftCount, JPGiftModel *model) {
                
                if (self.qyParm_finishedBlock) {
                    self.qyParm_finishedBlock(finished,qyParm_giftCount,model);
                }
                if ([self.giftShowView1.qyParm_finishModel.giftKey isEqualToString:self.giftShowView2.qyParm_finishModel.giftKey]) {
                    return ;
                }
                [self.qyParm_operationCache removeObjectForKey:giftKey];
                [self.qyParm_curentGiftKeys removeObject:giftKey];
                
            }];
            operation.model.defaultCount += qyParm_giftModel.sendCount;
            [self.qyParm_operationCache setObject:operation forKey:qyParm_giftModel.giftKey];
            [queue addOperation:operation];
        }
    }
}

- (NSMutableArray *)qyParm_models {
    if (!_qyParm_models) {
        _qyParm_models = @[].mutableCopy;
    }
    return _qyParm_models;
}



@end
