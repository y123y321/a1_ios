
#import "QYCLA_ImagePickerController.h"
#import "QYCLA_PrivateChatDetailBaseModel.h"
#import "QYCLA_PrivateChatDetailBaseLayout.h"
NS_ASSUME_NONNULL_BEGIN

@class XZGiftItemBaseModel,QYCLA_UserModel;

@interface QYCLA_PrivateChatDetailBaseController : QYCLA_ImagePickerController<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;


@property (nonatomic,copy)  NSString *user_id;
@property(nonatomic, strong) QYCLA_UserModel *userModel;

//@property (nonatomic,copy)  NSString *user_nickname;
//@property (nonatomic, copy) NSString *user_avatar;
//@property (nonatomic, strong) YZEUserBubbleModel *qyParm_to_user_bubble;
//@property (nonatomic, copy) NSString *qyParm_to_user_avatar_frame;


@property (nonatomic, copy) void (^qyParm_updateUnread)(void);
@property (nonatomic, copy) void (^qyParm_endRefresh)(void);
@property (nonatomic, copy) void (^qyParm_megBackBlock)(QYCLA_PrivateChatDetailBaseModel *messageModel);



- (void)qyFunc_setUpView;

- (void)qyFunc_tableViewClickEvent;

- (void)qyFunc_scrollToBottomWithAnimated:(BOOL)animated;

- (void)qyFunc_homePageFollowStatus:(NSString *)qyParm_follow;

- (QYCLA_PrivateChatDetailBaseLayout *)qyFunc_addModelToArrayWithModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel;

- (void)qyFunc_sendMessageWithParameters:(NSMutableDictionary *)parameters;
- (void)qyFunc_sendMessageWithHi;
- (void)qyFunc_sendMessageWithText:(NSString *)text;
- (void)qyFunc_sendMessageWithPhoto;
- (void)qyFunc_taskPhoto;
- (void)qyFunc_sendMessageWithVoicePath:(NSString *)voicePath;
- (void)qyFunc_sendMessageWithVideo;
- (void)qyFunc_sendGiftUrlString:(XZGiftItemBaseModel *)model;


- (void)qyFunc_sendMessageWithHiMsg:(NSString *)msg;
@end

NS_ASSUME_NONNULL_END
