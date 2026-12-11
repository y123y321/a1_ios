
#import "QYCLA_SingleSeatBaseView.h"
#import "QYCLA_SVGPas.h"

@interface QYCLA_SingleSeatBaseView ()

@property (nonatomic, assign) CGFloat qyParm_durationTime;

@property (nonatomic, assign) NSInteger qyParm_countDownTime;


@end

@implementation QYCLA_SingleSeatBaseView

- (instancetype)init {
    
    if (self = [super init]) {
        
        self.backgroundColor = [UIColor clearColor];
        
        
        [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapSeat)]];
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addObserver];
        
    }
    return self;
}

- (void)qyFunc_addObserver {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_closeRoom) name:qyParm_MCOCloseRoomNotification object:nil];
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_countDown) name:qyParm_MCOVoiceRoomTimerNotification object:nil];
    
    MJWeakSelf;
    [self.qyParm_magicImageView addObserverBlockForKeyPath:kHMD("currentAnimatedImageIndex") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {


        if ([newVal integerValue] == weakSelf.qyParm_magicImageView.animationImages.count) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf.qyParm_magicImageView stopAnimating];
                weakSelf.qyParm_magicImageView.image = [UIImage new];
                weakSelf.qyParm_magicImageView.hidden = true;
            });
        }
    }];
    
}


- (void)qyFunc_setUpView {
    
    QYCLA_SeatRippleView *qyParm_rippleView = [[QYCLA_SeatRippleView alloc] initWithFrame:CGRectMake(0, 0, RIPPLE_WIDTH_HEIGHT, RIPPLE_WIDTH_HEIGHT)];
    qyParm_rippleView.hidden = YES;
    [self addSubview:qyParm_rippleView];
    self.qyParm_rippleView = qyParm_rippleView;
    
    QYCLA_BUserImageView *qyParm_seatImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_seatImageView.layer.masksToBounds = YES;
    qyParm_seatImageView.layer.cornerRadius = AVATAR_WIDTH_HEIGHT * 0.5;
    qyParm_seatImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:qyParm_seatImageView];
    self.qyParm_seatImageView = qyParm_seatImageView;
    
    UILabel *qyParm_countDownLabel = [[UILabel alloc] init];
    qyParm_countDownLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_countDownLabel.backgroundColor = kRGBColor(0x000000, 0.2);
    qyParm_countDownLabel.font = kGlobelRegularFont(11);
    qyParm_countDownLabel.textColor = kColor(0xffffff);
    [qyParm_seatImageView addSubview:qyParm_countDownLabel];
    self.qyParm_countDownLabel = qyParm_countDownLabel;
    
    QYCLA_BUserBoxImageView *qyParm_decorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_decorationImageView.userInteractionEnabled = NO;
    qyParm_decorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:qyParm_decorationImageView];
    self.qyParm_decorationImageView = qyParm_decorationImageView;
    
    SVGAPlayer *svgapl = [SVGAPlayer new];
    [self addSubview:svgapl];
    self.svgpaly = svgapl;
    svgapl.userInteractionEnabled = false;
    svgapl.contentMode = UIViewContentModeScaleAspectFit;
    svgapl.whc_SizeEqualView(qyParm_decorationImageView).whc_CenterToView(CGPointZero, qyParm_decorationImageView);

    
    UIImageView *qyParm_micClosedImageView = [[UIImageView alloc] init];
    qyParm_micClosedImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_function_mic_close")];

    [self addSubview:qyParm_micClosedImageView];
    self.qyParm_micClosedImageView = qyParm_micClosedImageView;
    
    
    QYCLA_BUserBoxImageView *animatedImageView = [[QYCLA_BUserBoxImageView alloc] init];
    animatedImageView.hidden = YES;
    [self addSubview:animatedImageView];
    self.animatedImageView = animatedImageView;
    
    
    QYCLA_BUserBoxImageView *qyParm_magicImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_magicImageView.hidden = YES;
    [self addSubview:qyParm_magicImageView];
    self.qyParm_magicImageView = qyParm_magicImageView;
    
    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_nicknameLabel.textColor = kColor(0xffffff);
    qyParm_nicknameLabel.font = kGlobelRegularFont(10);
    [self addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    
    UILabel *qyParm_boosLabel = [[UILabel alloc] init];
    qyParm_boosLabel.text = @"老板";
    qyParm_boosLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_boosLabel.backgroundColor = kColor(0xFFB440);
    qyParm_boosLabel.font = kGlobelRegularFont(10);
    qyParm_boosLabel.textColor = kColor(0xffffff);
    qyParm_boosLabel.hidden = true;
    kCornerViewBorderRadius(qyParm_boosLabel, kScaleWidth(7), 0, [UIColor whiteColor]);
    [self addSubview:qyParm_boosLabel];
    self.qyParm_boosLabel = qyParm_boosLabel;
    
    
}


