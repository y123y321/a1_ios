
#import <UIKit/UIKit.h>

typedef enum : NSUInteger {
    XZSearchTypePlay,
    XZSearchTypeTag
} XZSearchType;

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZSearchPlayUsVC : UIViewController

@property (assign, nonatomic) XZSearchType type;

- (void)qyFunc_searchWithSearchString:(NSString *)qyParm_searchString;

@end

NS_ASSUME_NONNULL_END
