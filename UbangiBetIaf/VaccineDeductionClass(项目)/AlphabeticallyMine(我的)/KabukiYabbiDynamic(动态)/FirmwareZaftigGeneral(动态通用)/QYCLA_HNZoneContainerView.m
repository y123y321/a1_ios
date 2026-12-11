
#import "QYCLA_HNZoneContainerView.h"
#import "QYCLA_YYPhotoGroupView.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_ZoneImagesContentView.h"
#import "QYCLA_HNPrivateChatVideoPlayerController.h"
#import "QYCLA_HNZoneCategoryController.h"
#import "QYCLA_ZoneEnterRoomView.h"
#import "QYCLA_BubbleVoiceView.h"
#import "QYCLA_AvatarView.h"
#import "QYCLA_OnlineStatusView.h"
#import "QYCLA_UserInfoBaseLevelView.h"
#import "QYCLA_XZTagBottomView.h"
#import "QYCLA_GiftVideoPlayView.h"

@interface QYCLA_HNZoneContainerView ()

//等级的角标
@property (nonatomic, strong) QYCLA_UserInfoBaseLevelView *qyParm_userLevelView;

//置顶的角标

@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;


@property (nonatomic, strong) UIImageView * sexImg;
//@property (nonatomic, strong) UILabel * sexLab;


@property (nonatomic, weak) UIImageView *qyParm_officalImg;

//是否正在直播中
@property (nonatomic, weak) QYCLA_ZoneEnterRoomView *qyParm_enterRoomButton;

@property (nonatomic, weak) YYLabel *qyParm_contentLabel;

@property (nonatomic, weak) UIButton *showChangeContentBtn;

@property (nonatomic, weak) QYCLA_ZoneImagesContentView *imagesView;
@property (nonatomic, weak) QYCLA_ZoneVideoContentView *qyParm_videoView;
@property (nonatomic, weak) QYCLA_BubbleVoiceView *qyParm_voiceView;


@property (nonatomic, weak) QYCLA_CustomButton *qyParm_likeButton;

@property (nonatomic, weak) QYCLA_CustomButton *qyParm_commentsButton;

@property (nonatomic, strong) QYCLA_HNZoneLayout *layout;

@property (nonatomic, strong) QYCLA_XZTagBottomView *bottomView;

//表情包的View
@property (nonatomic, strong) QYCLA_BUserImageView *moodView;




@end

@implementation QYCLA_HNZoneContainerView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self ttz_createView];
        
    }
    return self;
}

