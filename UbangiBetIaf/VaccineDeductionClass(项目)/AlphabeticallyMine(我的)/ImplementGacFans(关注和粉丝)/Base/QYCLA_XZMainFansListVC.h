
#import <UIKit/UIKit.h>

typedef enum : NSUInteger {
    XZMainFansListVCTypeFans,
    XZMainFansListVCTypeConcern
} XZMainFansListVCType;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZMainFansListVC : UIViewController

@property (assign, nonatomic) XZMainFansListVCType qyParm_vcType;

@property (nonatomic, copy) NSString *user_id;

@end

NS_ASSUME_NONNULL_END
