
#import "QYCLA_VoiceRoomPrivateChatListCell.h"



@implementation QYCLA_VoiceRoomPrivateChatListCell

static NSString *const reuseId = @"QYCLA_VoiceRoomPrivateChatListCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_VoiceRoomPrivateChatListCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_VoiceRoomPrivateChatListCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}



- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    
}
@end