- (void)ttz_createView {
    
    QYCLA_AvatarView *qyParm_avatarView = [[QYCLA_AvatarView alloc] init];
    [qyParm_avatarView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)]];
    [self addSubview:qyParm_avatarView];
    self.qyParm_avatarView = qyParm_avatarView;

    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textColor = kTitleColor222;
    qyParm_nicknameLabel.font = kGlobelSemiboldFont(14);
    [self addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    //男女
//   [self addSubview:self.sexLab];
//   [self.sexLab mas_makeConstraints:^(MASConstraintMaker *make) {
//       make.centerY.equalTo(qyParm_nicknameLabel);
//       make.left.equalTo(qyParm_nicknameLabel.mas_right).offset(kScaleWidth(4));
//       make.width.offset(kScaleWidth(33));
//       make.height.offset(kScaleWidth(13));
//
//   }];
   [self addSubview:self.sexImg];
   [self.sexImg mas_makeConstraints:^(MASConstraintMaker *make) {
       make.width.height.offset(kScaleWidth(14));
       make.centerY.equalTo(qyParm_nicknameLabel);
       make.left.equalTo(qyParm_nicknameLabel.mas_right).offset(kScaleWidth(3));
   }];
    
    
    //等级的角标
    QYCLA_UserInfoBaseLevelView *qyParm_levelView = [[QYCLA_UserInfoBaseLevelView alloc] init];
    [self addSubview:qyParm_levelView];
    self.qyParm_userLevelView = qyParm_levelView;
    [self.qyParm_userLevelView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_nicknameLabel);
        make.top.equalTo(qyParm_nicknameLabel.mas_bottom).offset(kScaleWidth(12));
    }];
    

    //官方的icon
    UIImageView *qyParm_officalLabel = [UIImageView qyFunc_markImageByName:kHMD("icon_room_official")];
    [self addSubview:qyParm_officalLabel];
    self.qyParm_officalImg = qyParm_officalLabel;
    [self.qyParm_officalImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.sexImg.mas_right).offset(kScaleWidth(4));
        make.centerY.equalTo(self.sexImg);
        make.width.offset(kScaleWidth(34));
        make.height.offset(kScaleWidth(15));
    }];
 
    
    //直播状态的按钮
    QYCLA_ZoneEnterRoomView *qyParm_enterRoomButton = [[QYCLA_ZoneEnterRoomView alloc] init];
    [qyParm_enterRoomButton addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_enterRoom)]];
    [self addSubview:qyParm_enterRoomButton];
    self.qyParm_enterRoomButton = qyParm_enterRoomButton;
    [qyParm_enterRoomButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(12));
        make.height.offset(kScaleWidth(14));
        make.left.equalTo(self.sexImg.mas_right).offset(kScaleWidth(4));
        make.centerY.equalTo(self.sexImg);
    }];
    
    //时间
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textColor = kTitleColor666;
    qyParm_timeLabel.font = kGlobelMediumFont(12);
    qyParm_timeLabel.textAlignment = NSTextAlignmentRight;
    qyParm_timeLabel.numberOfLines = 1;
    [self addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    [qyParm_timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(70));
        make.height.offset(kScaleWidth(20));
        make.right.offset(-kScaleWidth(16));
        make.centerY.equalTo(qyParm_nicknameLabel);
    }];
    
    

    
    //更多
    UIButton *qyParm_moreButton = [[UIButton alloc] init];
    
    UIImage *moreImage = [[UIImage imageNamed:kHMD("icon_more")] imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
    [qyParm_moreButton setTintColor:[UIColor blackColor]];

    [qyParm_moreButton setImage:moreImage forState:UIControlStateNormal];
    qyParm_moreButton.tag = TTZZoneDetailViewClickMore;
    [qyParm_moreButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_moreButton];
    self.qyParm_moreButton = qyParm_moreButton;
    
    //置顶
    UILabel *qyParm_topLab = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(8)];
    qyParm_topLab.layer.cornerRadius = kScaleWidth(3);
    qyParm_topLab.layer.masksToBounds = true;
    qyParm_topLab.backgroundColor = kRed3Color;
    qyParm_topLab.text = @"置顶";
    qyParm_topLab.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_topLab];
    self.qyParm_topLab = qyParm_topLab;
    [qyParm_topLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(27), kScaleWidth(14)));
        make.centerY.equalTo(qyParm_levelView);
        make.right.equalTo(self.qyParm_moreButton.mas_right);
    }];
    
    
    //内容的Lab
    YYLabel *qyParm_contentLabel = [[YYLabel alloc] init];
    qyParm_contentLabel.textVerticalAlignment =  YYTextVerticalAlignmentBottom;
    [self addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    MJWeakSelf
    qyParm_contentLabel.highlightTapAction = ^(UIView *containerView, NSAttributedString *text, NSRange range, CGRect rect) {
        [weakSelf qyFunc_touchInLabel:(YYLabel *)containerView textRange:range];
    };
    
    //表情包
    QYCLA_BUserImageView *moodView =  [QYCLA_BUserImageView new];
    moodView.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:moodView];
    self.moodView = moodView;
    
    
    UIButton *showChangeContentBtn = [[UIButton alloc] init];
    [showChangeContentBtn setTitleColor:kColor(0x66C7F2) forState:UIControlStateNormal];
    showChangeContentBtn.titleLabel.font = kGlobelRegularFont(14);
//    [showChangeContentBtn setTitle:@"收起" forState:UIControlStateSelected];
//    [showChangeContentBtn setTitle:@"展开" forState:UIControlStateNormal];
    [showChangeContentBtn setTitle:@"查看更多" forState:UIControlStateNormal];
