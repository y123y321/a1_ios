
#import "QYCLA_DefaultPageController.h"
#import "QYCLA_PrivateChatListBaseCell.h"
#import "QYCLA_PrivateChatListBaseLayout.h"
#import "QYCLA_PrivateChatListBaseModel.h"
#import <ImSDK/ImSDK.h>
#import "QYCLA_PrivateChatDetailBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_PrivateChatListBaseController : QYCLA_DefaultPageController<UITableViewDataSource, UITableViewDelegate>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, assign) CGFloat qyParm_defaultY;
@property (nonatomic, strong) UIColor *nicknameNormalColor;
@property (nonatomic, strong) UIColor *contentNormalColor;
@property(nonatomic, copy) NSString *msgUrl;

@property(nonatomic, strong) NSDictionary *msrMsg;
@property(nonatomic, copy) void (^cleanUnread)(void);


- (void)qyFunc_updateWithLayout:(QYCLA_PrivateChatListBaseLayout *)layout messageModel:(QYCLA_PrivateChatDetailBaseModel *)messageModel;

- (void)qyFunc_showDefaultPageWithNetworkStatus:(BOOL)status;

- (void)qyFunc_avatarTouchWithUser_id:(NSString *)user_id;

- (void)qyFunc_addRouter;

- (void)qyFunc_getData;

@property(nonatomic, copy) void (^qyParm_refreshBlock)(void);

@property(nonatomic, assign) BOOL hideStranger;

@property(nonatomic, copy) void (^clickCell)(NSString *unread);


@end

NS_ASSUME_NONNULL_END
