
#import "QYCLA_PrivateChatDetailWordCell.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_PrivateChatDetailWordCell ()
@property (nonatomic, weak) YYLabel *qyParm_contentLabel;
@property (nonatomic, strong) QYCLA_PrivateChatDetailWordLayout *layout;

@property(nonatomic, weak) UIView *warningView;

@end

static NSString *const reuseId = @"QYCLA_PrivateChatDetailWordCell";
@implementation QYCLA_PrivateChatDetailWordCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_PrivateChatDetailWordCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailWordCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    

    YYLabel *qyParm_contentLabel = [[YYLabel alloc] init];
    [self.qyParm_bubbleImageView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
    UILongPressGestureRecognizer *longP = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_longPress)];
    longP.minimumPressDuration = 1;
    [qyParm_contentLabel addGestureRecognizer:longP];
    
    
    UIView *view = [UIView new];
    self.warningView = view;
    view.hidden = true;
    [self.qyParm_bubbleImageView addSubview:view];

    UILabel *qyParm_contentLabe232l = [UILabel newLabByColor:kRed2Color font:kGlobelRegularFont(12)];
    [view addSubview:qyParm_contentLabe232l];
    qyParm_contentLabe232l.text = @"内容违规，发送失败";
    qyParm_contentLabe232l.whc_RightSpace(5).whc_CenterY(0);
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("icon_jinggao")];

    [view addSubview:img1];
    img1.whc_SizeWH(kMargin16).whc_CenterY(0).whc_RightSpaceToView(3, qyParm_contentLabe232l);
    
    view.whc_RightSpaceEqualViewOffset(qyParm_contentLabel, -8).whc_TopSpaceToView(kScaleWidth(26), qyParm_contentLabel);

}

- (void)qyFunc_longPress {
    
    
    
    UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
    pasteboard.string = self.layout.qyParm_chatModel.content;
    
    
    [Toast showTipsViewWithString:@"复制成功!"];
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    
     self.layout = (QYCLA_PrivateChatDetailWordLayout *)layout;
    
    [super qyFunc_setCellDataWithLayout:layout];
    

    self.qyParm_contentLabel.textLayout = self.layout.qyParm_contentTextLayout;
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLabelLayout;
    
    if ([layout.qyParm_chatModel.user_chat_forbid_flg isEqualToString:@"Y"] || layout.qyParm_chatModel.timStatus == Msg_Status_UFail) {

        self.warningView.hidden = false;
    }else{
        self.warningView.hidden = true;
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLabelLayout;
}

@end
