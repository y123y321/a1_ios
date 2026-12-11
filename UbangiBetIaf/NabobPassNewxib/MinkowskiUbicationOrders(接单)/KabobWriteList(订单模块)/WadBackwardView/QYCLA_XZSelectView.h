
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZSelectView : UIView

@property(copy,nonatomic) void(^qyParm_NumCallBack)(NSString *qyParm_num);

- (instancetype)initWithCount:(NSInteger)count;

@end

NS_ASSUME_NONNULL_END