- (void)qyFunc_setSeatViewDataWithModel:(YZEVoiceRoomBaseRoomSeatModel *)qyParm_seatModel {
    self.qyParm_seatModel = qyParm_seatModel;
    
    if (qyParm_seatModel.is_last_month_super_user.isNotBlank && [qyParm_seatModel.is_last_month_super_user isEqualToString:@"Y"]) {
        self.qyParm_nicknameLabel.textColor = kColor(0xFFFF47);
    }else{
        self.qyParm_nicknameLabel.textColor = kColor(0xffffff);
    }
    
    
    if (![qyParm_seatModel.user_id isEqualToString:@"0"] && qyParm_seatModel.user_id.isNotBlank) {
        [self.qyParm_seatImageView qyFunc_setImageUserWithUrl:qyParm_seatModel.user_avatar];
        
        if ([qyParm_seatModel.room_seat_voice_flg isEqualToString:@"N"]) {
            self.qyParm_micClosedImageView.hidden  = NO;
        } else {
            if (qyParm_seatModel.isMuteBySelf == YES) {
                self.qyParm_micClosedImageView.hidden = NO;
            } else {
                self.qyParm_micClosedImageView.hidden = YES;
            }
        }
        self.animatedImageView.hidden = !qyParm_seatModel.isShowingEmoticon;
        self.qyParm_rippleView.hidden = NO;

        
        if (qyParm_seatModel.user_avatar_frame_svga.isNotBlank && [qyParm_seatModel.user_avatar_frame_svga hasSuffix:@".svga"]) {
            self.qyParm_decorationImageView.hidden = true;
            self.svgpaly.hidden = false;
            
            NSString *url = qyParm_seatModel.user_avatar_frame_svga;
            if(![url hasPrefix:@"http"]){
                url = kstrForMat(KLocalUserDefault.vipModel.ornament_source_prefix, qyParm_seatModel.user_avatar_frame_svga);
            }
            MJWeakSelf
            [KKPSVG parseUrl:url completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                weakSelf.svgpaly.videoItem = videoItem;
                [weakSelf.svgpaly startAnimation];
            } failureBlock:^(NSError * _Nullable error) {
                [weakSelf showDecoration:qyParm_seatModel.user_frame_source];
            }];
        }else{
            [self showDecoration:qyParm_seatModel.user_frame_source];
        }
        
        
    } else {
        
        self.qyParm_decorationImageView.hidden = self.svgpaly.hidden = YES;
        if ([qyParm_seatModel.room_seat_open_flg isEqualToString:@"N"]) {
            self.qyParm_seatImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_seat_normal_lock")];
        } else {
            self.qyParm_seatImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("room_seat_normal")];
        }
        
        self.qyParm_micClosedImageView.hidden = YES;
        self.qyParm_rippleView.hidden = YES;
        self.animatedImageView.hidden = YES;
        [self qyFunc_closeRoom];
    }
    
    
    self.qyParm_countDownTime = qyParm_seatModel.room_seat_count_down_duration;
    
    if (qyParm_seatModel.room_seat_count_down_duration > 0) {
        self.qyParm_countDownLabel.hidden = NO;
        self.qyParm_countDownLabel.text = [NSString stringWithFormat:kHMD("%lds"), self.qyParm_countDownTime];
    } else {
        self.qyParm_countDownLabel.hidden = YES;;
    }
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)showDecoration:(NSString *)decorationUrl {
    self.svgpaly.hidden = true;
    self.qyParm_decorationImageView.hidden = !decorationUrl.isNotBlank;
    [self.qyParm_decorationImageView qyFunc_setImageWithUrl:decorationUrl];
}


