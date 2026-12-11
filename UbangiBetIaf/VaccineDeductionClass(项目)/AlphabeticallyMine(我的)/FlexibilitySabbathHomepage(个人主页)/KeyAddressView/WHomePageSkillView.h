
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class YZESkillSharingCategoryUserModel,YZEHomePageBaseSkillListModel;
@interface WHomePageSkillCell : UICollectionViewCell
- (void)setModel:(YZEHomePageBaseSkillListModel *)model;

@property(nonatomic, strong) YZESkillSharingCategoryUserModel *qyParm_userModle;


- (void)qyFunc_changgeVoiceViewPlaying:(BOOL)isPlaying;

@property (nonatomic, copy) void (^qyParm_playVoiceHandler)(void);

@property(nonatomic, weak) UIView *bgViewColor;
@end

@interface WHomePageSkillView : UIView
@property(nonatomic, strong) NSArray *dataArr;
@property(nonatomic, assign) BOOL qyParm_isMy;


- (void)qyFunc_pauseVoice;

@property(nonatomic, strong) UICollectionView *collectionView;

@end

NS_ASSUME_NONNULL_END
