#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@class JPGiftModel,QYCLA_JPTreasureShowView;
typedef void(^completeBlock)(BOOL finished,NSInteger qyParm_giftCount,JPGiftModel *model);

@interface QYCLA_JPTreasureShowManager : NSObject

+ (instancetype)sharedManager;

- (void)showGiftViewWithBackView:(UIView *)qyParm_backView
                            info:(JPGiftModel *)qyParm_giftModel
                   completeBlock:(completeBlock)completeBlock;
@end