- (void)qyFunc_showRipple {
    if (self.qyParm_seatModel.isMuteBySelf == YES || [self.qyParm_seatModel.room_seat_voice_flg isEqualToString:@"N"]) {

    } else {
        [self.qyParm_rippleView qyFunc_showRipple];
    }
}

- (void)qyFunc_showRippleWithEffUrl:(NSString *)url {
    if (self.qyParm_seatModel.isMuteBySelf == YES || [self.qyParm_seatModel.room_seat_voice_flg isEqualToString:@"N"]) {

    } else {
        self.qyParm_rippleView.qyParm_effectsUrl = url;
        [self.qyParm_rippleView qyFunc_showRipple];
    }
}

- (void)qyFunc_TeamGameShowRippleWithEffUrl:(NSString *)url {
    self.qyParm_rippleView.qyParm_effectsUrl = url;
    [self.qyParm_rippleView qyFunc_showRipple];
}

- (void)qyFunc_Hide {
    [self.qyParm_rippleView qyFunc_hideRipple];
}



- (void)qyFunc_countDown {
    
    if (self.qyParm_countDownTime > 0) {
        
        self.qyParm_countDownTime--;
        
        self.qyParm_countDownLabel.text = [NSString stringWithFormat:kHMD("%lds"), self.qyParm_countDownTime];

        
        self.qyParm_seatModel.room_seat_count_down_duration = self.qyParm_countDownTime;
        
        
    } else {
        self.qyParm_countDownLabel.hidden = YES;
    }
    
    if (self.qyParm_durationTime > 0) {
        self.qyParm_durationTime --;
    } else {
        [self qyFunc_closeRoom];
    }
}


- (void)qyFunc_closeRoom {
    
    [self.animatedImageView stopAnimating];
    self.animatedImageView.hidden = YES;
    if (self.qyParm_seatModel != nil) {
        self.qyParm_seatModel.isShowingEmoticon = NO;
    }
    
}


- (void)qyFunc_showEmoticonWithGifImage:(SDAnimatedImage *)gifImage :(NSString *)giftSource{


    
    if ([self.qyParm_seatModel.user_id isEqualToString:@"0"] || !self.qyParm_seatModel.user_id.isNotBlank) {

        return;
    }
    
    self.qyParm_seatModel.isShowingEmoticon = YES;
    
    self.animatedImageView.image = gifImage;
    
    if (gifImage == nil) {
        kWeakObj(self);
        [self.animatedImageView qyFunc_setImageWithUrl:giftSource completion:^(UIImage * _Nonnull image) {
            kStrongObj(self);
            if (!image) return ;
            self.animatedImageView.image = image;
            self.animatedImageView.hidden = NO;
            self.qyParm_durationTime = 3.0;
        }];
    }

    
    self.animatedImageView.hidden = NO;
    self.qyParm_durationTime = 3.0;
    
}

- (void)qyFunc_showMagiGiftWithGifSource:(NSString *)gifSource {
    if ([self.qyParm_seatModel.user_id isEqualToString:@"0"] || !self.qyParm_seatModel.user_id.isNotBlank) {
        return;
    }
    self.qyParm_magicImageView.hidden = false;
    [self.qyParm_magicImageView qyFunc_setImageWithUrl:gifSource];
}

