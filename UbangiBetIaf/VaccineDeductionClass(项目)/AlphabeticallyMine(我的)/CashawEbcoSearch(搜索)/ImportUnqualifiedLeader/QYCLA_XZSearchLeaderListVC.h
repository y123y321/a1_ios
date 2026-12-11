
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZSearchLeaderListVC : UIViewController

- (void)qyFunc_searchWithSearchString:(NSString *)qyParm_searchString;

@property (copy, nonatomic) void(^qyParm_callBack)(NSString *index);

@end

NS_ASSUME_NONNULL_END
