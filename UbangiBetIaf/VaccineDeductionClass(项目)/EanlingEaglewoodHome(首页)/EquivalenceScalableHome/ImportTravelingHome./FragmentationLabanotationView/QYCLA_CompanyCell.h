
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class YZESkillSharingCategoryUserModel;


@interface WQWCompanyCategoryDetailCell : UICollectionViewCell
@property(nonatomic, strong) UILabel *qyParm_titleLab;

@end

@interface QYCLA_CompanyCell : UITableViewCell


- (void)setDataModel:(YZESkillSharingCategoryUserModel *)model :(BOOL)needPrice;

- (void)setDataModel2:(YZESkillSharingCategoryUserModel *)model;

- (void)qyFunc_changgeVoiceViewPlaying:(BOOL)isPlaying;

@property (nonatomic, copy) void (^qyParm_playVoiceHandler)(void);

@property(nonatomic, copy) void (^qyParm_yueBlock)(void);


@end

NS_ASSUME_NONNULL_END
