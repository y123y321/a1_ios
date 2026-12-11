
#import "QYCLA_PrivateChatDetailVoiceLayout.h"

#define CONTENT_DURATION_PADDING  kScaleWidth(5)
#define CONTENT_PLAYIMAGE_MARGIN  kScaleWidth(5)

@implementation QYCLA_PrivateChatDetailVoiceLayout

@synthesize cellHeight = _cellHeight;
@synthesize qyParm_bubbleLayout = _qyParm_bubbleLayout;
@synthesize qyParm_statusLayout = _qyParm_statusLayout;

- (void)qyFunc_layoutWithChatModel:(QYCLA_PrivateChatDetailBaseModel *)qyParm_chatModel {
    [super qyFunc_layoutWithChatModel:qyParm_chatModel];
    
  
    
    if (self.qyParm_isSendBySelf) {

        NSString *path1 = kHMD("chat_message_me_yu1");

        NSString *path2 = kHMD("chat_message_me_yu2");
        
        NSString *path3 = kHMD("chat_message_me_yu3");

        
        
        _qyParm_audioImagesArray = @[path3, path1, path2];
        
        

    } else {
        BOOL showBubb = true;
        if (qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source.isNotBlank && ![qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source isEqualToString:@"0"]) {




            showBubb = false;
        }
        NSString *path1 = showBubb? kHMD("chat_message_yu1"):kHMD("chat_message_yu1_w");

        NSString *path2 = showBubb?kHMD("chat_message_yu2"):kHMD("chat_message_yu2_w");

        NSString *path3 = showBubb?kHMD("chat_message_yu3"):kHMD("chat_message_yu3_w");
        
        
        _qyParm_audioImagesArray = @[path3, path1, path2];
        
        

    }
    
    _qyParm_audioDuration = [NSString stringWithFormat:@"%@″", qyParm_chatModel.file.duration];
    
    NSInteger duration = [qyParm_chatModel.file.duration integerValue];
    
    
    CGFloat contentImageViewY = CGRectGetMinY(self.qyParm_avatarImageViewLayout);
    CGFloat contentImageViewW = duration * kScaleWidth(3) + kScaleWidth(70) + kScaleWidth(56);
    CGFloat contentImageViewH = kScaleWidth(56);
    CGFloat contentImageViewX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(self.qyParm_avatarImageViewLayout) - AVATAR_CONTENT_HORIZONTAL_PADDING - contentImageViewW + kScaleWidth(10) : CGRectGetMaxX(self.qyParm_avatarImageViewLayout) + AVATAR_CONTENT_HORIZONTAL_PADDING - kScaleWidth(10);
    _qyParm_bubbleLayout = CGRectMake(contentImageViewX, contentImageViewY, contentImageViewW, contentImageViewH);
    
    CGFloat statusW = STATUS_WIDTH;
    CGFloat statusH = STATUS_HEIGHT;
    CGFloat statusX = self.qyParm_isSendBySelf == YES ? CGRectGetMinX(_qyParm_bubbleLayout) - kScaleWidth(10) - statusW : CGRectGetMaxX(_qyParm_bubbleLayout) + kScaleWidth(10);
    CGFloat statusY = CGRectGetMaxY(_qyParm_bubbleLayout) - statusH - kScaleWidth(10);
    _qyParm_statusLayout = CGRectMake(statusX, statusY, statusW, statusH);
    
    CGSize durationSize = [_qyParm_audioDuration qyFunc_sizeWithFont:kGlobelRegularFont(13)];
    
    
    CGFloat audioLabelY = 0;
    CGFloat audioLabelW = durationSize.width;
    CGFloat audioLabelH = contentImageViewH;
    CGFloat audioLabelX = self.qyParm_isSendBySelf == YES ? kScaleWidth(28) : contentImageViewW - kScaleWidth(28) - audioLabelW;
    _qyParm_audioLabelLayout = CGRectMake(audioLabelX, audioLabelY, audioLabelW, audioLabelH);

    
    CGFloat audioImageViewW = kScaleWidth(28);
    CGFloat audioImageViewH = kScaleWidth(28);
    CGFloat audioImageViewX = self.qyParm_isSendBySelf == YES ? contentImageViewW - CONTENT_PLAYIMAGE_MARGIN - audioImageViewW - kScaleWidth(18) : CONTENT_PLAYIMAGE_MARGIN + kScaleWidth(18);
    CGFloat audioImageViewY = (contentImageViewH - audioImageViewH) * 0.5;
    _qyParm_audioImageViewLayout = CGRectMake(audioImageViewX, audioImageViewY, audioImageViewW, audioImageViewH);
    
   
    _cellHeight = CGRectGetMaxY(self.qyParm_avatarImageViewLayout) + CELL_PADDING;
    
    kLog(@"---qyParm_voice=%f", _cellHeight);
}

@end
