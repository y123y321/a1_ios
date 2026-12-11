
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_WHPBtwInfoModel;

@interface QYCLA_WHPBtwDetailView : UIView
@property(nonatomic, strong) QYCLA_WHPBtwInfoModel *infoModel;

@property(nonatomic, copy) void (^jcBlock)(void);
@property(nonatomic, copy) void (^editBlock)(void);

@end

NS_ASSUME_NONNULL_END
