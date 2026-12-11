
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_WHPBtwInfoModel;

@interface QYCLA_WHPBtwEditView : UIView
@property(nonatomic, strong) QYCLA_WHPBtwInfoModel *infoModel;
@property(nonatomic, copy) void (^editBlock)(NSString *dec);

@end

NS_ASSUME_NONNULL_END
