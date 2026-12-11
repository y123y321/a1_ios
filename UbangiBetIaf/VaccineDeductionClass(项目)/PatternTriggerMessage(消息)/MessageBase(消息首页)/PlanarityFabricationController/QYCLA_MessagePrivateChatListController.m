
#import "QYCLA_MessagePrivateChatListController.h"
#import "QYCLA_MessagePrivateChatDetailController.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_MessagePrivateChatListController ()

@property(nonatomic, weak) UIView *msrheadView;

@property(nonatomic, assign) BOOL isMsr;
@end

@implementation QYCLA_MessagePrivateChatListController

- (void)viewDidLoad {
    
    self.qyParm_defaultY = kScaleWidth(300);
    [super viewDidLoad];
    
    [self.tableView registerClass:[UITableViewHeaderFooterView class] forHeaderFooterViewReuseIdentifier:kHMD("tabhead")];


    if (self.isMsr) {
        self.gk_navRightBarButtonItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_ignoreAll1) titleColor:kTitleColor666 titleFont:kGlobelRegularFont(12) title:@"一键已读"];
        self.gk_navTitle = @"陌生人消息";
    }
    
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        if (self.isMsr) {
            make.top.mas_equalTo(kNavigationBarHeight);
        }else{
            make.top.equalTo(self.view);
        }
        make.left.right.bottom.equalTo(self.view);
    }];
}

- (void)qyFunc_ignoreAll1 {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_cleanMsrAllUnreadWithParameters:@{} qySucHandler:^(id  _Nonnull responseObject) {
        [weakSelf qyFunc_ignoreAll];
    }];
}


- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    
}

- (void)qyFunc_addRouter {
    [super qyFunc_addRouter];
    
    kWeakObj(self);
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOVoiceRoomDialogReadedRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        NSString *user_id = [userInfo valueForKey:@"user_id"];



        
        for (QYCLA_PrivateChatListBaseLayout *layout in self.dataSourceArray) {
            
            if ([layout.qyParm_baseModel.user_id isEqualToString:user_id]) {
                
                QYCLA_PrivateChatListBaseModel *qyParm_baseModel = layout.qyParm_baseModel;
                
                qyParm_baseModel.unread = @"0";




                
                [layout qyFunc_layoutWithModel:qyParm_baseModel];
                
                [self.tableView reloadData];
                
                return ;
                
            }
        }
        
        
    }];
    
}

