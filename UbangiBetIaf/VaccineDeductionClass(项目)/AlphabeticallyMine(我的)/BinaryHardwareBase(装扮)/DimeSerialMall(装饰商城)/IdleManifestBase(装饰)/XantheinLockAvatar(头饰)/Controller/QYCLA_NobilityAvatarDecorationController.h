
#import "QYCLA_DefaultPageController.h"
#import "JXCategoryListContainerView.h"

typedef NS_ENUM(NSInteger, YZENobilityCategory) {
    YZENobilityAvatar,
    YZENobilitySound,
    YZENobilityEntrance,
    YZENobilityMount,
    YZENobilityBubble,
    YZENobilityHomePage,
    YZENobilityTitle
    
};

NS_ASSUME_NONNULL_BEGIN


@interface QYCLA_NobilityAvatarDecorationController : QYCLA_DefaultPageController<JXCategoryListContentViewDelegate>

@property (nonatomic, assign) YZENobilityCategory category;

@end

NS_ASSUME_NONNULL_END
