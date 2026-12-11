
#import <UIKit/UIKit.h>
#import "HWPanModal.h"

NS_ASSUME_NONNULL_BEGIN


@class WSkillCallEaysModel,WSkillCallWaitModel;
@interface QYCLA_WSumSelectVC : UIViewController

@property(nonatomic, strong) WSkillCallEaysModel *model;


@property(nonatomic, copy) void (^dissMiss)(BOOL close, WSkillCallWaitModel *model);

@end

NS_ASSUME_NONNULL_END
