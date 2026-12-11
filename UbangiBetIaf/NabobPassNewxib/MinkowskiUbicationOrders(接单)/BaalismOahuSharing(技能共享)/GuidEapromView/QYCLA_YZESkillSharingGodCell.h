
#import <UIKit/UIKit.h>
#import "QYCLA_SkillSharingHomeModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_YZESkillSharingGodCell : UICollectionViewCell

- (void)setDataModel:(YZESkillSharingCategoryUserModel *)model;

- (void)qyFunc_changgeVoiceViewPlaying:(BOOL)isPlaying;

@property (nonatomic, copy) void (^qyParm_playVoiceHandler)(void);

@property(nonatomic, copy) void (^yueBlock)(void);
@end

NS_ASSUME_NONNULL_END
