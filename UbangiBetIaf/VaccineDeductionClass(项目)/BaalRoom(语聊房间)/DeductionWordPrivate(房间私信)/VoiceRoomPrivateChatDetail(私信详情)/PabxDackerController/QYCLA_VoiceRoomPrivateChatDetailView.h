
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_PrivateChatListBaseModel;
@interface QYCLA_VoiceRoomPrivateChatDetailView : UIViewController

@property (nonatomic,copy)  NSString *user_id;

@property (nonatomic, copy) NSString *qyParm_user_show_new;
@property (nonatomic, copy) NSString *qyParm_user_show_agent;



@property(nonatomic, strong) QYCLA_PrivateChatListBaseModel *userModel;

@property (nonatomic, copy) void (^qyParm_updateHandler)(void);

- (void)qyFunc_showView;

- (void)qyFunc_hideView;
@end

NS_ASSUME_NONNULL_END
