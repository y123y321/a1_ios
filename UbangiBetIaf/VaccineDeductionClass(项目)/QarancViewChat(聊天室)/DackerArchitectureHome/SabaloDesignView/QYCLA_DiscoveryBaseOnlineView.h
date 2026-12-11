
#import <UIKit/UIKit.h>
#import "QYCLA_SkillSharingHomeModel.h"

#import "QYCLA_HomeCategoryModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_DiscoveryBaseOnlineView : UIView


- (void)qyFunc_setViewDataWithArray:(NSArray <QYCLA_HomeCategoryModel *>*)array;


- (void)qyFunc_pauseVoice;

@property(nonatomic, copy) void (^qyParm_rightJump)(void);
@end

NS_ASSUME_NONNULL_END
