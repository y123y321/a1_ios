
#import "QYCLA_VoiceRoomPrivateChatDetailController.h"
#import "QYCLA_PrivateChatDetailBaseCell.h"
#import "QYCLA_HNPrivateChatInputController.h"


@interface QYCLA_VoiceRoomPrivateChatDetailController ()<YZEPrivateChatDetailBaseCellDelegate>


@end

@implementation QYCLA_VoiceRoomPrivateChatDetailController



- (void)viewDidLoad {
    [super viewDidLoad];
   

    
}

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

- (void)qyFunc_cell:(QYCLA_PrivateChatDetailBaseCell *)cell didTouchAvatarWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout indexPath:(NSIndexPath *)indexPath {
    
    QYCLA_PrivateChatDetailBaseModel *model = layout.qyParm_chatModel;
    NSMutableDictionary *data = [NSMutableDictionary dictionary];
    data[@"user_id"] = model.fromUser.user_id;
    [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchHomePageRouter withUserInfo:[data copy] completion:nil];
}

- (void)qyFunc_tableViewClickEvent {
    if (self.qyParm_touchHandler) {
        self.qyParm_touchHandler();
    }
}

@end
