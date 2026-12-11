
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>


@class JPGiftModel,QYCLA_JPGiftShowView;
typedef void(^completeBlock)(BOOL finished,NSInteger qyParm_giftCount,JPGiftModel *model);
typedef void(^qyParm_completeShowGifImageBlock)(JPGiftModel *qyParm_giftModel);

@interface QYCLA_JPGiftShowManager : NSObject

+ (instancetype)sharedManager;







- (void)showGiftViewWithBackView:(UIView *)qyParm_backView
                            info:(JPGiftModel *)qyParm_giftModel
                   completeBlock:(completeBlock)completeBlock;




- (void)showGiftViewWithBackView:(UIView *)qyParm_backView
                            info:(JPGiftModel *)qyParm_giftModel
                   completeBlock:(completeBlock)completeBlock
       qyParm_completeShowGifImageBlock:(qyParm_completeShowGifImageBlock)qyParm_completeShowGifImageBlock;




@property(nonatomic,strong) QYCLA_JPGiftShowView *giftShowView1;
@property(nonatomic,strong) QYCLA_JPGiftShowView *giftShowView2;

@end
