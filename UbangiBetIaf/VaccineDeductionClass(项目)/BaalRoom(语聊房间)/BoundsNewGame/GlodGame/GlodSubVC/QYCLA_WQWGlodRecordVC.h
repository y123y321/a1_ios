
#import <UIKit/UIKit.h>
#import <JXPagerView.h>

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_WQWGlodRecordVC : UIViewController<JXPagerViewListViewDelegate>
@property(nonatomic, copy) NSString *room_id;

@property(nonatomic, copy) void (^backData)(NSString *rule,NSString *own_material);
- (void)qyFunc_getData;

@end

NS_ASSUME_NONNULL_END
