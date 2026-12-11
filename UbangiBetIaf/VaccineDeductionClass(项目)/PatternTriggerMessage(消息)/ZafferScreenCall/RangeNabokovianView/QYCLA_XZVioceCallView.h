
#import <UIKit/UIKit.h>
#import "XZEnumHeader.h"
#import "QYCLA_XZBottomVideoView.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZVioceCallView : UIView

- (instancetype)initWithCallUserType:(XZUserType)qyParm_userType qyParm_callType:(XZCallType)qyParm_callType;

@property (strong, nonatomic) QYCLA_UserModel *qyParm_userModel;

@property (strong, nonatomic) UILabel *qyParm_timeLabel;

@property (strong, nonatomic) QYCLA_XZBottomVideoView *bottomView;

- (void)setContentingTime:(NSString *)time;

@end

NS_ASSUME_NONNULL_END
