
#import "QYCLA_PublicHotChatBaseLayout.h"

@implementation QYCLA_PublicHotChatBaseLayout


- (void)setQyParm_chatModel:(QYCLA_PublicHotChatModel *)qyParm_chatModel {
    _qyParm_chatModel = qyParm_chatModel;
    
    UIFont *nicknameFont = kGlobelRegularFont(11);
    UIColor *nicknameColor = kTitleColor999;
    
    NSMutableAttributedString *nicknameBase = [[NSMutableAttributedString alloc] init];
    
    NSMutableParagraphStyle *paragraphStyle = [NSMutableParagraphStyle new];
    paragraphStyle.lineSpacing = 5;
    NSDictionary *attriDict = @{NSParagraphStyleAttributeName:paragraphStyle};
    
    
    
    
    NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];




    
    NSMutableAttributedString *kh = [[NSMutableAttributedString alloc] initWithString:@"\n"];




    
    
    
    if (qyParm_chatModel.fromUser.user_nickname.isNotBlank) {
        
        NSMutableAttributedString *nickname = [[NSMutableAttributedString alloc] initWithString:qyParm_chatModel.fromUser.user_nickname];
        nickname.yy_font = nicknameFont;
        nickname.yy_color = nicknameColor;
        
        
        [nicknameBase appendAttributedString:nickname];
        
        [nicknameBase appendAttributedString:kh];
        
    }
    
    
    
        
     
    
    



    
    YYTextContainer *nicknameContainer = [YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(260), MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)];
    nicknameContainer.maximumNumberOfRows = 2;
    
    [nicknameBase addAttributes:attriDict range:NSMakeRange(0, nicknameBase.length)];
    
    nicknameBase.yy_alignment = [qyParm_chatModel.fromUser.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id] ? NSTextAlignmentRight : NSTextAlignmentLeft;
    
    self.qyParm_nicknameTextLayout = [YYTextLayout layoutWithContainer:nicknameContainer text:nicknameBase];
    
    
    NSString *content;
    
    if (qyParm_chatModel.messageType == YZEPublicHotChatMessageGift) {
        content = [NSString stringWithFormat:@"%@ 送给 %@ %@ x%@", qyParm_chatModel.gift.send_user_nickname, qyParm_chatModel.gift.get_user_nickname, qyParm_chatModel.gift.giftName, qyParm_chatModel.gift.giftNum];
    } else {
        content = qyParm_chatModel.content;
    }
    
    NSMutableAttributedString *attributed = [content qyFunc_yylabelEmotionStringWithEmojiHeight:20 font:kGlobelRegularFont(13) scale:2].mutableCopy;
    attributed.yy_font = kGlobelRegularFont(13);
    attributed.yy_color = kColor(0xffffff);
    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(CONTENT_MAX_WIDTH, 9999)];
    YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
    
    self.qyParm_contentTextLayout = attributedLayout;
    
}

@end
