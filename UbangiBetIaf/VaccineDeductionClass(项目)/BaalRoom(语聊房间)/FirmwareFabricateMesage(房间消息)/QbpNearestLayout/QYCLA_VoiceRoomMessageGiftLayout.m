
#import "QYCLA_VoiceRoomMessageGiftLayout.h"
#import "QYCLA_CZHFileTool.h"
#import "TreasureNumView.h"

@interface QYCLA_VoiceRoomMessageGiftLayout ()
@property (nonatomic,strong) TreasureNumView *numView;
@end

@implementation QYCLA_VoiceRoomMessageGiftLayout

@synthesize cellHeight = _cellHeight;

- (TreasureNumView *)numView{
    if (!_numView) {
        _numView = [[TreasureNumView alloc] initWithFrame:CGRectZero];
        _numView.size = CGSizeMake(kScaleWidth(40), kScaleWidth(20));
    }
    return _numView;
}
- (void)qyFunc_layoutWithModel:(QYCLA_VoiceRoomMessageGiftModel *)model {
    self.model = model;
    
    UIFont *font = kGlobelRegularFont(12);
    UIColor *wColor = [UIColor whiteColor];
    UIColor *yColor = kYellowColor;
    
    
    NSMutableAttributedString *attributed = [[NSMutableAttributedString alloc] init];
    NSMutableAttributedString *sendNickname = [[NSMutableAttributedString alloc] initWithString:model.fUser.user_nickname];
    sendNickname.yy_font = font;
    sendNickname.yy_color = yColor;
    
    if (model.fUser.user_id.isNotBlank) {
        [self qyFunc_showCardUser_id:model.fUser.user_id string:sendNickname];
    }
    
    NSMutableAttributedString *to = [[NSMutableAttributedString alloc] initWithString:@" 送给 "];
    to.yy_font = font;
    to.yy_color = wColor;
    
    
    NSMutableAttributedString *recieveNickname;
//    if ([model.treasure_name isEqualToString:@"初级幸运金币"] || [model.treasure_name isEqualToString:@"中级幸运金币"] || [model.treasure_name isEqualToString:@"高级幸运金币"]) {
//        recieveNickname = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"%@ %@",[model.user_id isEqualToString:model.fUser.user_id]?@"自己":model.user_nickname,model.treasure_name]];
//    }else{
        recieveNickname = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"%@ ",[model.user_id isEqualToString:model.fUser.user_id]?@"自己":model.user_nickname]];
      