//    [showChangeContentBtn addTarget:self action:@selector(clickChange:) forControlEvents:UIControlEventTouchUpInside];
    showChangeContentBtn.userInteractionEnabled = NO;
    [self addSubview:showChangeContentBtn];
    self.showChangeContentBtn = showChangeContentBtn;
    
    
    QYCLA_ZoneImagesContentView *imagesView = [[QYCLA_ZoneImagesContentView alloc] init];
    [self addSubview:imagesView];
    self.imagesView = imagesView;

    
    QYCLA_ZoneVideoContentView *qyParm_videoView = [[QYCLA_ZoneVideoContentView alloc] init];
    [self addSubview:qyParm_videoView];
    self.qyParm_videoView = qyParm_videoView;
    qyParm_videoView.qyParm_touchVideoHandler = ^{
        
//        QYCLA_GiftVideoPlayView *view = [QYCLA_GiftVideoPlayView new];
//        view.frame = CGRectMake(0, 0, kWidth, kHeight);
//
//        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].view addSubview:view];
//        view.videoUrl = weakSelf.layout.qyParm_zoneModel.short_posts_video;
//        return;
        QYCLA_HNPrivateChatVideoPlayerController *video = [[QYCLA_HNPrivateChatVideoPlayerController alloc] init];
        video.qyParm_videoUrl = [NSURL URLWithString:weakSelf.layout.qyParm_zoneModel.short_posts_video];
        video.modalPresentationStyle = UIModalPresentationOverCurrentContext;
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentViewController:video animated:YES completion:nil];
    };
 
    QYCLA_BubbleVoiceView *qyParm_voiceView = [[QYCLA_BubbleVoiceView alloc] init];
    [self addSubview:qyParm_voiceView];
    self.qyParm_voiceView = qyParm_voiceView;
    qyParm_voiceView.qyParm_playHandler = ^{
        [weakSelf qyFunc_playVoice];
    };
    
    //评论的按钮
    QYCLA_CustomButton *qyParm_commentsButton = [[QYCLA_CustomButton alloc] init];
    [qyParm_commentsButton setImage:kIMAGEMake(kHMD("timeline_comment")) forState:UIControlStateNormal];
    qyParm_commentsButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_commentsButton setTitleColor:kColor(0x333333) forState:UIControlStateNormal];
    qyParm_commentsButton.qyParm_customType = YZECustomTypeTitleRightImageLeftLeft;
    qyParm_commentsButton.margin = kScaleWidth(3);
    qyParm_commentsButton.userInteractionEnabled = NO;
    [self addSubview:qyParm_commentsButton];
    self.qyParm_commentsButton = qyParm_commentsButton;
    
    //点赞
    QYCLA_CustomButton *qyParm_likeButton = [[QYCLA_CustomButton alloc] init];
    qyParm_likeButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_likeButton setImage:kIMAGEMake(kHMD("timeline_praise_yes")) forState:UIControlStateSelected];
    [qyParm_likeButton setTitleColor:kColor(0x333333) forState:UIControlStateSelected];
    [qyParm_likeButton setImage:kIMAGEMake(kHMD("timeline_praise_no")) forState:UIControlStateNormal];
    [qyParm_likeButton setTitleColor:kColor(0x333333) forState:UIControlStateNormal];
    qyParm_likeButton.tag = TTZZoneDetailViewClickLike;
    qyParm_likeButton.qyParm_customType = YZECustomTypeTitleRightImageLeftLeft;
    qyParm_likeButton.margin = kScaleWidth(3);
    [qyParm_likeButton addTarget:self action:@selector(buttonClick:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_likeButton];
    self.qyParm_likeButton = qyParm_likeButton;

    
    self.bottomView = [[QYCLA_XZTagBottomView alloc] init];
    self.bottomView.qyParm_cilkTitleAction = ^(NSString * _Nonnull titles) {
        if (weakSelf.qyParm_tagClickHandler) {
            weakSelf.qyParm_tagClickHandler(titles);
        }
    };
    [self addSubview:self.bottomView];
}

