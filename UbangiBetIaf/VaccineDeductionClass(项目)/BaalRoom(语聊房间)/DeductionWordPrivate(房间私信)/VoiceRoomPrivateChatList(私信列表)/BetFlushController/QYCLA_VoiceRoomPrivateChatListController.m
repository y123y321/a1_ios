
#import "QYCLA_VoiceRoomPrivateChatListController.h"
#import "QYCLA_VoiceRoomPrivateChatListCell.h"
#import "QYCLA_VoiceRoomPrivateChatDetailView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_MsrMessageRoomView.h"

@interface QYCLA_VoiceRoomPrivateChatListController ()
@property (nonatomic, weak) QYCLA_VoiceRoomPrivateChatDetailView *qyParm_chatListView;
@property(nonatomic, weak) UIView *msrheadView;
@property(nonatomic, strong) QYCLA_MsrMessageRoomView *msrRoomView;

@property(nonatomic, assign) BOOL isMsr;
@end

@implementation QYCLA_VoiceRoomPrivateChatListController

- (void)viewDidLoad {
    self.qyParm_defaultY = 0;
    [super viewDidLoad];
   
    [self.tableView registerClass:[UITableViewHeaderFooterView class] forHeaderFooterViewReuseIdentifier:kHMD("tabhead")];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.bottom.equalTo(self.view);
    }];

}