//    }
    recieveNickname.yy_font = font;
    recieveNickname.yy_color = yColor;
    
    if (model.user_id.isNotBlank) {
        [self qyFunc_showCardUser_id:model.user_id string:recieveNickname];
    }
    
    [attributed appendAttributedString:sendNickname];
    [attributed appendAttributedString:to];
    [attributed appendAttributedString:recieveNickname];
    
  
    
    
    if (model.treasure_name.isNotBlank) {
        
        UIImage *treasureLogoImg = [UIImage imageGetByGiftUrl:model.treasure_category qyParm_gift_name:model.treasure_name qyParm_gift_logo:model.treasure_icon];
        if (treasureLogoImg == nil) {
            treasureLogoImg = kUserImage;
            MJWeakSelf
            [UIImage imageGetByGiftUrl:model.treasure_category qyParm_gift_name:model.treasure_name qyParm_gift_logo:model.treasure_icon returnImgBlock:^(UIImage * _Nonnull img) {
                    [[NSOperationQueue mainQueue] addOperationWithBlock:^{
                        [weakSelf qyFunc_layoutWithModel:model];
                        if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(qyFunc_voiceRoomMessageCommonRefreshCell:)]){
                            [weakSelf.delegate qyFunc_voiceRoomMessageCommonRefreshCell:weakSelf];
                        }
                    }];
            }];
        }
        
        NSMutableAttributedString *treasureLogoTest = [NSMutableAttributedString yy_attachmentStringWithContent:treasureLogoImg contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kScaleWidth(25), kScaleWidth(25)) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
        [attributed appendAttributedString:treasureLogoTest];
        
        
        NSString *treasure_number = model.treasure_number;
        if (model.combo_num.isNotBlank && model.combo_num.intValue > 1) {
            treasure_number = model.combo_num;
        }
        
        
        NSMutableAttributedString *count = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@" %@x%@\n获得了 ",model.treasure_name, treasure_number]];
        count.yy_font = font;
        count.yy_color = wColor;
        [attributed appendAttributedString:count];
    }
    
    
    if(model.giftList && model.giftList.count > 0){
        __block NSInteger readyCount = 0;

        
        [model.giftList enumerateObjectsUsingBlock:^(QYCLA_VoiceRoomMessageGiftModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {

            UIImage *img2 = [UIImage imageGetByGiftUrl:obj.gift_id qyParm_gift_name:obj.gift_name qyParm_gift_logo:obj.gift_logo];
            if (img2 == nil) {
                img2 = kUserImage;
                
                MJWeakSelf
                [UIImage imageGetByGiftUrl:obj.gift_id qyParm_gift_name:obj.gift_name qyParm_gift_logo:obj.gift_logo returnImgBlock:^(UIImage * _Nonnull img) {
                    
                    readyCount ++;
                    if(readyCount == model.giftList.count){
                        [[NSOperationQueue mainQueue] addOperationWithBlock:^{
                            [weakSelf qyFunc_layoutWithModel:model];
                            if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(qyFunc_voiceRoomMessageCommonRefreshCell:)]){
                                [weakSelf.delegate qyFunc_voiceRoomMessageCommonRefreshCell:weakSelf];
                            }
                        }];
                    }
                }];
            }
            
          
                
            NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:img2 contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kScaleWidth(25), kScaleWidth(25)) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
            [attributed appendAttributedString:attachText];
            
            if (model.giftList.count == 1 && model.combo_num.isNotBlank && model.combo_num.intValue > 1) {
                NSMutableAttributedString *comboImgString = [NSMutableAttributedString yy_attachmentStringWithContent:[UIImage imageNamed:@"treasure_commbo"] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kScaleWidth(42), kScaleWidth(12)) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
                [attributed yy_appendString:@" "];
                [attributed appendAttributedString:comboImgString];
            }
            
            NSMutableAttributedString *count;
            if (model.combo_num.isNotBlank && model.combo_num.intValue > 1) {
                //宝箱数量
                
                NSMutableAttributedString *comex = [NSMutableAttributedString yy_attachmentStringWithContent:[UIImage imageNamed:@"chat_treasure_bg_right"] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kScaleWidth(10), kScaleWidth(10)) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
                [attributed yy_appendString:@" "];
                [attributed appendAttributedString:comex];
                
                [self.numView updateNumberDisplay:model.combo_num.integerValue];
                
                NSMutableAttributedString *comNum = [NSMutableAttributedString yy_attachmentStringWithContent:self.numView contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kScaleWidth(40), kScaleWidth(20)) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
                [attributed appendAttributedString:comNum];
                
            }else{
                count = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@" x%@", obj.gift_number]];
                count.yy_font = font;
                count.yy_color = wColor;
                [attributed appendAttributedString:count];
            }
            
            if(idx != model.giftList.count - 1){
                [attributed yy_appendString:@" "];
            }
            
        }];
    }else{
                
        UIImage *img2 = [UIImage imageGetByGiftUrl:model.gift_id qyParm_gift_name:model.gift_name qyParm_gift_logo:model.gift_logo];
        if (img2 == nil) {
            img2 = kUserImage;
            
            MJWeakSelf
            [UIImage imageGetByGiftUrl:model.gift_id qyParm_gift_name:model.gift_name qyParm_gift_logo:model.gift_logo returnImgBlock:^(UIImage * _Nonnull img) {
               [[NSOperationQueue mainQueue] addOperationWithBlock:^{
                    [weakSelf qyFunc_layoutWithModel:model];
                    if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(qyFunc_voiceRoomMessageCommonRefreshCell:)]){
                        [weakSelf.delegate qyFunc_voiceRoomMessageCommonRefreshCell:weakSelf];
                    }
               }];
            }];
        }
        
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:img2 contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kScaleWidth(25), kScaleWidth(25)) alignToFont:font alignment:YYTextVerticalAlignmentCenter];
        [attributed appendAttributedString:attachText];
        
        NSMutableAttributedString *count = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@" x%@", model.gift_number]];
        count.yy_font = font;
        count.yy_color = wColor;
        
        [attributed appendAttributedString:count];

    }
    
    
    
    CGFloat maxWidth = kScaleWidth(280);
    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(maxWidth, 9999) insets:UIEdgeInsetsMake(1, 0, 0, 0)];
    YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:attributed];
    
    _qyParm_contentTextLayout = attributedLayout;
    
    CGFloat contentLabelX = PADDING_WIDTH;
    CGFloat contentLabelY = kScaleWidth(5);
    CGFloat contentLabelW = attributedLayout.textBoundingSize.width;
    CGFloat contentLabelH = attributedLayout.textBoundingSize.height;
    _qyParm_contentLayout = CGRectMake(contentLabelX, contentLabelY, contentLabelW, contentLabelH);
    
    
    CGFloat containerX = kMargin15;
    CGFloat containerY = 0;
    CGFloat containerW = CGRectGetMaxX(_qyParm_contentLayout) + PADDING_WIDTH;
    CGFloat containerH = CGRectGetMaxY(_qyParm_contentLayout) + kScaleWidth(5);
    _qyParm_bubbleLayout = CGRectMake(containerX, containerY, containerW, containerH);
    
    _cellHeight = CGRectGetMaxY(_qyParm_bubbleLayout) + MORE_HEIGHT;
    
}

-(void)comCountForNum:(NSInteger)count{
    
}
@end


