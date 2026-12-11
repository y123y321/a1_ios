
#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface MsgTopRoomModel : NSObject
@property (nonatomic , copy) NSString              * user_avatar;
@property (nonatomic , copy) NSString              * qyParm_room_host_user_id;
@property (nonatomic , copy) NSString              * user_nickname;
@property (nonatomic , copy) NSString              * category;
@property (nonatomic , copy) NSString              * room_id;

@end


@interface QYCLA_MessageBaseController : UIViewController<JXCategoryListContentViewDelegate>


- (void)qyFunc_ignoreAll;

@end

NS_ASSUME_NONNULL_END
