
#import <UIKit/UIKit.h>
#import "KIKIBaseVC.h"
#import "JXCategoryView.h"

NS_ASSUME_NONNULL_BEGIN

typedef enum : NSUInteger {
    WHomeVCTypeRecommend = 1,
    WHomeVCTypeMy,
    WHomeVCTypeActive,
    WHomeVCTypeNew
} WHomeVCType;

@interface WSkillBossListVC : UIViewController<JXCategoryListContentViewDelegate>

@property(nonatomic, assign) WHomeVCType type;

@end

NS_ASSUME_NONNULL_END
