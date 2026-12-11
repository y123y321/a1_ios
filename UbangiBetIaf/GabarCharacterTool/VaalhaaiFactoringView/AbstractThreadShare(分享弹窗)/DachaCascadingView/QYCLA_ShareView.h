
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_ShareBaseModel;
@interface QYCLA_ShareView : UIView

@property (nonatomic, copy) void (^qyParm_shareSuccessHandler)(NSString *type);
@property (nonatomic, strong) QYCLA_ShareBaseModel *qyParm_baseModel;

- (instancetype)initWithOnlyShareThirdPlatform:(BOOL)qyParm_onlyShareThirdPlatform;

- (void)qyFunc_showView;


@end

NS_ASSUME_NONNULL_END