- (void)qyFunc_addRouter {
    [super qyFunc_addRouter];
    kWeakObj(self);
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOIgnoreAllDialogRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        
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
    }];
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCODeleteDialogRouter toHandler:^(NSDictionary *routerParameters) {
        kStrongObj(self);
        NSDictionary *userInfo = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        NSString *user_id = [userInfo valueForKey:@"user_id"];

        for (QYCLA_PrivateChatListBaseLayout *layout in self.dataSourceArray) {
            if ([layout.qyParm_baseModel.user_id isEqualToString:user_id]) {
                [self.dataSourceArray removeObject:layout];
                [self.tableView reloadData];
                return ;
            }
        }
    }];
    
    
    [QYCLA_MGJRouter registerURLPattern:qyParm_MCOMessageDialogReadedRouter toHandler:^(NSDictionary *routerParameters) {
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

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
   
    QYCLA_VoiceRoomPrivateChatListCell *cell = [QYCLA_VoiceRoomPrivateChatListCell qyFunc_cellWithTableView:tableView];
    
    QYCLA_PrivateChatListBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    [cell qyFunc_setCellDataWithLayout:layout];
    kWeakObj(self);
    cell.qyParm_avatarTouchHandler = ^{
        kStrongObj(self);
        [self qyFunc_avatarTouchWithUser_id:layout.qyParm_baseModel.user_id];
    };
    
    return cell;
}


- (void)qyFunc_avatarTouchWithUser_id:(NSString *)user_id {
    
    NSMutableDictionary *data = [NSMutableDictionary dictionary];
    data[@"user_id"] = user_id;



    
    [QYCLA_MGJRouter openURL:qyParm_MCORoomTouchHomePageRouter withUserInfo:[data copy] completion:nil];
    
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    __block QYCLA_PrivateChatListBaseLayout *layout = self.dataSourceArray[indexPath.row];
    QYCLA_PrivateChatListBaseModel *qyParm_chatModel = layout.qyParm_baseModel;
    
    if (self.clickCell) {
        self.clickCell(qyParm_chatModel.unread);
    }

    QYCLA_VoiceRoomPrivateChatDetailView *qyParm_chatListView = [[QYCLA_VoiceRoomPrivateChatDetailView alloc] init];
    qyParm_chatListView.qyParm_user_show_new = qyParm_chatModel.user_show_new;
    qyParm_chatListView.qyParm_user_show_agent = qyParm_chatModel.user_agent_category;
    qyParm_chatListView.user_id = qyParm_chatModel.user_id;
    qyParm_chatListView.userModel = qyParm_chatModel;
    qyParm_chatListView.view.frame = vc.view.bounds;
    [vc addChildViewController:qyParm_chatListView];
    [vc.view addSubview:qyParm_chatListView.view];
    self.qyParm_chatListView = qyParm_chatListView;
    
    [qyParm_chatListView qyFunc_showView];
    
    kWeakObj(self);
    qyParm_chatListView.qyParm_updateHandler = ^{
        
        kStrongObj(self);
        
        qyParm_chatModel.unread = @"0";
        [layout qyFunc_layoutWithModel:qyParm_chatModel];

        [self.tableView reloadRowAtIndexPath:indexPath withRowAnimation:UITableViewRowAnimationNone];
        NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
        userInfo[@"user_id"] = qyParm_chatModel.user_id;
        [QYCLA_MGJRouter openURL:qyParm_MCOVoiceRoomDialogReadedRouter withUserInfo:[userInfo copy] completion:nil];
        
    };
}

- (void)qyFunc_hideView {
     [self.qyParm_chatListView qyFunc_hideView];
}


- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    
    if (self.isMsr) {
        return [UIView new];
    }
    UITableViewHeaderFooterView *view = [tableView dequeueReusableHeaderFooterViewWithIdentifier:kHMD("tabhead")];
    if (![view viewWithTag:88]) {
        UIView *sbView = [UIView new];
        sbView.tag = 88;
        self.msrheadView = sbView;
        [view.contentView addSubview:sbView];
        [sbView whc_AutoSize:0 top:0 right:0 bottom:0];
        [sbView addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(touchMsrMsg)]];
        
        
        UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("msg_msr")];

        [sbView addSubview:img1];
        img1.whc_SizeWH(kScaleWidth(50)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(18));

        UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelSemiboldFont(15)];
        [sbView addSubview:lab1];
        lab1.text = @"陌生人消息";
        
        
        UILabel *qyParm_contentLabel = [UILabel newLabByColor:kTitleColor666  font:kGlobelMediumFont(12)];
        qyParm_contentLabel.text = @"暂无消息";
        [sbView addSubview:qyParm_contentLabel];
        
        UILabel *qyParm_timeLabel = [UILabel newLabByColor:kTitleColor666 font:kGlobelMediumFont(12)];
        qyParm_timeLabel.textAlignment = NSTextAlignmentRight;
        [sbView addSubview:qyParm_timeLabel];

        UILabel *qyParm_unreadLabel = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(10)];
        qyParm_unreadLabel.backgroundColor = [UIColor redColor];
        qyParm_unreadLabel.textAlignment = NSTextAlignmentCenter;
        [sbView addSubview:qyParm_unreadLabel];
        qyParm_unreadLabel.layer.cornerRadius = kScaleWidth(7.5);
        qyParm_unreadLabel.layer.masksToBounds = true;
        qyParm_unreadLabel.hidden = true;
        
        lab1.whc_TopSpaceEqualViewOffset(img1, kScaleWidth(2)).whc_LeftSpaceToView(kScaleWidth(16), img1);
        qyParm_timeLabel.whc_RightSpace(kMargin16).whc_CenterYToView(0, lab1);
        qyParm_contentLabel.whc_LeftSpaceEqualView(lab1).whc_TopSpaceToView(kScaleWidth(8), lab1).whc_RightSpace(kScaleWidth(50));
        qyParm_unreadLabel.whc_RightSpace(kMargin16).whc_Height(kScaleWidth(15)).whc_CenterYToView(0, qyParm_contentLabel).whc_WidthAuto().whc_Width(kScaleWidth(15)).whc_GreaterOrEqual();

        qyParm_timeLabel.tag = 1111;
        qyParm_unreadLabel.tag = 1112;
        qyParm_contentLabel.tag = 1113;



    }
    
    return view;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    if (self.isMsr) {
        return 0.01;
    }
    return kScaleWidth(80);;
}

- (void)touchMsrMsg {
    QYCLA_MsrMessageRoomView *view = [QYCLA_MsrMessageRoomView new];
    MJWeakSelf;
    [view setClickCell:^(NSString * _Nonnull unread) {
        if (weakSelf.msrheadView) {
            UILabel *lab2 = [weakSelf.msrheadView viewWithTag:1112];
            NSString *text = [lab2.text stringByReplacingOccurrencesOfString:@"+" withString:@""];

            if (unread.isNotBlank) {
                if (text.integerValue - unread.integerValue > 0) {
                    NSInteger count = text.integerValue - unread.integerValue;
                    text = @(count).stringValue;
                }else{
                    text = @"0";

                }
            }
            [weakSelf reloadUnread:text :lab2];
        }
    }];
    [view setCleanUnread:^{
        if (weakSelf.msrheadView) {
            UILabel *lab2 = [weakSelf.msrheadView viewWithTag:1112];
            [weakSelf reloadUnread:@"0" :lab2];

        }
    }];

    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    [vc.view addSubview:view];
    self.msrRoomView = view;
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
            str1 = @"99+";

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


@end
