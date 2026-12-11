
// Copy from QYCLA_RoomRedEnvelopesVC

#import <UIKit/UIKit.h>
#import "JXCategoryListContainerView.h"

typedef enum : NSUInteger {
    SendRedVCTypeFullService,
    SendRedVCTypeRoom,
    SendRedVCTypePrivate,
} SendRedVCType ;

NS_ASSUME_NONNULL_BEGIN

@interface NewRoomRedEnvelopesVC : UIViewController<JXCategoryListContentViewDelegate>

@property (nonatomic, assign) SendRedVCType redVCType;

@property (nonatomic, copy) NSString *qyParm_room_online_count;
@property (nonatomic, copy) NSString *room_id;


@property (nonatomic, copy) NSString *user_id;
@property (nonatomic, copy) NSString *user_avatar;
@property (nonatomic, copy) NSString *user_nickname;

@end

NS_ASSUME_NONNULL_END
