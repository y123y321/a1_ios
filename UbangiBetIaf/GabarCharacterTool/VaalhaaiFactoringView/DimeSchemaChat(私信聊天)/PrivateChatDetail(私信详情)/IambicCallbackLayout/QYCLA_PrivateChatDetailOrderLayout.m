
#define PLAY_DETAIL_STRING @"查看详情"
#define PLAY_BALANCE_STRING @"查看余额"

#import "QYCLA_PrivateChatDetailOrderLayout.h"

@implementation QYCLA_PrivateChatDetailOrderLayout

@synthesize cellHeight = _cellHeight;
- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];
    
    NSString *content = qyParm_chatModel.user_content;
    
    if (!content.isNotBlank) {
        content = [NSString stringWithFormat:@"欢迎使用%@App!",kPRODUCTNAME];
    }
    
    NSString *titlestr = qyParm_chatModel.title;
    NSString *whole = [NSString stringWithFormat:
                       @"%@\n%@\n\n",titlestr,content];
    if (!self.qyParm_isSendBySelf) {
        self.qyParm_isTechnician = true;
        titlestr = qyParm_chatModel.technician_title;
        whole = [NSString stringWithFormat:
                 @"%@\n%@\n\n",titlestr,qyParm_chatModel.technician_content];
    }

    NSMutableAttributedString *contentAttri = [[NSMutableAttributedString alloc] initWithString:whole];
    
        
    UIColor *bColor = kTitleColor222;
    UIColor *bColor2 = kTitleColor999;

        contentAttri.yy_font = kGlobelRegularFont(12);
        contentAttri.yy_color = bColor2;
    
        NSRange titleRange = [whole rangeOfString:titlestr];
        [contentAttri.string substringWithRange:titleRange];
        [contentAttri yy_setColor:bColor range:titleRange];
        [contentAttri yy_setFont:kGlobelMediumFont(14) range:titleRange];


    [contentAttri appendAttributedString:[self backStr:qyParm_chatModel.order]];


    
    
    
    [contentAttri setYy_lineSpacing:5];
    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(300), 9999)];
    YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:contentAttri];
    _qyParm_contentTextLayout = attributedLayout;

    
    CGFloat contentLabelW = kScaleWidth(300);
    CGFloat contentLabelH = _qyParm_contentTextLayout.textBoundingSize.height;
    CGFloat contentLabelX = kScaleWidth(16);
    CGFloat contentLabelY = kScaleWidth(16);
    _qyParm_contentLabelLayout = CGRectMake(contentLabelX, contentLabelY, contentLabelW, contentLabelH);
    
    _qyParm_contentLeftBtnLayout = CGRectMake(0, 0, 0, 0);
    _qyParm_contentRightBtnLayout = CGRectMake(0, 0, 0, 0);
    _qyParm_contentBottomBtnLayout = CGRectMake(0, 0, 0, 0);

    
    _bottomBackColor = kThemeColor;

    CGFloat btnHeight = 0;
    BOOL showBtn = false;
    BOOL showBottomBtn = false;
    
    
    
    HNPrivateChatOrderModel *qyParm_orderModel = qyParm_chatModel.order;
    if (!self.qyParm_isSendBySelf){
        if (qyParm_orderModel.order_status == OrderStatus_WaitingService || qyParm_orderModel.order_status == OrderStatus_WaitingOrder ||qyParm_orderModel.order_status == OrderStatus_Conduct ) {
            if (qyParm_orderModel.order_status == OrderStatus_WaitingService || qyParm_orderModel.order_status == OrderStatus_Conduct){
                showBottomBtn = true;
                if (qyParm_orderModel.order_status == OrderStatus_WaitingService ) {
                    _bottomBtnText = @"开始陪伴";
                    if (qyParm_orderModel.action_status == 3) {
                        showBottomBtn = false;
                    }
                }else{
                    _bottomBtnText = @"陪伴完成";
                }
                if (qyParm_orderModel.action_status == 1) {
                    showBottomBtn = false;
                }
            }else if (qyParm_orderModel.order_status == OrderStatus_WaitingOrder){
                NSArray *arr = @[@"1",@"2",@"3"];



                showBottomBtn = true;
                if ([arr containsObject:@(qyParm_orderModel.action_status).stringValue]) {
                    _bottomBackColor = kCannotBtnColor2;
                }
                if (qyParm_orderModel.action_status == 1) {
                    _bottomBtnText = @"已接单";
                }else if (qyParm_orderModel.action_status == 2){
                    _bottomBtnText = @"接单";
                }else if (qyParm_orderModel.action_status == 3){
                    _bottomBtnText = @"接单";
                }else{
                    _bottomBtnText = @"接单";
                }
            }
        }
    }else{
        if (qyParm_orderModel.order_status == OrderStatus_StartAdvance) {
        }else if (qyParm_orderModel.order_status == OrderStatus_UserConfirmed && qyParm_orderModel.action_status != 1){
            showBottomBtn = true;
            _bottomBtnText = @"确认完成";
        }
    }
    if (qyParm_orderModel.action_status == -1) {
        showBottomBtn = false;
    }

    
    
    CGFloat space = kScaleWidth(8);
    if (showBottomBtn) {
        _qyParm_contentBottomBtnLayout = CGRectMake(CGRectGetMaxX(_qyParm_contentLabelLayout) - kScaleWidth(76), CGRectGetMaxY(_qyParm_contentLabelLayout) + space, kScaleWidth(76), kScaleWidth(28));
        btnHeight += _qyParm_contentBottomBtnLayout.size.height+space;
    }
    
    
    
    CGFloat bubbleW = contentLabelW + contentLabelX * 2;
    CGFloat bubbleH = contentLabelH + contentLabelY * 2 + btnHeight;
    CGFloat bubbleX = (kWidth - bubbleW) * 0.5;
    CGFloat bubbleY = CGRectGetMinY(self.qyParm_avatarImageViewLayout);
    _qyParm_containerViewLayout = CGRectMake(bubbleX, bubbleY, bubbleW, bubbleH);
    _cellHeight = MAX(CGRectGetMaxY(_qyParm_containerViewLayout), CGRectGetMaxY(self.qyParm_avatarImageViewLayout)) + CELL_PADDING;
}

