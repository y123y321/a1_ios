
#import "QYCLA_XZSvgaEenterRoomView.h"
#import <SVGA.h>
#import "QYCLA_VoiceRoomBaseUserModel.h"
#import "QYCLA_TitleOfNobilityBaseModel.h"

@interface QYCLA_XZSvgaEenterRoomView ()<SVGAPlayerDelegate>

@property (nonatomic, strong) SVGAPlayer *player;

@property (nonatomic, assign) BOOL qyParm_isAnimated;

@property (nonatomic, strong) NSMutableArray *animatedArray;

@end

@implementation QYCLA_XZSvgaEenterRoomView

- (void)qyFunc_addNewEnterWithUserInfo:(QYCLA_VoiceRoomBaseUserModel *)userInfo {
    [self.animatedArray addObject:userInfo];
    if (self.qyParm_isAnimated == YES) {
        kLog(@"---进入播放队列")
        return;
    }
    [self qyFunc_showAnimatedView];
}

- (void)qyFunc_addjwWithModel:(XZPushNobiltyModel *)model {
    
    
    [self.animatedArray addObject:model];
    if (self.qyParm_isAnimated == YES) {
        kLog(@"---进入播放队列")
        return;
    }
    [self qyFunc_showAnimatedView];
    
}

- (void)qyFunc_showAnimatedView {
    
    if (self.animatedArray.count <= 0) {
        kLog(@"---没有播放礼物")
        return;
    }
    id model = self.animatedArray.firstObject;
    
    if ([model isKindOfClass:[QYCLA_VoiceRoomBaseUserModel class]]) {
        [self xzShowUserModel:model];
    } else {
        [self xzShowjwModel:model];
    }
}

- (void)xzShowjwModel:(XZPushNobiltyModel *)model {
    self.player.mj_y = 80;
    self.qyParm_isAnimated = YES;
    self.hidden = NO;
    self.player.hidden = NO;
    SVGAParser *qyParm_parser = [[SVGAParser alloc] init];
    [qyParm_parser parseWithURL:[NSURL URLWithString:model.nobility_level_up_notify_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        self.player.videoItem = videoItem;
        [self.player startAnimation];
        [self.animatedArray removeObject:model];
    } failureBlock:^(NSError * _Nullable error) {
        self.qyParm_isAnimated = NO;
        [self.animatedArray removeObject:model];
    }];
    
    NSString *qyParm_nikeName = model.user_nickname;
    if (qyParm_nikeName.length > 6) {
        qyParm_nikeName = [NSString stringWithFormat:@"%@...",[qyParm_nikeName substringWithRange:NSMakeRange(0, 6)]];
    }
    
    NSString *tipString = [NSString stringWithFormat:@"恭喜%@升级为【%@爵位】",qyParm_nikeName,model.nobility_name];
    
    NSMutableAttributedString *nikeNameAttbuted = [[NSMutableAttributedString alloc] init];
    [nikeNameAttbuted yy_appendString:tipString];
    nikeNameAttbuted.yy_font = kGlobelMediumFont(24);
    nikeNameAttbuted.yy_color = kColor(0xffffff);
    [nikeNameAttbuted yy_setColor:kColor(0xf6ff00) range:NSMakeRange(2, qyParm_nikeName.length)];
    
    [self.player setAttributedText:nikeNameAttbuted forKey:kHMD("psd_27")];

    [self.player setImageWithURL:[NSURL URLWithString:model.user_avatar] forKey:kHMD("psd_31")];

}

