
#import <UIKit/UIKit.h>

typedef NS_ENUM(NSInteger, XZMineHeaderButtonType) {
    YZEMineHeaderEdit,
    YZEMineHeaderFollow,
    YZEMineHeaderFans,
    YZEMineHeaderDynamic,
    YZEMineHeaderCoin,
    YZEMineHeaderEarn,
    YZEMineHeaderCollection,
    YZEMineHeaderUserInfo,
    YZEMineHeaderOder,
    YZEMineHeaderDecoration,
    YZEMineHeaderSkill,
    YZEMineHeaderTask,
    YZEMineHeaderTitleOfNobility,
    YZEMineHeaderRich,
    YZEMineHeaderCharm,
    YZEMineHeaderLevel,
    YZEMineHeaderHelp,
    YZEMineHeaderSetting,
    YZEMineHeaderPersonal,
    YZEMineHeaderTechnician,
    YZEMineHeaderWalltect,
    YZEMineHeaderDefualt,
    YZEMineHeaderVerified,
    YZEMineHeaderLeadSinger,
    YZEMineHeaderLiveCer,
    YZEMineHeaderLiveCerCenter,
    YZEMineHeaderInvite,
    YZEMineHeaderStartLive,
    YZEMineHeaderActivityCenter,
    YZEMineHeaderSkillLevel,
    YZEMineHeaderSkillMgr,
    YZEMineHeaderSkillTask,
    YZEMineHeaderSkillOrderList,
    YZEMineHeaderFansTeam,
    YZEMineHeaderLsj,
    YZEMineHeaderGuild,
    YZEMineHeaderOpinion,
    YZEMineHeaderGiftWall,
};

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_XZMineView;

@protocol XZMineViewDelegate <NSObject>

- (void)qyFuncMineViewDidTouchEventWithButtonType:(XZMineHeaderButtonType)type;

@end

@interface QYCLA_XZMineView : UIView

@property (nonatomic, weak) id<XZMineViewDelegate> delegate;

- (void)qyFunc_updateHeaderView;

@property(nonatomic, copy) void (^changeHeight)(void);


@end

NS_ASSUME_NONNULL_END
