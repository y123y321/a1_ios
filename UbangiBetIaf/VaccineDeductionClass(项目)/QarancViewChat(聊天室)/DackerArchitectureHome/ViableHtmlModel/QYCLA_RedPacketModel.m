



#import "QYCLA_RedPacketModel.h"

@implementation QYCLA_RedPacketModel

- (void)setRoom_ids:(NSString *)room_ids {
    _room_ids = room_ids;
    
    _roomIdArray = [room_ids componentsSeparatedByString:@","];


    
}

@end
