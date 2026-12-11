
#import "QYCLA_PrivateChatDetailBubbleCell.h"
#import "QYCLA_PrivateChatDetailBubbleLayout.h"
@interface QYCLA_PrivateChatDetailBubbleCell ()
@property (nonatomic, strong) QYCLA_PrivateChatDetailBubbleLayout *layout;
@end

@implementation QYCLA_PrivateChatDetailBubbleCell

static NSString *const reuseId = @"QYCLA_PrivateChatDetailBubbleCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_PrivateChatDetailBubbleCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailBubbleCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}



- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    QYCLA_BubbleView *qyParm_bubbleImageView = [[QYCLA_BubbleView alloc] init];
    [self.contentView addSubview:qyParm_bubbleImageView];
    self.qyParm_bubbleImageView = qyParm_bubbleImageView;
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    self.layout = (QYCLA_PrivateChatDetailBubbleLayout *)layout;
    [super qyFunc_setCellDataWithLayout:layout];
    self.qyParm_bubbleImageView.qyParm_isSelf = self.layout.qyParm_isSendBySelf;

    
    if ([layout.qyParm_chatModel.msgType isEqualToString: kHMD("gift")]) {

        [self.qyParm_bubbleImageView qyFunc_setViewDataWithBubbleId:@"" bubbleUrl:@"" qyParm_gifModel:[QYCLA_BubbleGifModel new]];

        return;
    }
    
    
    [self.qyParm_bubbleImageView qyFunc_setViewDataWithBubbleId:@"" bubbleUrl:layout.qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source qyParm_gifModel:layout.qyParm_chatModel.fromUser.user_bubble_info.user_bubble_gif_list];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_bubbleImageView.frame = self.layout.qyParm_bubbleLayout;
}

@end
