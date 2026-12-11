
#import "QYCLA_VoiceRoomMessageNormalCell.h"

@interface QYCLA_VoiceRoomMessageNormalCell ()
@property (nonatomic, strong) QYCLA_VoiceRoomMessageNormalLayout *layout;
@property (nonatomic, weak) YYLabel *qyParm_contentLabel;
@end

static NSString *const reuseId = @"QYCLA_VoiceRoomMessageNormalCell";
@implementation QYCLA_VoiceRoomMessageNormalCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_VoiceRoomMessageNormalCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomMessageNormalCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}


- (void)qyFunc_setUpCell {
    
    YYLabel *qyParm_contentLabel = [[YYLabel alloc] init];
    [self.contentView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_VoiceRoomMessageNormalLayout *)layout {
    self.layout = layout;
    
    self.qyParm_contentLabel.textLayout = self.layout.qyParm_contentTextLayout;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLayout;
}

@end
