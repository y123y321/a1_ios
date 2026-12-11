
#import "QYCLA_VoiceRoomMessageCommonCell.h"

static NSString * reuseId = @"QYCLA_VoiceRoomMessageCommonCell";
@implementation QYCLA_VoiceRoomMessageCommonCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_VoiceRoomMessageCommonCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomMessageCommonCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier])  {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = [UIColor clearColor];
        [self qyFunc_setUpCell];
        
        [self qyFunc_otherConfig];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    
}
- (void)qyFunc_otherConfig {
    
}

@end
