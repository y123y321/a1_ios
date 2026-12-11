
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_TitleOfNobilityRankSubVC : UIViewController

@property(nonatomic, assign) BOOL isLast;

- (void)clickRight;

@property(nonatomic, copy) void (^backUserData)(NSDictionary *dic);
@end

NS_ASSUME_NONNULL_END
