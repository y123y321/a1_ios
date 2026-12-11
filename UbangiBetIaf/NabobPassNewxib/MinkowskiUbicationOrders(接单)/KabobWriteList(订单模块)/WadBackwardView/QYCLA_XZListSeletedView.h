
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZListSeletedView : UIView

- (instancetype)initWithTitle:(NSString *)title isShowVoicTitle:(BOOL)qyParm_isShow;

@property (strong, nonatomic) NSArray *datas;

@property(copy,nonatomic) void(^qyParm_SeletedCallBack)(NSString *seletedRson);

@property(copy,nonatomic) void(^qyParm_SkillModelCallBack)(NSInteger index);

@property(copy,nonatomic) void(^qyParm_timeCallBack)(NSString *time, NSInteger qyParm_timeTamp,NSString *qyParm_timeStr);

- (void)getTimeDate;
@end

NS_ASSUME_NONNULL_END