-(void)scrollViewDidScroll:(UIScrollView *)scrollView {
  if (scrollView == self.tableView)
  {
      CGFloat sectionHeaderHeight = kScaleWidth(80);
      if (scrollView.contentOffset.y <= sectionHeaderHeight&&scrollView.contentOffset.y >= 0) {
          scrollView.contentInset = UIEdgeInsetsMake(-scrollView.contentOffset.y, 0, 0, 0);
      } else if (scrollView.contentOffset.y >= sectionHeaderHeight) {
          scrollView.contentInset = UIEdgeInsetsMake(-sectionHeaderHeight, 0, 0, 0);
      }
  }
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    UITableViewCell *cell = [super tableView:tableView cellForRowAtIndexPath:indexPath];
    cell.backgroundColor = [UIColor clearColor];
    cell.contentView.backgroundColor = [UIColor clearColor];
    return cell;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    return [UIView new];
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{

    return 0.0001;
}



- (void)setMsrMsg:(NSDictionary *)msrMsg{
    [super setMsrMsg:msrMsg];
    
    if (self.msrheadView) {
        UILabel *lab1 = [self.msrheadView viewWithTag:1111];
        UILabel *lab2 = [self.msrheadView viewWithTag:1112];
        UILabel *lab3 = [self.msrheadView viewWithTag:1113];
        if ([msrMsg objectForKey:@"content"]) {

            lab3.text = [msrMsg objectForKey:@"content"];

            if (lab3.text.length == 0) {
                lab3.text = @"暂无消息";
            }
        }
        if ([msrMsg objectForKey:@"time"]) {

            NSString *str1 = [NSString stringWithFormat:@"%@",[msrMsg objectForKey:@"time"]];
            if (str1.isNotBlank && ![str1 isEqualToString:@"0"]) {

                lab1.text = [str1 qyFunc_returnChatDateFromTimeStamp2];
            }else{
                lab1.text = @"";

            }
        }
        if ([msrMsg objectForKey:@"unread_num"]) {

            [self reloadUnread:[msrMsg objectForKey:@"unread_num"] :lab2];

        }
    }
}
- (void)reloadUnread:(NSString *)unread :(UILabel *)lab2{
    NSString *str1 = [NSString stringWithFormat:@"%@",unread];
    if (str1.isNotBlank && ![str1 isEqualToString:@"0"]) {

        if ([str1 isEqualToString:@"+1"]) {

            NSString *text3 = lab2.text;
            if (!text3.isNotBlank) {
                str1 = @"1";

            }else{
                str1 = @(text3.integerValue + 1).stringValue;
            }
        }
        if (str1.integerValue > 99) {
            str1 = @"99+ ";

        }
        lab2.text = str1;
        

        lab2.hidden = false;
    }else{
        lab2.hidden = true;
        lab2.text = @"";

    }
}

- (void)setMsgUrl:(NSString *)msgUrl{
    [super setMsgUrl:msgUrl];
    self.isMsr = true;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
    __block QYCLA_PrivateChatListBaseLayout *layout = self.dataSourceArray[indexPath.row];
    QYCLA_PrivateChatListBaseModel *qyParm_chatModel = layout.qyParm_baseModel;
    
    if (self.clickCell) {
        self.clickCell(qyParm_chatModel.unread);
    }
    
    QYCLA_MessagePrivateChatDetailController *qyParm_chat =             [QYCLA_YZEGlobalTool qyFunc_pushPrivateChat:qyParm_chatModel.user_id];

//    qyParm_chat.user_id = qyParm_chatModel.user_id;
//    qyParm_chat.user_nickname = qyParm_chatModel.user_nickname;
//    qyParm_chat.user_avatar = qyParm_chatModel.user_avatar;
//    qyParm_chat.qyParm_to_user_bubble = qyParm_chatModel.user_bubble_info;
//    qyParm_chat.qyParm_to_user_avatar_frame = qyParm_chatModel.user_frame_source;
//    [self.navigationController pushViewController:qyParm_chat animated:YES];
    
    kWeakObj(self);
    qyParm_chat.qyParm_updateUnread = ^{
        kStrongObj(self);
        
        qyParm_chatModel.unread = @"0";

        [layout qyFunc_layoutWithModel:qyParm_chatModel];
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
        userInfo[@"user_id"] = qyParm_chatModel.user_id;

        [QYCLA_MGJRouter openURL:qyParm_MCOMessageDialogReadedRouter withUserInfo:[userInfo copy] completion:nil];
    };
    
    qyParm_chat.qyParm_megBackBlock = ^(QYCLA_PrivateChatDetailBaseModel * _Nonnull messageModel) {
        kStrongObj(self);
        [self qyFunc_updateWithLayout:layout messageModel:messageModel];
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
    };
    
    
    qyParm_chat.remarkHandler = ^(NSString * _Nonnull remark) {
        kStrongObj(self);
        qyParm_chatModel.user_nickname = remark;
        [layout qyFunc_layoutWithModel:qyParm_chatModel];
        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
    };
}


- (BOOL)tableView:(UITableView *)tableView canEditRowAtIndexPath:(NSIndexPath *)indexPath
{
    return YES;
}

- (NSArray<UITableViewRowAction *> *)tableView:(UITableView *)tableView editActionsForRowAtIndexPath:(NSIndexPath *)indexPath {

    MJWeakSelf

    NSMutableArray *arr = @[].mutableCopy;
    
    UITableViewRowAction *action1 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:@"删除" handler:^(UITableViewRowAction * _Nonnull action, NSIndexPath * _Nonnull indexPath) {
        [weakSelf deleteCell:indexPath];
    }];
    action1.backgroundColor = kRed2Color;
    
    [arr addObject:action1];
    
    
    if (!self.isMsr) {
        QYCLA_PrivateChatListBaseLayout *layout = self.dataSourceArray[indexPath.row];
        BOOL isTop = false;
        if (layout.qyParm_baseModel.user_chat_dialog_top_time.isNotBlank && layout.qyParm_baseModel.user_chat_dialog_top_time.integerValue > 0) {
            isTop = true;
        }
        
        UITableViewRowAction *action0 = [UITableViewRowAction rowActionWithStyle:UITableViewRowActionStyleNormal title:isTop?@"取消置顶":@"置顶" handler:^(UITableViewRowAction * _Nonnull action, NSIndexPath * _Nonnull indexPath) {
            [weakSelf setTopCell:indexPath isFlg:isTop];
        }];
        action0.backgroundColor = isTop?kColor(0xD0CECB):kYellow2Color;
        
        [arr addObject:action0];
    }
    
    
    return arr;
}