- (NSAttributedString *)setAttrClickInfo:(NSString *)key :(NSString *)value{
    NSString *qyParm_str = [NSString stringWithFormat:@" %@",value];
    NSMutableAttributedString *contentAttri = [[NSMutableAttributedString alloc] initWithString:qyParm_str];
    contentAttri.yy_font = kGlobelRegularFont(12);
    contentAttri.yy_color = kThemeColor2;
    YYTextHighlight *qyParm_highlight = [YYTextHighlight new];
    qyParm_highlight.userInfo = @{key : value};
    [contentAttri yy_setTextHighlight:qyParm_highlight range:NSMakeRange(0, qyParm_str.length)];
    return contentAttri;

}

- (NSMutableAttributedString *)backStr:(HNPrivateChatOrderModel *)order {
    NSMutableAttributedString *att1 = [self backStr2:@"下单时间：" :[order.order_create_time qyFunc_returnDateFromTimeStamp]];
    [att1 appendAttributedString:[self backStr2:@"技能：" :order.skill_name]];
//    [att1 appendAttributedString:[self backStr2:@"陪伴方式：" :[NSString stringWithFormat:@"%@ %@",order.order_accompany_type,order.order_skill_unit]]];
    [att1 appendAttributedString:[self backStr2:@"订单数量：" :order.order_count]];
    return att1;
}

- (NSMutableAttributedString *)backStr2:(NSString *)str1 :(NSString *)str2{
    UIColor *bColor = kTitleColor222;
    UIColor *bColor2 = kTitleColor999;
    NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:str1 color:bColor font:kGlobelRegularFont(14)];
    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:str2 color:bColor2 font:kGlobelRegularFont(14)]];
    [att1 yy_appendString:@"\n"];



    return  att1;
}







@end
