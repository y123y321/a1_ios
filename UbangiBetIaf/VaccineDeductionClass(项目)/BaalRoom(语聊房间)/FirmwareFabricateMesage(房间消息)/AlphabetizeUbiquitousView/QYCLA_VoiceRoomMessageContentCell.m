
#import "QYCLA_VoiceRoomMessageContentCell.h"

@interface QYCLA_VoiceRoomMessageContentCell ()
@property (nonatomic, strong) QYCLA_VoiceRoomMessageContentLayout *layout;
@property (nonatomic, weak) UIView *qyParm_bubbleView;
@property (nonatomic, weak) YYLabel *qyParm_contentLabel;
@end

static NSString *const reuseId = @"QYCLA_VoiceRoomMessageContentCell";
@implementation QYCLA_VoiceRoomMessageContentCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_VoiceRoomMessageContentCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomMessageContentCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}


- (void)qyFunc_setUpCell {
    
    
    UIView *qyParm_bubbleView = [[UIView alloc] init];
    qyParm_bubbleView.backgroundColor = kRGBColor(0x000000, 0.16);
    [self.contentView addSubview:qyParm_bubbleView];
    self.qyParm_bubbleView = qyParm_bubbleView;
    
    YYLabel *qyParm_contentLabel = [[YYLabel alloc] init];
    [qyParm_bubbleView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageContentLayout *)layout {
    self.layout = layout;
    
    if (layout.model.user_nobility_source.isNotBlank ) {
        [self.layout qyFunc_layoutWithModel:layout.model];
    }
    self.qyParm_contentLabel.textLayout = self.layout.qyParm_contentTextLayout;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLayout;
    
    self.qyParm_bubbleView.frame = self.layout.qyParm_bubbleLayout;
    [self.qyParm_bubbleView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
}


@end