- (void)xzShowUserModel:(QYCLA_VoiceRoomBaseUserModel *)userInfo {
    self.player.mj_y = 0;

    self.qyParm_isAnimated = YES;
    self.hidden = NO;
    self.player.hidden = NO;
    SVGAParser *qyParm_parser = [[SVGAParser alloc] init];
    NSString *defaultDh = kHMD("go_room_default");

    if (userInfo.user_radio_guard_top_flg.isNotBlank) {
        if ([userInfo.user_radio_guard_top_flg isEqualToString:kHMD("gold")]) {

            defaultDh = kHMD("enter_room_gold");

        } else if ([userInfo.user_radio_guard_top_flg isEqualToString:kHMD("silver")]) {

            defaultDh = kHMD("enter_room_silver");

        } else if ([userInfo.user_radio_guard_top_flg isEqualToString:kHMD("bronze")]) {

            defaultDh = kHMD("enter_room_bronze");

        }
        [self playerString:defaultDh parer:qyParm_parser qyParm_userModel:userInfo];
    } else if (userInfo.user_entrance_effects_source.isNotBlank) {
        [qyParm_parser parseWithURL:[NSURL URLWithString:userInfo.user_entrance_effects_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            self.player.videoItem = videoItem;
            [self.player startAnimation];
            [self.animatedArray removeObject:userInfo];
        } failureBlock:^(NSError * _Nullable error) {
            self.qyParm_isAnimated = NO;
            [self.animatedArray removeObject:userInfo];
        }];
    } else {
        [self playerString:defaultDh parer:qyParm_parser qyParm_userModel:userInfo];
    }
    
    NSString *nickname;
    if (userInfo.user_nickname.length <= 5) {
        nickname = userInfo.user_nickname;
    } else {
        nickname = kstrForMat([userInfo.user_nickname substringWithRange:NSMakeRange(0, 5)], kHMD("...")); 

    }
    
    NSMutableAttributedString *qyParm_nikeName = [[NSMutableAttributedString alloc] init];

    if (userInfo.enter_room_notify.isNotBlank) {
        [qyParm_nikeName appendAttributedString:[[NSMutableAttributedString alloc]initWithString:kstrForMat(@"", userInfo.enter_room_notify)]];
        qyParm_nikeName.yy_font = kGlobelMediumFont(20);
    }else{

        [qyParm_nikeName appendAttributedString:[[NSMutableAttributedString alloc]initWithString:[NSString stringWithFormat:@"%@ 来了", nickname]]];

        qyParm_nikeName.yy_font = kGlobelMediumFont(24);
    }
    
    qyParm_nikeName.yy_color = kColor(0xffffff);
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.player setAttributedText:qyParm_nikeName forKey:kHMD("psd_45")];

        [self.player setImageWithURL:[NSURL URLWithString:userInfo.user_avatar] forKey:kHMD("psd_37")];

        [self.player setImage:[QYCLA_Image qyFunc_imageNamed:[userInfo.user_rich_level  qyFunc_returnRichLevelImageName]] forKey:kHMD("psd_43")];

    });
}

- (void)playerString:(NSString *)string parer:(SVGAParser *)parer qyParm_userModel:(QYCLA_VoiceRoomBaseUserModel *)qyParm_userModel {
    
    [parer parseWithURL:[NSURL URLWithString:[NSString stringWithFormat:@"%@%@.svga",qyParm_MCOSVGABS,string]] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        self.player.videoItem = videoItem;
        [self.player startAnimation];
        [self.animatedArray removeObject:qyParm_userModel];
    } failureBlock:^(NSError * _Nonnull error) {
        self.qyParm_isAnimated = NO;
        [self.animatedArray removeObject:qyParm_userModel];
    }];
    
}

- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player {
    self.qyParm_isAnimated = NO;
    self.hidden = YES;
    self.player.hidden = YES;
    [self.player stopAnimation];
    [self qyFunc_showAnimatedView];
}


- (SVGAPlayer *)player {
    if (!_player) {
        _player = [[SVGAPlayer alloc]initWithFrame:self.bounds];
        _player.delegate = self;
        _player.loops = 1;
        _player.clearsAfterStop = YES;
        [self addSubview:_player];
    }
    return _player;
}

- (NSMutableArray *)animatedArray {
    if (!_animatedArray) {
        _animatedArray = [@[] mutableCopy];
    }
    return _animatedArray;
}


@end
