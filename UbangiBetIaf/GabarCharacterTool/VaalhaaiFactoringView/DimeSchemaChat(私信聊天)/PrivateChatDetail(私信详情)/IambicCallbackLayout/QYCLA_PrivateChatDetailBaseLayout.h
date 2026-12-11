#define AVATAR_CONTENT_HORIZONTAL_PADDING  kScaleWidth(15)
#define AVATAR_CONTENT_VERTICAL_PADDING  kScaleWidth(0)
#define AVATAR_PHOTO_PADDING  kScaleWidth(8)
#define CELL_PADDING  kScaleWidth(15)
#define STATUS_WIDTH  kScaleWidth(18)
#define STATUS_HEIGHT  kScaleWidth(19)
#import <Foundation/Foundation.h>
#import "QYCLA_PrivateChatDetailBaseModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PrivateChatDetailBaseLayout : NSObject

@property (nonatomic, assign, readonly) CGRect qyParm_timeLabelLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_avatarImageViewLayout;
@property (nonatomic, assign, readonly) CGRect qyParm_statusLayout;
@property (nonatomic, assign, readonly) BOOL qyParm_isSendBySelf;
@property (nonatomic, strong, readonly) NSURL *qyParm_avatarUrl;
@property (nonatomic, copy, readonly) NSString *qyParm_timeString;
@property (nonatomic, strong, readonly) QYCLA_UserModel *userInfo;
@property (nonatomic, strong, readonly) HNPrivateChatUserModel *qyParm_fromUser;
@property (nonatomic, strong, readonly) HNPrivateChatUserModel *qyParm_toUser;
@property (nonatomic, strong) QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel;
@property (nonatomic, assign, readonly) CGFloat cellHeight;



- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel;

@end

NS_ASSUME_NONNULL_END









