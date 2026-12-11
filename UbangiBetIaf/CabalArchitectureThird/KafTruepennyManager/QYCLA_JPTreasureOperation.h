
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@class JPGiftModel,QYCLA_JPTreasureShowView;

typedef void(^completeOpBlock)(BOOL finished,NSString *giftKey,NSInteger qyParm_giftCount,JPGiftModel *model);

@interface QYCLA_JPTreasureOperation : NSOperation




+ (instancetype)addOperationWithView:(QYCLA_JPTreasureShowView *)qyParm_giftShowView
                              OnView:(UIView *)qyParm_backView
                                Info:(JPGiftModel *)model
                       completeBlock:(completeOpBlock)completeBlock;


@property(nonatomic,strong) UIView *qyParm_backView;



@property(nonatomic,strong) JPGiftModel *model;



@property(nonatomic,copy) completeOpBlock qyParm_opFinishedBlock;



@property(nonatomic,strong) QYCLA_JPTreasureShowView *qyParm_giftShowView;

//哪一种状态下面的View 是否上升
@property(nonatomic,assign) BOOL isUp;
//默认位置
@property(nonatomic,assign) NSInteger position;


-(void)restView;

@end
