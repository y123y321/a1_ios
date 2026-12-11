
#import "QYCLA_VoiceRoomMessageNormalLayout.h"

@implementation QYCLA_VoiceRoomMessageNormalLayout

@synthesize cellHeight = _cellHeight;

- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageCommonModel *)model {
    self.model = model;
    
    if (model.content.isNotBlank) {
        
        
        NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:model.content];
        
        string.yy_font = kGlobelRegularFont(12);
        
        if (model.messageType == YZEVoiceRoomMessageSort) {
            string.yy_color = kYellowColor;
        } else {
            string.yy_color = kYellowColor;
        }
        
        if (model.user_id.isNotBlank) {
            [self qyFunc_showCardUser_id:model.user_id string:string];
        }
        
        CGFloat maxWidth = kScaleWidth(280);
        
        YYTextLayout *layout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(maxWidth, MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)] text:string];
        
        _qyParm_contentTextLayout = layout;

        CGFloat contentX = kMargin15;
        CGFloat contentY = 0;
        CGFloat qyParm_contentW = layout.textBoundingSize.width;
        CGFloat qyParm_contentH = layout.textBoundingSize.height;
        _qyParm_contentLayout = CGRectMake(contentX, contentY, qyParm_contentW, qyParm_contentH);
        
        _cellHeight = CGRectGetMaxY(_qyParm_contentLayout) + MORE_HEIGHT;
    } else {
        _qyParm_contentLayout = CGRectZero;
        _cellHeight = 0;;
    }
    
    
    
    
    
}

@end