- (void)setTopCell:(NSIndexPath *)indexPath isFlg:(BOOL)isTop{
    QYCLA_PrivateChatListBaseLayout *layout = self.dataSourceArray[indexPath.row];

    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_MsgSetTopWithParameters:@{kHMD("top_flg"):isTop?@"N":@"Y",kHMD("to_user_id"):layout.qyParm_baseModel.user_id} qySucHandler:^(id  _Nonnull responseObject) {

        NSString *str = [NSString stringWithFormat:@"%@",responseObject[@"top_time"]];
        layout.qyParm_baseModel.user_chat_dialog_top_time = str;

        [weakSelf.dataSourceArray removeObject:layout];
        if (isTop) {
            NSInteger index = 0;
            for (int i = 0; i<weakSelf.dataSourceArray.count; i++) {
                QYCLA_PrivateChatListBaseLayout *layout2 = weakSelf.dataSourceArray[i];
                if (layout2.qyParm_baseModel.user_chat_dialog_top_time.isNotBlank && layout2.qyParm_baseModel.user_chat_dialog_top_time.integerValue > 0) {
                    index = i+1;
                }else{
                    if (layout2.qyParm_baseModel.update_time.integerValue < layout.qyParm_baseModel.update_time.integerValue) {
                        index = i;
                        break;
                    }
                }
            }
            [weakSelf.dataSourceArray insertObject:layout atIndex:index];
        }else{
            NSInteger index = 0;
            for (int i = 0; i<weakSelf.dataSourceArray.count; i++) {
                QYCLA_PrivateChatListBaseLayout *layout2 = weakSelf.dataSourceArray[i];
                if (layout2.qyParm_baseModel.user_chat_dialog_top_time.isNotBlank && layout2.qyParm_baseModel.user_chat_dialog_top_time.integerValue > 0) {
                    index = i+1;
                    if (layout2.qyParm_baseModel.update_time.integerValue < layout.qyParm_baseModel.update_time.integerValue) {
                        index = i;
                        break;
                    }
                }else{
                    break;
                }
            }
            [weakSelf.dataSourceArray insertObject:layout atIndex:index];
        }
        [weakSelf.tableView reloadData];
    }];
}

- (void)deleteCell:(NSIndexPath *)indexPath {
    QYCLA_PrivateChatListBaseLayout *layout = self.dataSourceArray[indexPath.row];
    QYCLA_PrivateChatListBaseModel *qyParm_chatModel = layout.qyParm_baseModel;

    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = qyParm_chatModel.user_id;

    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_removeDialogWithUser_id:qyParm_chatModel.user_id qySucHandler:^{
        [[TIMManager sharedInstance] deleteConversation:TIM_C2C receiver:qyParm_chatModel.user_id];
        NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
        userInfo[@"user_id"] = qyParm_chatModel.user_id;

        [QYCLA_MGJRouter openURL:qyParm_MCODeleteDialogRouter withUserInfo:[userInfo copy] completion:nil];

        dispatch_async(dispatch_get_main_queue(), ^{
            [self.tableView beginUpdates];
            [self.dataSourceArray removeObject:layout];
            [self.tableView deleteRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationFade];
            [self.tableView endUpdates];
        });
    }];

}


- (void)qyFunc_ignoreAll {
    
    for (QYCLA_PrivateChatListBaseLayout *layout in self.dataSourceArray) {
        
        QYCLA_PrivateChatListBaseModel *qyParm_baseModel = layout.qyParm_baseModel;
        
        qyParm_baseModel.unread = @"0";

        [layout qyFunc_layoutWithModel:qyParm_baseModel];


    }
    if (self.msrheadView) {
        UILabel *lab2 = [self.msrheadView viewWithTag:1112];
        [self reloadUnread:@"0" :lab2];

    }
    [self.tableView reloadData];
}


@end

