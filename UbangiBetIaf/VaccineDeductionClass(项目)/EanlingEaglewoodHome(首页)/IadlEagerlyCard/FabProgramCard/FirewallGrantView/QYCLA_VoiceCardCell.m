
#define AVATAR_WIDTH_HEIGHT   kScaleWidth(115)
#define CITY_Y  kScaleWidth(28)
#define AGE_Y  kScaleWidth(126)
#define PROFESSION_Y  kScaleWidth(43)
#define ZODIAC_Y  kScaleWidth(120)

#import "QYCLA_VoiceCardCell.h"
#import "QYCLA_VoiceCardModel.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_GradientButton.h"
#import "QYCLA_ProgressCircleView.h"
#import "QYCLA_ReportBaseController.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_HNZoneCategoryController.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_CZHAudioPlayer.h"
#import <SVGAPlayer.h>
#import <SVGAParser.h>
#import "QYCLA_GradientView.h"
@interface QYCLA_VoiceCardCell ()
@property (nonatomic, weak) UIImageView *qyParm_bgImageView;
@property (nonatomic, weak) CALayer *qyParm_whiteLayer;
@property (nonatomic, weak) UIImageView *qyParm_maskImageView;
@property (nonatomic, weak) UIButton *qyParm_reportButton;
@property (nonatomic, weak) QYCLA_ProgressCircleView *qyParm_circleView;
@property (nonatomic, weak) UIButton *qyParm_statusButton;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_roomButton;
@property (nonatomic, weak) UIImageView *qyParm_onlineImageView;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_cityLabel;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_ageLabel;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_zodiacLabel;
@property (nonatomic, weak) QYCLA_GradientView *qyParm_avatarView;
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) YYLabel *qyParm_tipsLabel;

@property (nonatomic, strong) dispatch_source_t qyParm_continueTimer;
@property (nonatomic, assign) CGFloat qyParm_continueTime;
@property (nonatomic, strong) QYCLA_VoiceCardModel *model;
@property (nonatomic, strong) SVGAParser *parse;
@property (nonatomic, strong) SVGAPlayer *player;

@end
static NSString * const qyParm_TOPIC_NAME = @"TOPIC_NAME";
static CGFloat const qyParm_PER_TIME = 0.05;
@implementation QYCLA_VoiceCardCell



- (instancetype)initWithReuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithReuseIdentifier:reuseIdentifier]) {
        
        [self qyFunc_setUpView];
        
    }
    return self;
}


- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_bgImageView = [[UIImageView alloc] init];
    qyParm_bgImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_card_cell_bg")];

    [self.contentView addSubview:qyParm_bgImageView];
    self.qyParm_bgImageView = qyParm_bgImageView;
    
    
    CALayer *qyParm_whiteLayer = [[CALayer alloc] init];
    qyParm_whiteLayer.backgroundColor = kRGBColor(0xffffff, 0.66).CGColor;
    [qyParm_bgImageView.layer addSublayer:qyParm_whiteLayer];
    self.qyParm_whiteLayer = qyParm_whiteLayer;
    
    UIImageView *qyParm_maskImageView = [[UIImageView alloc] init];
    qyParm_maskImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_card_cell_mask")];

    [qyParm_bgImageView addSubview:qyParm_maskImageView];
    self.qyParm_maskImageView = qyParm_maskImageView;
    
    UIButton *qyParm_reportButton = [[UIButton alloc] init];
    [qyParm_reportButton addTarget:self action:@selector(qyFunc_report) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_reportButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_card_report")] forState:UIControlStateNormal];

    [self.contentView addSubview:qyParm_reportButton];
    self.qyParm_reportButton = qyParm_reportButton;
    
    QYCLA_GradientButton *qyParm_roomButton = [[QYCLA_GradientButton alloc] init];
    qyParm_roomButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_roomButton.qyParm_gradientColorArrays = @[kColor(0xFF74F0), kColor(0xF8549D)];
    [qyParm_roomButton setTitle:@"TA正在房间互动 >" forState:UIControlStateNormal];
    [qyParm_roomButton setTitleColor:kColor(0xFFFFFF) forState:UIControlStateNormal];
    qyParm_roomButton.titleLabel.font = kGlobelRegularFont(12);
    [qyParm_roomButton addTarget:self action:@selector(qyFunc_enterRoom) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:qyParm_roomButton];
    self.qyParm_roomButton = qyParm_roomButton;
    
    
    UIButton *qyParm_statusButton = [[UIButton alloc] init];
    [qyParm_statusButton addTarget:self action:@selector(qyFunc_voiceStatus) forControlEvents:UIControlEventTouchUpInside];
    [qyParm_statusButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_card_voice_play")] forState:UIControlStateNormal];

    [qyParm_statusButton setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_card_voice_stop")] forState:UIControlStateSelected];

    [self.contentView addSubview:qyParm_statusButton];
    self.qyParm_statusButton = qyParm_statusButton;
    
    
    QYCLA_ProgressCircleView *qyParm_circleView = [[QYCLA_ProgressCircleView alloc] initWithFrame:CGRectZero];
    qyParm_circleView.userInteractionEnabled = NO;
    qyParm_circleView.needShowCenterLabel = NO;
    qyParm_circleView.qyParm_arcUnfinishColor = [UIColor clearColor];
    qyParm_circleView.qyParm_arcBackColor = [UIColor clearColor];
    qyParm_circleView.qyParm_baseColor = [UIColor whiteColor];
    qyParm_circleView.width = kScaleWidth(4);
    qyParm_circleView.qyParm_isStartDisplay = YES;
    [self addSubview:qyParm_circleView];
    self.qyParm_circleView = qyParm_circleView;
    
    _player = [[SVGAPlayer alloc]init];
   _player.hidden = YES;
   [self addSubview:_player];
    
     kWeakObj(self);       

     [self.parse parseWithNamed:kHMD("home_music_note") inBundle:[QYCLA_Image bundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {

            kStrongObj(self);
            if (videoItem != nil) {
                
                self.player.videoItem = videoItem;
                [self.player startAnimation];
            }
    } failureBlock:^(NSError * _Nonnull error) {
        kLog(@"--%@", error);
    }];
    
    QYCLA_GradientView *qyParm_avatarView = [[QYCLA_GradientView alloc] init];
    qyParm_avatarView.qyParm_gradientType = YZEGradientTypeLeftToRight;
    [self.contentView addSubview:qyParm_avatarView];
    self.qyParm_avatarView = qyParm_avatarView;
    
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_avatarImageView.userInteractionEnabled = YES;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_avatar)]];
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    UIImageView *qyParm_onlineImageView = [[UIImageView alloc] init];
    qyParm_onlineImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("home_card_cell_online")];

    [self.contentView addSubview:qyParm_onlineImageView];
    self.qyParm_onlineImageView = qyParm_onlineImageView;
    
    
    QYCLA_CustomButton *qyParm_cityLabel = [[QYCLA_CustomButton alloc] init];
    qyParm_cityLabel.start = kScaleWidth(35);
    qyParm_cityLabel.margin = kScaleWidth(6);
    qyParm_cityLabel.qyParm_customType = YZECustomTypeTitleRightImageLeftLeft;
    [qyParm_cityLabel setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_card_cell_location")] forState:UIControlStateNormal];

    [qyParm_cityLabel setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    qyParm_cityLabel.titleLabel.font = kGlobelRegularFont(10);
    qyParm_cityLabel.userInteractionEnabled = NO;
    [self.contentView addSubview:qyParm_cityLabel];
    self.qyParm_cityLabel = qyParm_cityLabel;
   
    
    QYCLA_CustomButton *qyParm_ageLabel = [[QYCLA_CustomButton alloc] init];
    qyParm_ageLabel.margin = kScaleWidth(6);
    qyParm_ageLabel.qyParm_customType = YZECustomTypeTitleRightImageLeftCenter;
    [qyParm_ageLabel setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_card_cell_age")] forState:UIControlStateNormal];

    [qyParm_ageLabel setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    qyParm_ageLabel.titleLabel.font = kGlobelRegularFont(10);
    qyParm_ageLabel.userInteractionEnabled = NO;
    [self.contentView addSubview:qyParm_ageLabel];
    self.qyParm_ageLabel = qyParm_ageLabel;
    
 
    
    QYCLA_CustomButton *qyParm_zodiacLabel = [[QYCLA_CustomButton alloc] init];
    qyParm_zodiacLabel.margin = kScaleWidth(6);
    qyParm_zodiacLabel.start = kScaleWidth(35);
    qyParm_zodiacLabel.qyParm_customType = YZECustomTypeTitleRightImageLeftRight;
    [qyParm_zodiacLabel setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("home_card_cell_zodiac")] forState:UIControlStateNormal];

    [qyParm_zodiacLabel setTitleColor:kTitleColor999 forState:UIControlStateNormal];
    qyParm_zodiacLabel.titleLabel.font = kGlobelRegularFont(10);
    qyParm_zodiacLabel.userInteractionEnabled = NO;
    [self.contentView addSubview:qyParm_zodiacLabel];
    self.qyParm_zodiacLabel = qyParm_zodiacLabel;

    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textColor = kTitleColor222;
    qyParm_nicknameLabel.font = kGlobelMediumFont(18);
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    YYLabel *qyParm_tipsLabel = [[YYLabel alloc] init];
    qyParm_tipsLabel.textVerticalAlignment = YYTextVerticalAlignmentCenter;;
    [self.contentView addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;

    qyParm_tipsLabel.highlightTapAction = ^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        kStrongObj(self);
        [self qyFunc_touchInLabel:(YYLabel *)containerView textRange:range];
    };
}








- (void)qyFunc_setCellDataWithModel:(QYCLA_VoiceCardModel *)model {
    self.model = model;
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
    
    if ([model.user_gender isEqualToString:kFemale]) {


        self.qyParm_avatarView.qyParm_gradientColorArrays = @[kColor(0xFFD2E4), kColor(0xFF66A2)];
    } else {
        self.qyParm_avatarView.qyParm_gradientColorArrays = @[kColor(0xA1E8FF), kColor(0x43AEF2)];
    }
    
    [self.qyParm_ageLabel setTitle:[NSString stringWithFormat:@"%@岁", [model.user_birth qyFunc_returnAgeWithUserBirth]] forState:UIControlStateNormal];
 
    [self.qyParm_cityLabel setTitle:model.user_city.isNotBlank ? model.user_city : @"保密" forState:UIControlStateNormal];
   
    [self.qyParm_zodiacLabel setTitle:model.user_constellation.isNotBlank ? model.user_constellation : [model.user_birth qyFunc_returnZodicWithBirthDay] forState:UIControlStateNormal];
  
   
    self.qyParm_onlineImageView.hidden = [model.user_online_flg isEqualToString:@"N"];




    
    self.qyParm_roomButton.hidden = !(model.user_enter_room_id.isNotBlank && ![model.user_enter_room_id isEqualToString:@"0"]);




    
    self.qyParm_nicknameLabel.text = model.user_nickname;
    
    NSMutableAttributedString *qyParm_tips = [[NSMutableAttributedString alloc] initWithString:model.short_posts_word];
    qyParm_tips.yy_font = kGlobelRegularFont(14);
    qyParm_tips.yy_color = kTitleColor666;
    
    NSArray<NSTextCheckingResult *> *topicResults = [model.short_posts_word qyFunc_topicRegularExpression];
                       
    for (NSTextCheckingResult *topic in topicResults) {
        if (topic.range.location == NSNotFound && topic.range.length <= 1) continue;
        if ([qyParm_tips yy_attribute:YYTextHighlightAttributeName atIndex:topic.range.location] == nil) {
            [qyParm_tips yy_setColor:kColor(0x3EE0C3) range:topic.range];
            
            YYTextHighlight *qyParm_highlight = [YYTextHighlight new];
            qyParm_highlight.userInfo = @{qyParm_TOPIC_NAME : [qyParm_tips.string substringWithRange:topic.range]};
            [qyParm_tips yy_setTextHighlight:qyParm_highlight range:topic.range];
        }
    }
    
    YYTextContainer *qyParm_container = [YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(250), MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)];
    qyParm_container.maximumNumberOfRows = 1;
    
    self.qyParm_tipsLabel.textLayout = [YYTextLayout layoutWithContainer:qyParm_container text:qyParm_tips];
    
    self.qyParm_circleView.qyParm_totalSecond = [model.short_posts_media_duration floatValue];
    
    self.qyParm_circleView.second = [model.short_posts_media_duration floatValue];
    
    self.qyParm_continueTime = [self.model.short_posts_media_duration floatValue];
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}

- (void)qyFunc_avatar {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchAvatarWithCell:)]) {
        [self.delegate qyFunc_didTouchAvatarWithCell:self];
    }
    
}

