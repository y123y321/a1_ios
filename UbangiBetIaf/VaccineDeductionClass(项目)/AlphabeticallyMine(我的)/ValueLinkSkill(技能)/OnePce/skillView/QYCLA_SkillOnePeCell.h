
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_SkillNewMarketModel;
@interface QYCLA_SkillOnePeCell : UITableViewCell


- (void)qyFunc_changgeVoiceViewPlaying:(BOOL)isPlaying;

@property (nonatomic, copy) void (^qyParm_playVoiceHandler)(void);

@property(nonatomic, copy) void (^clickOrder)(QYCLA_SkillNewMarketModel *order,NSInteger index);

@property(nonatomic, strong) QYCLA_SkillNewMarketModel *dataModel;

@end

NS_ASSUME_NONNULL_END
