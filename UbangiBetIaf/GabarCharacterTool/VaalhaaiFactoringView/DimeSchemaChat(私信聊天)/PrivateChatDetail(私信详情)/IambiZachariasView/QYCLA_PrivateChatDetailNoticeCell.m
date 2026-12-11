
#import "QYCLA_PrivateChatDetailNoticeCell.h"

@interface QYCLA_PrivateChatDetailNoticeCell ()
@property (nonatomic, assign) BOOL qyParm_isFollow;
@property (nonatomic, weak) YYLabel *qyParm_tipsLabel;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, strong) QYCLA_PrivateChatDetailNoticeLayout *layout;

@end


static NSString * const reuseId = @"QYCLA_PrivateChatDetailNoticeCell";
@implementation QYCLA_PrivateChatDetailNoticeCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView  {
    QYCLA_PrivateChatDetailNoticeCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailNoticeCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}


- (void)qyFunc_otherConfig {
    
  [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_followUser:) name:qyParm_MCOFollowUserSuccessNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_cancelFollowUser:) name:qyParm_MCOCancelFollowUserNotification object:nil];
    
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];

    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kWhiteColor;
    [self.contentView addSubview:containerView];
    self.containerView = containerView;
  
    
    YYLabel *qyParm_tipsLabel = [[YYLabel alloc] init];
    qyParm_tipsLabel.textVerticalAlignment = YYTextVerticalAlignmentCenter;
    [containerView addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;
    
    kWeakObj(self);
    qyParm_tipsLabel.highlightTapAction = ^(UIView *containerView, NSAttributedString *text, NSRange range, CGRect rect) {
        kStrongObj(self);
        [self qyFunc_touchInLabel:(YYLabel *)containerView textRange:range];
    };
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    self.layout = (QYCLA_PrivateChatDetailNoticeLayout *)layout;
    [super qyFunc_setCellDataWithLayout:layout];
    
    self.qyParm_tipsLabel.textLayout = self.layout.qyParm_contentTextLayout;
    
    self.qyParm_avatarView.hidden = YES;
    
  
}

- (void)qyFunc_touchInLabel:(YYLabel *)label textRange:(NSRange)textRange {
    
    NSAttributedString *text = label.textLayout.text;
    if (textRange.location >= text.length) return;
    YYTextHighlight *qyParm_highlight = [text yy_attribute:YYTextHighlightAttributeName atIndex:textRange.location];
    NSDictionary *info = qyParm_highlight.userInfo;
    if (info.count == 0) return;
  
    QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = self.layout.qyParm_chatModel;
    
    
    if (info[NOTICE_SEND_GIFT]) {
        

        NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
        userInfo[@"user_id"] = qyParm_chatModel.fromUser.user_id;



        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPrivateChatNoticeGiftNotification object:userInfo];
    }
    
    if (info[NOTICE_FOLLOW]) {
      
        if (self.qyParm_isFollow == YES) {
            [Toast showTipsViewWithString:@"你已经关注过ta啦！"];
            return;
        }
        
        
        [QYCLA_CommonRequestManager qyFunc_followUserWithUser_id:qyParm_chatModel.fromUser.user_id qySucHandler:^(id  _Nonnull responseObject) {
            
            
        }];
      
    } 
}


- (void)qyFunc_followUser:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_id = [data valueForKey:@"user_id"];



    
    QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = self.layout.qyParm_chatModel;
    
    if ([user_id isEqualToString:qyParm_chatModel.fromUser.user_id]) {
        
        self.qyParm_isFollow = YES;
    
    }
    
}


- (void)qyFunc_cancelFollowUser:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    NSString *user_id = [data valueForKey:@"user_id"];



    
    QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = self.layout.qyParm_chatModel;
    
    if ([user_id isEqualToString:qyParm_chatModel.fromUser.user_id]) {
        self.qyParm_isFollow = NO;;
    }
    
}



- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_tipsLabel.frame = self.layout.qyParm_contentLabelLayout;
    
    self.containerView.frame = self.layout.qyParm_containerViewLayout;
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
}

@end