- (void)qyFunc_enterRoom {
    
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:self.model.user_id room_id:self.model.user_enter_room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




        
    }];
}

- (void)qyFunc_report {
    
    if (!self.model.user_id.isNotBlank) {
        return;
    }
    
    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    QYCLA_ReportBaseController *report = [[QYCLA_ReportBaseController alloc] init];
    report.user_id = self.model.user_id;
    report.nickname = self.model.user_nickname;
    [vc.navigationController pushViewController:report animated:YES];

}

- (void)qyFunc_voiceStatus {
    
    
    if (self.qyParm_statusButton.selected == YES) {
        self.player.hidden = YES;
        [self qyFunc_removeTimer];
        
        [[QYCLA_CZHAudioPlayer shareInstance] czh_pauseCurrentAudio];
        
    } else {
        
        if ([QYCLA_CZHAudioPlayer shareInstance].qyParm_playStatus == CZHAudioPlayerPause) {
            self.player.hidden = NO;
            [self.player stepToPercentage:0 andPlay:YES];
            [[QYCLA_CZHAudioPlayer shareInstance] czh_resumeCurrentAudio];
            [self qyFunc_addTimer];
        } else if ([QYCLA_CZHAudioPlayer shareInstance].qyParm_playStatus == CZHAudioPlayerNormal) {
            dispatch_async(dispatch_get_global_queue(0, 0), ^{
                
                kWeakObj(self);
                [QYCLA_CZHAvRelationTool czh_playAudioWithVoiceUrl:self.model.short_posts_voice_url qyParm_startPlayingHandler:^{
                    kStrongObj(self);
                    self.player.hidden = NO;
                    [self.player stepToPercentage:0 andPlay:YES];
                    
                    self.qyParm_circleView.second = self.qyParm_continueTime;
                    
                    [self qyFunc_addTimer];
                    
                } qyParm_finishPlayingHandler:^{
                    kStrongObj(self);
                    [self qyFunc_stopVoice];
                    
                }];
                
            });
        }
    }
    
    self.qyParm_statusButton.selected = !self.qyParm_statusButton.selected;
    
    
    
}

