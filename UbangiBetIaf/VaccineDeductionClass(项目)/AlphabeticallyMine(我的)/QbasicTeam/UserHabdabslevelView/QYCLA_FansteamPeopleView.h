
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class WQWFansListModel;
@class WQWFansteamRankModel;
@class QYCLA_FansTeamLevelView;

@interface QYCLA_FansteamPeopleView : UIView
@property(nonatomic, strong) UILabel *rankLab;
@property(nonatomic, strong) UIImageView *rankImg;
@property(nonatomic, strong) UILabel *userLab;

@property(nonatomic, strong) UIButton *hidestatusBtn;

- (void)viewsetDataModel:(WQWFansListModel *)model;

- (void)viewsetMyDataModel:(WQWFansteamRankModel *)model;


@property(nonatomic, copy) void (^clickRight)(void);
@property(nonatomic, strong) QYCLA_FansTeamLevelView *levelView;
@end

NS_ASSUME_NONNULL_END