- (void)qyFunc_setViewDataWithLayout:(QYCLA_HNZoneLayout *)layout {
    self.layout = layout;
    //头像
    HNZoneModel *qyParm_zoneModel = layout.qyParm_zoneModel;
    [self.qyParm_avatarView qyFunc_setViewDataWithAvatarUrl:qyParm_zoneModel.user_avatar decorationUrl:qyParm_zoneModel.user_frame_source WithSvgaUrl:qyParm_zoneModel.user_avatar_frame_svga];
    //昵称
    if ([layout.qyParm_zoneModel.is_last_month_super_user isEqualToString:@"Y"]) {
        self.qyParm_nicknameLabel.textColor = kColor(0xE20900);
    }else{
        self.qyParm_nicknameLabel.textColor = kTitleColor222;
    }
    self.qyParm_nicknameLabel.text = layout.qyParm_nicknameString;
    
    //男女
    self.sexImg.image = kIMAGEMake([qyParm_zoneModel.user_gender qyFunc_returnSexImageNamedWithUserGender]);
//    if ([qyParm_zoneModel.user_gender isEqualToString:kMale]) {
//        self.sexLab.textColor = [UIColor whiteColor];
//        self.sexLab.backgroundColor = kRGBColor(0x3EC6FF, 1);
//    }else{
//        self.sexLab.textColor = [UIColor whiteColor];
//        self.sexLab.backgroundColor = [kPinkColor colorWithAlphaComponent:1];
//    }
//    self.sexLab.text = [NSString stringWithFormat:@"     %@  ",[qyParm_zoneModel.user_birth qyFunc_returnAgeWithUserBirth]];

    
    //等级的iew
    [self.qyParm_userLevelView setQyParm_levelImg:qyParm_zoneModel.user_rich_level qyParm_charm:qyParm_zoneModel.user_charm_level jw:qyParm_zoneModel.user_nobility_source];
    
    if (qyParm_zoneModel.short_posts_update_time) {
        self.qyParm_timeLabel.text = [qyParm_zoneModel.short_posts_update_time qyFunc_returnDynamicDateFromTimeStamp];
    }else{
        self.qyParm_timeLabel.text = @"";
    }
    
    self.qyParm_contentLabel.origin = layout.qyParm_contentLabelLayout.origin;
    self.qyParm_contentLabel.size = layout.qyParm_contentLabelLayout.size;
    self.qyParm_contentLabel.textLayout = layout.qyParm_contentTextLayout;

    if (qyParm_zoneModel.short_posts_mood_word.isNotBlank && qyParm_zoneModel.short_posts_mood_icon.isNotBlank) {
        self.moodView.hidden = false;
        [self.moodView qyFunc_setImageWithUrl:qyParm_zoneModel.short_posts_mood_icon];
    }else{
        self.moodView.hidden = true;
    }
    
    self.qyParm_officalImg.hidden = ![qyParm_zoneModel.user_is_superadmin isEqualToString:@"Y"];
    self.qyParm_enterRoomButton.hidden = !(qyParm_zoneModel.user_enter_room_id.isNotBlank && ![qyParm_zoneModel.user_enter_room_id isEqualToString:@"0"]);
    

    //更新布局
    if (self.qyParm_officalImg.hidden){
        [self.qyParm_enterRoomButton mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.width.offset(kScaleWidth(12));
            make.height.offset(kScaleWidth(14));
            make.left.equalTo(self.sexImg.mas_right).offset(kScaleWidth(4));
            make.centerY.equalTo(self.sexImg);
        }];
    }else{
        [self.qyParm_enterRoomButton mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.width.offset(kScaleWidth(12));
            make.height.offset(kScaleWidth(14));
            make.left.equalTo(self.qyParm_officalImg.mas_right).offset(kScaleWidth(4));
            make.centerY.equalTo(self.qyParm_officalImg);
        }];
    }
    
    [self.qyParm_enterRoomButton mas_updateConstraints:^(MASConstraintMaker *make) {
            
    }];
    
    [self.qyParm_commentsButton setTitle:qyParm_zoneModel.short_posts_comment_num forState:UIControlStateNormal];
    
    [self.qyParm_likeButton setTitle:qyParm_zoneModel.short_posts_like_num forState:UIControlStateNormal];
    
    self.qyParm_likeButton.selected = qyParm_zoneModel.posts_like_id;

    if (!self.qyParm_moreButton.hidden) {
        self.qyParm_topLab.hidden = [qyParm_zoneModel.short_posts_is_top isEqualToString:@"N"];
    }

    if (qyParm_zoneModel.zoneType == TTZZoneTypeImage) {
        [self.imagesView qyFunc_setImagesContentViewDataWithModel:qyParm_zoneModel];
        self.imagesView.hidden = NO;
    } else {
        self.imagesView.hidden = YES;
    }
    
    
    if (qyParm_zoneModel.zoneType == TTZZoneTypeVideo) {
        
        self.qyParm_videoView.hidden = NO;
        [self.qyParm_videoView qyFunc_setVideoContentViewDataWithModel:qyParm_zoneModel];
    } else {
        self.qyParm_videoView.hidden = YES;
    }
 
    
    if (qyParm_zoneModel.zoneType == TTZZoneTypeVoice) {
        self.qyParm_voiceView.hidden = NO;
        
        [self.qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:qyParm_zoneModel.short_posts_voice_url voiceDuration:qyParm_zoneModel.short_posts_media_duration bubbleUrl:qyParm_zoneModel.user_bubble_info.user_bubble_source qyParm_gifModel:qyParm_zoneModel.user_bubble_info.user_bubble_gif_list isPlaying:qyParm_zoneModel.isPlaying];
        
      
    } else {
        self.qyParm_voiceView.hidden = YES;
    }
        
    self.bottomView.titles = qyParm_zoneModel.tag;


    [self setNeedsLayout];
    [self layoutIfNeeded];
}





