
#import <UIKit/UIKit.h>
#import "QYCLA_SkillSharingHomeModel.h"

NS_ASSUME_NONNULL_BEGIN
@protocol YZESkillSharingUserDetailHeaderViewDelegate <NSObject>

- (void)qyFunc_userDetailHeaderViewDidSelectedEvaluate:(NSInteger)selectedIndex;

@end

@interface QYCLA_YZESkillSharingUserDetailHeaderView : UIView

- (void)setDataModel:(YZESkillSharingCategoryUserModel *)model;

- (void)qyFunc_stopVoice;

@property (nonatomic, weak) id<YZESkillSharingUserDetailHeaderViewDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