- (void)qyFunc_pauseVoice {
    self.player.hidden = YES;
    if ([QYCLA_CZHAudioPlayer shareInstance].qyParm_playStatus == CZHAudioPlayerPlaying) {
        
        [[QYCLA_CZHAudioPlayer shareInstance] czh_pauseCurrentAudio];
        [self qyFunc_removeTimer];
        self.qyParm_statusButton.selected = NO;
        
    } else {
        [QYCLA_CZHAvRelationTool czh_stopAudio];
        [self qyFunc_removeTimer];
        self.qyParm_statusButton.selected = NO;
    }
}


- (void)qyFunc_stopVoice {
    self.player.hidden = YES;
    self.qyParm_continueTime = [self.model.short_posts_media_duration floatValue];
    self.qyParm_statusButton.selected = NO;
    self.qyParm_circleView.second = self.qyParm_continueTime;
    [QYCLA_CZHAvRelationTool czh_stopAudio];
    
    [self qyFunc_removeTimer];
}


- (void)qyFunc_addTimer {
    
    if (!self.qyParm_continueTimer) {
        dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
        self.qyParm_continueTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, queue);
        dispatch_time_t start = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0 * NSEC_PER_SEC));
        uint64_t interval = (uint64_t)(qyParm_PER_TIME * NSEC_PER_SEC);
        dispatch_source_set_timer(self.qyParm_continueTimer, start, interval, 0.0 * NSEC_PER_SEC);
        dispatch_source_set_event_handler(self.qyParm_continueTimer, ^{
            
            self.qyParm_continueTime -= qyParm_PER_TIME;
            
            dispatch_async(dispatch_get_main_queue(), ^{
              
                self.qyParm_circleView.second = self.qyParm_continueTime;
                
                if (self.qyParm_continueTime <= 0) {
                    
                    [self qyFunc_removeTimer];
                 
                }
            });
        });
        dispatch_resume(self.qyParm_continueTimer);
    }
    
}


