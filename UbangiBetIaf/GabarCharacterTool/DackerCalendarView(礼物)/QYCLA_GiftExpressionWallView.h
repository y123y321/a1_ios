
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_BaseGiftDetailModel;
@interface QYCLA_GiftExpressionWallView : UIView

@property (nonatomic, strong) UITextView *textView;
@property (nonatomic, strong) UILabel *needPriceLabel;

@property (nonatomic, strong) QYCLA_BaseGiftDetailModel *model;

@property (nonatomic, strong) NSString *dataText;

@end

NS_ASSUME_NONNULL_END
