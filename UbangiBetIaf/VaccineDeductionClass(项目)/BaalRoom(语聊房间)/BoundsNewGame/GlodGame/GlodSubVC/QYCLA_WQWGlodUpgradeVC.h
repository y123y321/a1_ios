
#import <UIKit/UIKit.h>
#import <JXPagerView.h>

NS_ASSUME_NONNULL_BEGIN
@class WAlchemyItems;
@interface QYCLA_WQWGlodUpgradeVC : UIViewController<JXPagerViewListViewDelegate>

@property(nonatomic, copy) NSString *selected_alchemy_gift_setting_id;
@property(nonatomic, strong) WAlchemyItems *selectModel;

@property(nonatomic, copy) NSString *room_id;


@property(nonatomic, copy) void (^backData)(NSString *rule,NSString *own_material);
@property(nonatomic, copy) void (^backArrayData)(NSArray *data);


- (void)qyFunc_getData;
@end

NS_ASSUME_NONNULL_END