- (void)qyFunc_removeTimer {
    
    if (self.qyParm_continueTimer) {
        dispatch_cancel(self.qyParm_continueTimer);
        self.qyParm_continueTimer = nil;
    }
}

- (void)qyFunc_touchInLabel:(YYLabel *)label textRange:(NSRange)textRange {
    
    if (!self.model.user_id.isNotBlank) {
        return;
    }

    NSAttributedString *text = label.textLayout.text;
    if (textRange.location >= text.length) return;
    YYTextHighlight *qyParm_highlight = [text yy_attribute:YYTextHighlightAttributeName atIndex:textRange.location];
    NSDictionary *info = qyParm_highlight.userInfo;
    if (info.count == 0) return;

    UIViewController *vc = [QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor];
    
    if (info[qyParm_TOPIC_NAME]) {

        NSString *title = info[qyParm_TOPIC_NAME];

        QYCLA_HNZoneCategoryController *zone = [[QYCLA_HNZoneCategoryController alloc] init];
        zone.position = kHMD("search");

        zone.gk_navTitle = title;
        zone.qyParm_search_key = title;
        [vc.navigationController pushViewController:zone animated:YES];

    }
    
}

- (SVGAParser *)parse {
    if (!_parse) {
        _parse = [[SVGAParser alloc]init];
    }
    return _parse;
}




- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_bgImageView.frame = self.bounds;
    
    CGFloat whiteLayerW = kScaleWidth(290);
    CGFloat whiteLayerH = kScaleWidth(414);
    CGFloat whiteLayerX = (self.qyParm_bgImageView.width - whiteLayerW) * 0.5;
    CGFloat whiteLayerY = (self.qyParm_bgImageView.height - whiteLayerH) * 0.5;
    self.qyParm_whiteLayer.frame = CGRectMake(whiteLayerX, whiteLayerY, whiteLayerW, whiteLayerH);
    
    
    CGFloat maskImageViewY = kScaleWidth(18);
    CGFloat maskImageViewW = kScaleWidth(290);
    CGFloat maskImageViewH = kScaleWidth(280);
    CGFloat maskImageViewX = (self.qyParm_bgImageView.width - maskImageViewW) * 0.5;
    self.qyParm_maskImageView.frame = CGRectMake(maskImageViewX, maskImageViewY, maskImageViewW, maskImageViewH);
  
    
    CGFloat reportButtonX = kScaleWidth(22);
    CGFloat reportButtonY = kScaleWidth(25);
    CGFloat reportButtonW = kScaleWidth(22);
    CGFloat reportButtonH = kScaleWidth(22);
    self.qyParm_reportButton.frame = CGRectMake(reportButtonX, reportButtonY, reportButtonW, reportButtonH);
    
    
    CGFloat roomButtonW = kScaleWidth(115);
    CGFloat roomButtonH = kScaleWidth(22);
    CGFloat roomButtonX = self.width - whiteLayerX - roomButtonW;
    CGFloat roomButtonY = kScaleWidth(25);
    self.qyParm_roomButton.frame = CGRectMake(roomButtonX, roomButtonY, roomButtonW, roomButtonH);
    [self.qyParm_roomButton qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerBottomLeft cornerRadius:roomButtonH * 0.5];
    
    
    CGFloat avatarViewW = AVATAR_WIDTH_HEIGHT;
    CGFloat avatarViewH = AVATAR_WIDTH_HEIGHT;
    CGFloat avatarViewX = (self.width - avatarViewW) * 0.5;
    CGFloat avatarViewY = kScaleWidth(100);
    self.qyParm_avatarView.frame = CGRectMake(avatarViewX, avatarViewY, avatarViewW, avatarViewH);
    [self.qyParm_avatarView qyFunc_cornerAllCornersWithCornerRadius:avatarViewH * 0.5];
    
    CGFloat avatarImageViewW = AVATAR_WIDTH_HEIGHT - 6;
    CGFloat avatarImageViewH = AVATAR_WIDTH_HEIGHT - 6;
    CGFloat avatarImageViewX = avatarViewX + (avatarViewW - avatarImageViewW) * 0.5;
    CGFloat avatarImageViewY = avatarViewY + (avatarViewH - avatarImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
 
    
    
    
    
    CGFloat onlineImageViewW = kScaleWidth(25);
    CGFloat onlineImageViewH = kScaleWidth(25);
    CGFloat onlineImageViewX = self.qyParm_avatarImageView.right - onlineImageViewW;
    CGFloat onlineImageViewY = self.qyParm_avatarImageView.bottom - onlineImageViewH;
    self.qyParm_onlineImageView.frame = CGRectMake(onlineImageViewX, onlineImageViewY, onlineImageViewW, onlineImageViewH);
    
    
    CGFloat cityLabelW = kScaleWidth(100);
    CGFloat cityLabelH = kScaleWidth(18);
    CGFloat cityLabelX = 0;
    CGFloat cityLabelY = self.height - cityLabelH - kScaleWidth(25);
    self.qyParm_cityLabel.frame = CGRectMake(cityLabelX, cityLabelY, cityLabelW, cityLabelH);
 
    
    
    CGFloat ageLabelW = kScaleWidth(100);;
    CGFloat ageLabelH = cityLabelH;
    CGFloat ageLabelX = (self.width - ageLabelW) * 0.5;
    CGFloat ageLabelY = cityLabelY;
    self.qyParm_ageLabel.frame = CGRectMake(ageLabelX, ageLabelY, ageLabelW, ageLabelH);

    
    CGFloat zodiacLabelW = kScaleWidth(100);
    CGFloat zodiacLabelH = cityLabelH;
    CGFloat zodiacLabelX = self.width - zodiacLabelW;
    CGFloat zodiacLabelY = ageLabelY;
    self.qyParm_zodiacLabel.frame = CGRectMake(zodiacLabelX, zodiacLabelY, zodiacLabelW, zodiacLabelH);
 
    
    
    CGFloat statusButtonW = kScaleWidth(58);
    CGFloat statusButtonH = kScaleWidth(58);
    CGFloat statusButtonX = self.width - statusButtonW - kScaleWidth(27);
    CGFloat statusButtonY = self.qyParm_maskImageView.bottom - statusButtonH * 0.5;
    self.qyParm_statusButton.frame = CGRectMake(statusButtonX, statusButtonY, statusButtonW, statusButtonH);

    
    CGFloat playerW = kScaleWidth(60);
    CGFloat playerH = kScaleWidth(180);
    CGFloat playerX = statusButtonX + (statusButtonW - playerW) * 0.5;;
    CGFloat playerY = statusButtonY - playerH;
    self.player.frame = CGRectMake(playerX, playerY, playerW, playerH);
    
    
    CGFloat circleViewW = statusButtonW + kScaleWidth(1);
    CGFloat circleViewH = statusButtonH + kScaleWidth(1);
    CGFloat circleViewX = statusButtonX + (statusButtonW - circleViewW) * 0.5;
    CGFloat circleViewY = statusButtonY + (statusButtonH - circleViewH) * 0.5;
    self.qyParm_circleView.frame = CGRectMake(circleViewX, circleViewY, circleViewW, circleViewH);

    
    CGFloat nicknameLabelX = kScaleWidth(35);
    CGFloat nicknameLabelY = self.qyParm_maskImageView.bottom + kScaleWidth(23);
    CGFloat nicknameLabelW = statusButtonX - nicknameLabelX - kScaleWidth(10);
    CGFloat nicknameLabelH = kScaleWidth(21);
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
 
    
    CGFloat tipsLabelX = nicknameLabelX;
    CGFloat tipsLabelY = self.qyParm_nicknameLabel.bottom + kScaleWidth(15);
    CGFloat tipsLabelW = self.qyParm_tipsLabel.textLayout.textBoundingSize.width;
    CGFloat tipsLabelH = self.qyParm_tipsLabel.textLayout.textBoundingSize.height;
    self.qyParm_tipsLabel.frame = CGRectMake(tipsLabelX, tipsLabelY, tipsLabelW, tipsLabelH);
    
}

@end
