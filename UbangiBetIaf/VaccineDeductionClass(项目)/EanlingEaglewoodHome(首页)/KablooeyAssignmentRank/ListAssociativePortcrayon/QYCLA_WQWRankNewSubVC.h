
#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWRankNewSubVC : UIViewController<JXCategoryListContentViewDelegate>

@property(nonatomic, assign) NSInteger qyParm_index;
@property(nonatomic, assign) BOOL isLast;

@property(nonatomic, copy) NSString *ruleUrl;

@property(nonatomic, assign) BOOL qyParm_isLive;

@end

NS_ASSUME_NONNULL_END
