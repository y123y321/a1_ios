
#import <UIKit/UIKit.h>
#import "QYCLA_CustomButton.h"
#import "QYCLA_HNZoneLayout.h"
#import "QYCLA_ZoneVideoContentView.h"

@class QYCLA_AvatarView;
typedef NS_ENUM(NSInteger, TTZZoneDetailViewClickType) {
    TTZZoneDetailViewClickAvatar,
    TTZZoneDetailViewClickVideo,
    TTZZoneDetailViewClickLike,
    TTZZoneDetailViewClickGift,
    
    TTZZoneDetailViewClickMore,
    TTZZoneDetailViewClickVoice
//    TTZZoneDetailViewClickChange
};

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_HNZoneContainerView : UIView

@property (nonatomic, weak) QYCLA_AvatarView *qyParm_avatarView;;

@property (nonatomic, weak) UIButton *qyParm_moreButton;
//置顶
@property (nonatomic, weak) UILabel *qyParm_topLab;
//时间
@property (nonatomic, weak) UILabel *qyParm_timeLabel;

@property (nonatomic, copy) void (^qyParm_clickHandler)(QYCLA_HNZoneLayout *layout, TTZZoneDetailViewClickType type, QYCLA_HNZoneContainerView *containerView);


@property (nonatomic, copy) void (^qyParm_tagClickHandler)(id model);

- (void)qyFunc_setViewDataWithLayout:(QYCLA_HNZoneLayout *)layout;

- (void)qyFunc_followButtonClick;

@end

NS_ASSUME_NONNULL_END
