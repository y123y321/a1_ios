
#import "QYCLA_PrivateChatDetailOrderCell.h"



@interface QYCLA_PrivateChatDetailOrderCell ()
@property (nonatomic, weak) YYLabel *qyParm_tipsLabel;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, strong) QYCLA_PrivateChatDetailOrderLayout *qyParm_orderLayout;

@property (nonatomic, weak) UIButton *qyParm_leftBtn;
@property (nonatomic, weak) UIButton *qyParm_rightBtn;

@property (nonatomic, weak) UIButton *bottomBtn;


@end


static NSString * const reuseId = @"QYCLA_PrivateChatDetailOrderCell";
@implementation QYCLA_PrivateChatDetailOrderCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView  {
    QYCLA_PrivateChatDetailOrderCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailOrderCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}



- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];

    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self.contentView addSubview:containerView];
    self.containerView = containerView;
  
    UIButton *bottomBtn = [UIButton qyFunc_navigationbarButtonWithTarget:self action:@selector(btnClick:) titleColor:kColor(0xFFFFFF) backgroundColor:kThemeColor titleFont:kGlobelRegularFont(11) title:@" 立即服务 "];
    [containerView addSubview:bottomBtn];
    self.bottomBtn = bottomBtn;
    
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
                         
- (void)btnClick:(UIButton *)sender {
    if (sender.selected) {
        return;
    }
    if (self.orderCellDelegate && [self.orderCellDelegate respondsToSelector:@selector(qyFunc_cell:didTouchToAgreeWithLayout:indexPath:)]) {
        [self.orderCellDelegate qyFunc_cell:self didTouchToAgreeWithLayout:self.qyParm_orderLayout indexPath:self.indexPath];
    }
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    self.qyParm_orderLayout = (QYCLA_PrivateChatDetailOrderLayout *)layout;
    [super qyFunc_setCellDataWithLayout:layout];
    
    self.qyParm_tipsLabel.textLayout = self.qyParm_orderLayout.qyParm_contentTextLayout;
    self.qyParm_avatarView.hidden = YES;
    
    [self.bottomBtn setTitle:self.qyParm_orderLayout.bottomBtnText forState:UIControlStateNormal];
    [self.bottomBtn setBackgroundColor:self.qyParm_orderLayout.bottomBackColor];
    if (CGColorEqualToColor(self.qyParm_orderLayout.bottomBackColor.CGColor,kCannotBtnColor2.CGColor)) {
        self.bottomBtn.selected = true;
    }else{
        self.bottomBtn.selected = false;
    }
}

- (void)qyFunc_touchInLabel:(YYLabel *)label textRange:(NSRange)textRange {
    
    NSAttributedString *text = label.textLayout.text;
    if (textRange.location >= text.length) return;
    YYTextHighlight *qyParm_highlight = [text yy_attribute:YYTextHighlightAttributeName atIndex:textRange.location];
    NSDictionary *info = qyParm_highlight.userInfo;
    if (info.count == 0) return;
  
    QYCLA_PrivateChatDetailBaseModel *qyParm_chatModel = self.qyParm_orderLayout.qyParm_chatModel;
    kLog(@"%@",info);
    
    if (info[PLAY_DETAIL]) {
        NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
        userInfo[@"order"] = [qyParm_chatModel.order yy_modelToJSONString];



        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPrivateChatPlayDetailNotification object:userInfo];
    }
    if (info[PLAY_BALANCE]) {
        NSMutableDictionary *userInfo = [NSMutableDictionary dictionary];
        userInfo[@"order"] = [qyParm_chatModel.order yy_modelToJSONString];



        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOPrivateChatPlayBalanceNotification object:userInfo];
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];

    self.qyParm_tipsLabel.frame = self.qyParm_orderLayout.qyParm_contentLabelLayout;
    self.containerView.frame = self.qyParm_orderLayout.qyParm_containerViewLayout;
    self.bottomBtn.frame = self.qyParm_orderLayout.qyParm_contentBottomBtnLayout;
    [self.bottomBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(14)];
    [self.containerView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    
    self.qyParm_isTechnician = self.qyParm_orderLayout.qyParm_isTechnician;
}


@end
