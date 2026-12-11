
typedef NS_ENUM(NSInteger, HNZoneDetailSelectStyle) {
    HNZoneDetailSelectComment,
    HNZoneDetailSelectGift,
    HNZoneDetailSelectLiked
};


#import "ZFPlayer.h"

NS_ASSUME_NONNULL_BEGIN
@class HNZoneModel;
@interface QYCLA_HNZoneDetailPageController : UIViewController

@property (nonatomic, assign) HNZoneDetailSelectStyle qyParm_selectStyle;
@property (nonatomic, copy) NSString *qyParm_posts_id;
@property (nonatomic, strong) HNZoneModel *qyParm_listZoneModel;
@property (nonatomic, copy) void (^qyParm_deleteHandler)(void);
@property (nonatomic, copy) void (^qyParm_returnHandler)(HNZoneModel *newestZoneModel);


@end

NS_ASSUME_NONNULL_END
