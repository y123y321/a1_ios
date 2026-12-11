
#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_Home5MainVC : UIViewController<JXCategoryListContentViewDelegate>

@property(nonatomic, copy) void (^bannerBackSVGA)(NSString *svga);

@property(nonatomic, copy) void (^changeXDLMBlock)(void);

@end

NS_ASSUME_NONNULL_END
