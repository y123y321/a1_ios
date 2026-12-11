
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HomePageBaseController : UIViewController

@property(nonatomic, strong) UIImage *qyParm_headImg;

@property (nonatomic, assign) BOOL qyParm_isTechnician;

@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *tentId;

@property (nonatomic, copy) void (^qyParm_followHandler)(NSString *qyParm_isFollow);
@property (nonatomic, copy) void (^qyParm_blackHandler)(NSString *qyParm_isBlack);
@end

NS_ASSUME_NONNULL_END
