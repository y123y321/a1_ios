
#import "QYCLA_VoiceRoomMessageGiftCell.h"


@interface QYCLA_VoiceRoomMessageGiftCell ()
@property (nonatomic, weak) YYLabel *qyParm_contentLabel;
@property (nonatomic, weak) UIView *qyParm_bubbleView;
@property (nonatomic, strong) QYCLA_VoiceRoomMessageGiftLayout *layout;
@end

static NSString *const reuseId = @"QYCLA_VoiceRoomMessageGiftCell";
@implementation QYCLA_VoiceRoomMessageGiftCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_VoiceRoomMessageGiftCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomMessageGiftCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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



- (void)qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageGiftLayout *)layout {
    self.layout = layout;
  
    
    self.qyParm_contentLabel.textLayout = self.layout.qyParm_contentTextLayout;
    

}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_bubbleView.frame = self.layout.qyParm_bubbleLayout;
    [self.qyParm_bubbleView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
    
    
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLayout;
    
    
}

@end
