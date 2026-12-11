
#import <UIKit/UIKit.h>

@class QYCLA_JPGiftView,JPGiftCellModel;
@protocol JPGiftViewDelegate <NSObject>




- (void)giftViewSendGiftInView:(QYCLA_JPGiftView *)qyParm_giftView data:(JPGiftCellModel *)model;




- (void)giftViewGetMoneyInView:(QYCLA_JPGiftView *)qyParm_giftView;
@end


@interface QYCLA_JPGiftView : UIView




@property(nonatomic,strong) NSArray *dataArray;

- (void)showGiftView;

- (void)hiddenGiftView;

@property(nonatomic,weak)id<JPGiftViewDelegate> delegate;

@end
