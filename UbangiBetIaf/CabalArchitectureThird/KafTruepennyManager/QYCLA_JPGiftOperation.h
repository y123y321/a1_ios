
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@class JPGiftModel,QYCLA_JPGiftShowView;

typedef void(^completeOpBlock)(BOOL finished,NSString *giftKey,NSInteger qyParm_giftCount,JPGiftModel *model);

@interface QYCLA_JPGiftOperation : NSOperation




+ (instancetype)addOperationWithView:(QYCLA_JPGiftShowView *)qyParm_giftShowView
                              OnView:(UIView *)qyParm_backView
                                Info:(JPGiftModel *)model
                       completeBlock:(completeOpBlock)completeBlock;





@property(nonatomic,strong) UIView *qyParm_backView;



@property(nonatomic,strong) JPGiftModel *model;



@property(nonatomic,copy) completeOpBlock qyParm_opFinishedBlock;



@property(nonatomic,strong) QYCLA_JPGiftShowView *qyParm_giftShowView;

@end