- (void)qyFunc_tapSeat {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchSeatWithSingleSeatView:)]) {
        [self.delegate qyFunc_didTouchSeatWithSingleSeatView:self];
    }
    
}


- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat avatarImageViewW = AVATAR_WIDTH_HEIGHT;
    CGFloat avatarImageViewH = AVATAR_WIDTH_HEIGHT;
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    CGFloat decorationImageViewW = avatarImageViewW * scale;
    CGFloat decorationImageViewH = avatarImageViewH * scale;
    CGFloat decorationImageViewX = (self.width - decorationImageViewW) * 0.5;
    CGFloat decorationImageViewY = 0;
    self.qyParm_decorationImageView.frame = CGRectMake(decorationImageViewX, decorationImageViewY, decorationImageViewW, decorationImageViewH);
    
    
    
    CGFloat avatarImageViewX = (self.width - avatarImageViewW) * 0.5;
    CGFloat avatarImageViewY = decorationImageViewY + (decorationImageViewH - avatarImageViewH) * 0.5;
    self.qyParm_seatImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    
    
    self.qyParm_countDownLabel.frame = self.qyParm_seatImageView.bounds;
    
    CGFloat rippleViewW = RIPPLE_WIDTH_HEIGHT;
    CGFloat rippleViewH = RIPPLE_WIDTH_HEIGHT;
    CGFloat rippleViewX = avatarImageViewX + (avatarImageViewW - rippleViewW) * 0.5;
    CGFloat rippleViewY = avatarImageViewY + (avatarImageViewH - rippleViewH) * 0.5;
    self.qyParm_rippleView.frame = CGRectMake(rippleViewX, rippleViewY, rippleViewW, rippleViewH);
    
    CGFloat animatedImageViewW = self.qyParm_seatImageView.width * 1.1;
    CGFloat animatedImageViewH = self.qyParm_seatImageView.height * 1.1;
    CGFloat animatedImageViewX = self.qyParm_seatImageView.left + (self.qyParm_seatImageView.width - animatedImageViewW) * 0.5;
    CGFloat animatedImageViewY = self.qyParm_seatImageView.top + (self.qyParm_seatImageView.height - animatedImageViewH) * 0.5;
    self.animatedImageView.frame = CGRectMake(animatedImageViewX, animatedImageViewY, animatedImageViewW, animatedImageViewH);
    
    self.qyParm_magicImageView.frame = CGRectMake(animatedImageViewX, animatedImageViewY, animatedImageViewW, animatedImageViewH);
    
    CGFloat boosLabelW = kScaleWidth(37);
    CGFloat boosLabelH = kScaleWidth(14);
    self.qyParm_boosLabel.frame = CGRectMake(self.qyParm_seatImageView.left+(self.qyParm_seatImageView.width - boosLabelW) * 0.5, CGRectGetMaxY(self.qyParm_seatImageView.frame)-kScaleWidth(8), boosLabelW, boosLabelH);
    
    
    CGFloat micClosedImageViewW = kScaleWidth(15);
    CGFloat micClosedImageViewH = kScaleWidth(15);
    CGFloat micClosedImageViewX = self.qyParm_seatImageView.right - micClosedImageViewW;
    CGFloat micClosedImageViewY = self.qyParm_seatImageView.whc_maxY - micClosedImageViewH;
    self.qyParm_micClosedImageView.frame = CGRectMake(micClosedImageViewX, micClosedImageViewY, micClosedImageViewW, micClosedImageViewH);
    
    CGFloat nicknameLabelX = 0;
    CGFloat nicknameLabelY = self.qyParm_seatImageView.bottom + kScaleWidth(8);
    CGFloat nicknameLabelW = self.width - nicknameLabelX * 2;
    CGFloat nicknameLabelH = kScaleWidth(14);
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
    
    
    
}


@end
