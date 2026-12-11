
#import "QYCLA_VoiceRoomMsgWarningLayout.h"

@implementation QYCLA_VoiceRoomMsgWarningLayout
@synthesize cellHeight = _cellHeight;

- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageCommonModel *)model {
    self.model = model;   
    
    
    _cellHeight = kScaleWidth(24);
}

@end
