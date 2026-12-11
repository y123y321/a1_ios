#define MARGIN  kScaleWidth(16)
#define BOTTOM_BUTTON_WIDTH  kScaleWidth(80)
#define BOTTOM_BUTTON_HEIGHT kScaleWidth(48)

#import "QYCLA_HNZoneLayout.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_FaceView.h"
@implementation QYCLA_HNZoneLayout



- (void)qyFunc_layoutWithZoneModel:(HNZoneModel *)qyParm_zoneModel {
    
    _qyParm_zoneModel = qyParm_zoneModel;
    
    if (_qyParm_zoneModel.showAllText == YES) {
        _maxNumberOfLines = 0;
    } else {
        _maxNumberOfLines = 3;
    }
    
    _qyParm_avatarUrl = [NSURL URLWithString:qyParm_zoneModel.user_avatar];
    _qyParm_nicknameString = qyParm_zoneModel.user_nickname;
    
    _qyParm_ageString = qyParm_zoneModel.user_age.length ? qyParm_zoneModel.user_age : @"18";

    _qyParm_contentString = qyParm_zoneModel.short_posts_word;
    
    CGFloat avatarImageViewX = kScaleWidth(20);
    CGFloat avatarImageViewY = MARGIN;
    CGFloat avatarImageViewW = AVATAR_WIDTH_HEIGHT;
    CGFloat avatarImageViewH = AVATAR_WIDTH_HEIGHT;
    _qyParm_avatarImageViewLayout = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    
    
    CGSize nicknameSize = [_qyParm_nicknameString qyFunc_sizeWithFont:kGlobelRegularFont(14)];
    CGFloat nicknameLabelW = nicknameSize.width;
    CGFloat nicknameLabelH = kScaleWidth(25);
    CGFloat nicknameLabelX = CGRectGetMaxX(_qyParm_avatarImageViewLayout) + kScaleWidth(8);
    CGFloat nicknameLabelY = avatarImageViewY ;
    
    _qyParm_nicknameLabelLayout = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
    
    CGFloat tempHeight = CGRectGetMaxY(_qyParm_avatarImageViewLayout) + MARGIN;
    
    if (_qyParm_contentString.length > 0) {
        
        if (qyParm_zoneModel.short_posts_mood_word.isNotBlank) {
            if ([_qyParm_contentString hasPrefix:qyParm_zoneModel.short_posts_mood_word] && qyParm_zoneModel.short_posts_mood_icon.isNotBlank) {
                _qyParm_contentString = [_qyParm_contentString substringFromIndex:qyParm_zoneModel.short_posts_mood_word.length];
                _qyParm_contentString = kstrForMat(kHMD("      "), _qyParm_contentString);
            }
        }
        
        CGFloat lineHeight = kGlobelRegularFont(10).lineHeight;
        
        NSMutableAttributedString *text = [[NSMutableAttributedString alloc] initWithString:_qyParm_contentString];
        
        text.yy_font = kGlobelRegularFont(14);
        text.yy_color = kTitleColor222;
        text.yy_lineSpacing = kScaleWidth(10);
        
        NSArray<NSTextCheckingResult *> *topicResults = [_qyParm_contentString qyFunc_topicRegularExpression];
        
        for (NSTextCheckingResult *topic in topicResults) {
            if (topic.range.location == NSNotFound && topic.range.length <= 1) continue;
            if ([text yy_attribute:YYTextHighlightAttributeName atIndex:topic.range.location] == nil) {
                [text yy_setColor:kColor(0x3EE0C3) range:topic.range];
                
                YYTextHighlight *qyParm_highlight = [YYTextHighlight new];
                qyParm_highlight.userInfo = @{qyParm_TOPIC_NAME : [text.string substringWithRange:NSMakeRange(topic.range.location, topic.range.length)]};
                [text yy_setTextHighlight:qyParm_highlight range:topic.range];
            }
        }
        
        
        if([[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_faceGroups.count != 0){
            
            NSArray<NSTextCheckingResult *> *qyParm_resultArray = [_qyParm_contentString qyFunc_emojiRegularExpression];
            
            YZEFaceGroup *group = [[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_faceGroups[0];
            
            NSMutableArray *imageArray = [NSMutableArray arrayWithCapacity:qyParm_resultArray.count];
            for(NSTextCheckingResult *match in qyParm_resultArray) {
                NSRange range = [match range];
                NSString *subStr = [_qyParm_contentString substringWithRange:range];
                
                for (YZEFaceCellData *qyParm_face in group.qyParm_faces) {
                    if ([qyParm_face.name isEqualToString:subStr]) {
                        
                        
                        UIImageView *imageView = [[UIImageView alloc] initWithImage:[[[QYCLA_YZEUIKit sharedInstance] getConfig] getFaceFromCache:qyParm_face.path]];
                        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:imageView contentMode:UIViewContentModeCenter attachmentSize:imageView.size alignToFont:kGlobelRegularFont(14) alignment:YYTextVerticalAlignmentCenter];
                        
                        
                        NSMutableDictionary *imageDic = [NSMutableDictionary dictionaryWithCapacity:2];
                        [imageDic setObject:attachText forKey:kHMD("image")];
                        
                        [imageDic setObject:[NSValue valueWithRange:range] forKey:kHMD("range")];
                        
                        [imageArray addObject:imageDic];
                        
                    }
                }
            }
            
            for (int i = (int)imageArray.count -1; i >= 0; i--) {
                NSRange range;
                [imageArray[i][kHMD("range")] getValue:&range];
                [text replaceCharactersInRange:range withAttributedString:imageArray[i][kHMD("image")]];
            }
        }
        
        YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake((kWidth - kScaleWidth(32)) - MARGIN * 2, 9999) insets:UIEdgeInsetsMake(1, 0, 0, 0)];
        qyParm_container.maximumNumberOfRows = _maxNumberOfLines;
        YYTextLayout *attributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:text];
        
        
        qyParm_container.maximumNumberOfRows = 0;
        YYTextLayout *wholeAttributedLayout = [YYTextLayout layoutWithContainer:qyParm_container text:text];
        
        _qyParm_contentTextLayout = attributedLayout;
        
        CGFloat contentLabelX = MARGIN;
        CGFloat contentLabelY = tempHeight;
        CGFloat contentLabelW = attributedLayout.textBoundingSize.width;
        CGFloat contentLabelH = attributedLayout.textBoundingSize.height;
        _qyParm_contentLabelLayout = CGRectMake(contentLabelX, contentLabelY, contentLabelW, contentLabelH);
        
        tempHeight = CGRectGetMaxY(_qyParm_contentLabelLayout);
        
        if (attributedLayout.textBoundingSize.height < wholeAttributedLayout.textBoundingSize.height - lineHeight) {
            
            if (_qyParm_zoneModel.showAllText == YES) {
                _showMoreLabelLayout = CGRectZero;
            } else {
                CGSize size = [@"查看更多" qyFunc_sizeWithFont:kGlobelRegularFont(14)];
                
                CGFloat showMoreLabelX = MARGIN;
                CGFloat showMoreLabelY = tempHeight + kScaleWidth(8);
                CGFloat showMoreLabelW = size.width;
                CGFloat showMoreLabelH = size.height;
                _showMoreLabelLayout = CGRectMake(showMoreLabelX, showMoreLabelY, showMoreLabelW, showMoreLabelH);
                
                tempHeight = CGRectGetMaxY(_showMoreLabelLayout);
            }
            
            
        } else {
            _showMoreLabelLayout = CGRectZero;
        }
    
        
//        if (attributedLayout.textBoundingSize.height >= 80) {
//            CGSize size = [@"展开" qyFunc_sizeWithFont:kGlobelRegularFont(14)];
//            CGFloat showMoreLabelX = kScaleWidth(14);
//            CGFloat showMoreLabelY = tempHeight + kScaleWidth(8);
//            CGFloat showMoreLabelW = size.width;
//            CGFloat showMoreLabelH = size.height;
//            _showMoreLabelLayout = CGRectMake(showMoreLabelX, showMoreLabelY, showMoreLabelW+20, showMoreLabelH+10);
//            tempHeight = CGRectGetMaxY(_showMoreLabelLayout);
//
//        }else{
//            
//            if (attributedLayout.textBoundingSize.height < wholeAttributedLayout.textBoundingSize.height - lineHeight) {
//                
//                if (_qyParm_zoneModel.showAllText == YES) {
//                    _showMoreLabelLayout = CGRectZero;
//                } else {
//                    CGSize size = [@"展开" qyFunc_sizeWithFont:kGlobelRegularFont(14)];
//                    CGFloat showMoreLabelX = kScaleWidth(14);
//                    CGFloat showMoreLabelY = tempHeight + kScaleWidth(8);
//                    CGFloat showMoreLabelW = size.width;
//                    CGFloat showMoreLabelH = size.height;
//                    _showMoreLabelLayout = CGRectMake(showMoreLabelX, showMoreLabelY, showMoreLabelW+20, showMoreLabelH+10);
//                    tempHeight = CGRectGetMaxY(_showMoreLabelLayout);
//                }
//                
//            } else {
//                _showMoreLabelLayout = CGRectZero;
//            }
//        }
        
    } else {
        _qyParm_contentLabelLayout = CGRectZero;
        _showMoreLabelLayout = CGRectZero;
    }
    
    if (qyParm_zoneModel.zoneType == TTZZoneTypeImage) {
        NSInteger imagesCount = qyParm_zoneModel.imageArray.count;
        if (imagesCount > 0) {
            
            CGFloat imagesViewX = avatarImageViewX;
            CGFloat imagesViewY = tempHeight + MARGIN;
            CGFloat imagesViewW = 0;
            CGFloat imagesViewH = 0;
            
            if (imagesCount == 1) {
                imagesViewW = kScaleWidth(242);
                imagesViewH = imagesViewW;
            }else if (imagesCount == 2 || imagesCount == 4) {
                imagesViewW = 2 * (kScaleWidth(150) + IMAGE_MARGIN) - IMAGE_MARGIN;
                imagesViewH = kScaleWidth(150)*(imagesCount/2) +(imagesCount==2?0:IMAGE_MARGIN);
            } else {
                imagesViewW = 3 * (IMAGE_WIDTH_HEIGHT + IMAGE_MARGIN) - IMAGE_MARGIN;
                imagesViewH = ceil(imagesCount/3.0) * (IMAGE_WIDTH_HEIGHT + IMAGE_MARGIN) - IMAGE_MARGIN;
            }
            
            _imagesViewLayout = CGRectMake(imagesViewX, imagesViewY, imagesViewW, imagesViewH);
            
            tempHeight = CGRectGetMaxY(_imagesViewLayout);
        } else {
            _imagesViewLayout = CGRectZero;
        }
    } else {
        _imagesViewLayout = CGRectZero;
    }
    
    
    
    
    
    
    
    if (qyParm_zoneModel.zoneType == TTZZoneTypeVideo) {
        CGFloat videoViewX = MARGIN;
        CGFloat videoViewY = tempHeight + MARGIN;
        CGFloat videoViewW = kScaleWidth(200);
        CGFloat videoViewH = kScaleWidth(300);
        _qyParm_videoViewLayout = CGRectMake(videoViewX, videoViewY, videoViewW, videoViewH);
        tempHeight = CGRectGetMaxY(_qyParm_videoViewLayout);
    } else {
        _qyParm_videoViewLayout = CGRectZero;
    }
    
    if (qyParm_zoneModel.zoneType == TTZZoneTypeVoice) {
        CGFloat voiceViewX = MARGIN - kScaleWidth(10);
        CGFloat voiceViewY = tempHeight + MARGIN - kScaleWidth(5);
        CGFloat voiceViewW = kScaleWidth(180);
        CGFloat voiceViewH = kScaleWidth(56);
        _qyParm_voiceViewLayout = CGRectMake(voiceViewX, voiceViewY, voiceViewW, voiceViewH);
        
        tempHeight = CGRectGetMaxY(_qyParm_voiceViewLayout) - kScaleWidth(5);
    } else {
        _qyParm_voiceViewLayout = CGRectZero;
    }
    
        
    CGFloat likeButtonY = tempHeight;
    CGFloat likeButtonW = BOTTOM_BUTTON_WIDTH;
    CGFloat likeButtonH = BOTTOM_BUTTON_HEIGHT;
    CGFloat likeButtonX = avatarImageViewX;
    _qyParm_likeButtonLayout = CGRectMake(likeButtonX, likeButtonY, likeButtonW, likeButtonH);
    
    
    CGFloat giftButtonX = CGRectGetMaxX(_qyParm_likeButtonLayout);
    CGFloat giftButtonY = tempHeight;
    CGFloat giftButtonW = BOTTOM_BUTTON_WIDTH;
    CGFloat giftButtonH = BOTTOM_BUTTON_HEIGHT;
    _qyParm_commentsButtonLayout = CGRectMake(giftButtonX, giftButtonY, giftButtonW, giftButtonH);

    CGFloat moreButtonY = giftButtonY;
    CGFloat moreButtonW = kScaleWidth(20);
    CGFloat moreButtonH = BOTTOM_BUTTON_HEIGHT;
    
    CGFloat moreButtonX = kWidth - kScaleWidth(32 + 16 + 16);
    _qyParm_moreButtonLayout = CGRectMake(moreButtonX, moreButtonY, moreButtonW, moreButtonH);

    tempHeight = tempHeight + BOTTOM_BUTTON_HEIGHT;
    
    
    
    CGFloat bottomViewX = 0;
    CGFloat bottomViewY = tempHeight - kScaleWidth(6);
    CGFloat bottomViewW = kWidth-(kMargin16 *2);
    CGFloat bottomViewH = kScaleWidth(35);
    _bottomLayout = CGRectMake(bottomViewX,bottomViewY,bottomViewW,bottomViewH);
    
    if (qyParm_zoneModel.tag.count > 0) {
        tempHeight = CGRectGetMaxY(self.bottomLayout)+kScaleWidth(8);
    }else{
        tempHeight += kScaleWidth(6);
    }
    CGFloat containerViewX = 0;
    CGFloat containerViewY = 0;
    CGFloat containerViewW = kWidth;
    CGFloat containerViewH = tempHeight+kMargin16;
    _qyParm_containerViewLayout = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    _cellHeight = CGRectGetMaxY(_qyParm_containerViewLayout);
    
}

@end

 








