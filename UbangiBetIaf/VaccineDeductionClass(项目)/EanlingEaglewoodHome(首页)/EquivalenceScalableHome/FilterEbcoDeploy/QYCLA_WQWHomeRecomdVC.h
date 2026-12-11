
#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWHomeRecomdVC : UIViewController<JXCategoryListContentViewDelegate>

@property(nonatomic, copy) void (^qyParm_headShowBlock)(BOOL show);

@end

NS_ASSUME_NONNULL_END