- (void)qyFunc_touchInLabel:(YYLabel *)label textRange:(NSRange)textRange {
    
    NSAttributedString *text = label.textLayout.text;
    if (textRange.location >= text.length) return;
    YYTextHighlight *qyParm_highlight = [text yy_attribute:YYTextHighlightAttributeName atIndex:textRange.location];
    NSDictionary *info = qyParm_highlight.userInfo;
    if (info.count == 0) return;
    
    if (info[qyParm_TOPIC_NAME]) {
        
        NSString *title = info[qyParm_TOPIC_NAME];
        
        QYCLA_HNZoneCategoryController *zone = [[QYCLA_HNZoneCategoryController alloc] init];
        zone.position = kHMD("search");

        zone.gk_navTitle = title;
        zone.qyParm_search_key = title;
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:zone animated:YES];
        
    }
    
}

- (void)qyFunc_followButtonClick {
    
    [self buttonClick:self.qyParm_likeButton];
    
}

- (void)qyFunc_enterRoom {
    
    [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:self.layout.qyParm_zoneModel.user_id room_id:self.layout.qyParm_zoneModel.user_enter_room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




        
    }];
    
}

- (void)qyFunc_playVoice {
    if (self.qyParm_clickHandler) {
        self.qyParm_clickHandler(self.layout, TTZZoneDetailViewClickVoice, self);
    }
}

- (void)qyFunc_tapAvatar {
    if (self.qyParm_clickHandler) {
        self.qyParm_clickHandler(self.layout, TTZZoneDetailViewClickAvatar, self);
    }
}

/// 展开收起
//- (void)clickChange:(id)sender {
//    if (self.qyParm_clickHandler) {
//        UIButton *button = (UIButton *)sender;
//        button.selected = !button.selected;
//        self.layout.qyParm_zoneModel.showAllText = button.selected;
//        self.qyParm_clickHandler(self.layout, TTZZoneDetailViewClickChange, self);
//    }
//}

- (void)buttonClick:(id)sender {
 
    if ([sender isKindOfClass:[UITapGestureRecognizer class]]) {
        UITapGestureRecognizer *gr = (UITapGestureRecognizer *)sender;
        UIView *view = gr.view;
        
        if (self.qyParm_clickHandler) {
            self.qyParm_clickHandler(self.layout, view.tag, self);
        }
    } else if ([sender isKindOfClass:[UIButton class]]) {
        
        UIButton *button = (UIButton *)sender;
        
        if (self.qyParm_clickHandler) {
            self.qyParm_clickHandler(self.layout, button.tag, self);
        }
    }   
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    CGFloat avatarViewW = self.layout.qyParm_avatarImageViewLayout.size.width * scale;
    CGFloat avatarViewH = self.layout.qyParm_avatarImageViewLayout.size.height * scale;
    CGFloat avatarViewX = self.layout.qyParm_avatarImageViewLayout.origin.x + (self.layout.qyParm_avatarImageViewLayout.size.width - avatarViewW) * 0.5;
    CGFloat avatarViewY = self.layout.qyParm_avatarImageViewLayout.origin.y + (self.layout.qyParm_avatarImageViewLayout.size.height - avatarViewH) * 0.5;
    
    self.qyParm_avatarView.frame = CGRectMake(avatarViewX, avatarViewY, avatarViewW, avatarViewH);
    
    self.qyParm_nicknameLabel.frame = self.layout.qyParm_nicknameLabelLayout;
        
    self.qyParm_moreButton.frame = self.layout.qyParm_moreButtonLayout;

    self.showChangeContentBtn.frame = self.layout.showMoreLabelLayout;
    
    self.imagesView.frame = self.layout.imagesViewLayout;
    
    self.qyParm_videoView.frame = self.layout.qyParm_videoViewLayout;
    
    self.qyParm_voiceView.frame = self.layout.qyParm_voiceViewLayout;
    
    self.qyParm_commentsButton.frame = self.layout.qyParm_commentsButtonLayout;
    
    self.qyParm_likeButton.frame = self.layout.qyParm_likeButtonLayout;
        
    self.bottomView.frame = self.layout.bottomLayout;
    


    self.moodView.frame = CGRectMake(self.qyParm_contentLabel.mj_x, self.qyParm_contentLabel.mj_y-kScaleWidth(2), kScaleWidth(21), kScaleWidth(21));
}

-(UIImageView *)sexImg{
    if (!_sexImg){
        _sexImg = [[UIImageView alloc] init];
        _sexImg.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _sexImg;
}
//-(UILabel *)sexLab{
//    if (!_sexLab){
//        _sexLab = [[UILabel alloc] init];
//        _sexLab.textColor = kWhiteColor;
//        _sexLab.font = kGlobelRegularFont(10);
//        kCornerViewBorderRadius(self.sexLab, 6.5, 0, [UIColor clearColor]);
//    }
//    return _sexLab;
//}

@end
