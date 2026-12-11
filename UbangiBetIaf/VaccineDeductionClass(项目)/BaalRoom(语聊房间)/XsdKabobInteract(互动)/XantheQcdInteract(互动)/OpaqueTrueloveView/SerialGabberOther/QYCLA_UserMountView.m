
#import "QYCLA_UserMountView.h"
#import <SVGAParser.h>
#import <SVGAPlayer.h>
#import "QYCLA_VoiceRoomBaseUserModel.h"


#import "UIView+VAP.h"
#import "QGVAPWrapView.h"
#import "QYCLA_DownloadTool.h"
#import "QYCLA_CZHFileTool.h"
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_VoiceRoomBaseController.h"

@interface QYCLA_UserMountView ()<SVGAPlayerDelegate,HWDMP4PlayDelegate,VAPWrapViewDelegate>

@property (nonatomic, strong) NSMutableArray *animatedArray;
@property (nonatomic, assign) BOOL qyParm_isAnimated;
@property (nonatomic, strong) SVGAParser *qyParm_parser;
@property (nonatomic, strong) SVGAPlayer *player;


@property (nonatomic, strong) QGVAPWrapView *vapView;

@end

@implementation QYCLA_UserMountView

- (void)dealloc {
    kLog(@"-----YZEAnimatedGiftVie2w%@销毁了", self);
    [self removeObserverBlocks];
}


- (void)qyFunc_addNewEnterWithUserInfo:(QYCLA_VoiceRoomBaseUserModel *)userInfo {
    
    [self.animatedArray addObject:userInfo];
    
    [self qyFunc_startAnimation];
}

- (void)qyFunc_startAnimation {
    kLog(@"---需要运动的个数%ld", self.animatedArray.count);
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
    
    QYCLA_VoiceRoomBaseUserModel *qyParm_detailModel = self.animatedArray.firstObject;
    
    if (qyParm_detailModel.user_mount_mp4.isNotBlank) {
        
        if (JPSEInstance.qyParm_suspensionView != nil || ![[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] isKindOfClass:[QYCLA_VoiceRoomBaseController class]]) {
            kLog(@"---暂时无法播放mp4资源")
            return;
        }
            
        [self qyFunc_playMp4AnimationWithDetailModel:qyParm_detailModel];
    }else {
        [self qyFunc_playSvgaAnimationWithDetailModel:qyParm_detailModel];
    }
}

- (void)qyFunc_playMp4AnimationWithDetailModel:(QYCLA_VoiceRoomBaseUserModel *)qyParm_detailModel {
    self.qyParm_isAnimated = YES;
    
    NSString *giftDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGift];
    NSString *giftName = [NSString stringWithFormat:@"/%@%@.%@",qyParm_detailModel.user_mount,qyParm_detailModel.user_mount_name,qyParm_detailModel.user_mount_mp4];

    NSString *filepath = kstrForMat(giftDirectory, giftName);

    BOOL qyParm_isExist = [[NSFileManager defaultManager]fileExistsAtPath:filepath];
    if (qyParm_isExist) {
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.vapView playHWDMP4:filepath repeatCount:0 delegate:self];
        });
    }else{
        MJWeakSelf
        [QYCLA_DownloadTool qyFunc_downloadWithDownloadString:kstrForMat(KLocalUserDefault.vipModel.ornament_source_prefix,qyParm_detailModel.user_mount_mp4) downloadPath:filepath compleHandler:^(NSURLResponse *response, NSURL *filePath, NSError *error) {
            if (error == nil) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    [weakSelf.vapView playHWDMP4:filepath repeatCount:0 delegate:weakSelf];
                });
            }else{
                [Toast showTipsViewWithString:@"加载失败"];
                [weakSelf.animatedArray removeObject:qyParm_detailModel];
                weakSelf.qyParm_isAnimated = NO;
                [weakSelf qyFunc_showAnimatedView];
            }
        }];
    }
}

- (void)qyFunc_playSvgaAnimationWithDetailModel:(QYCLA_VoiceRoomBaseUserModel *)qyParm_detailModel {
    
    
    self.qyParm_isAnimated = YES;
    
    kWeakObj(self);
    [self.qyParm_parser parseWithURL:[NSURL URLWithString:qyParm_detailModel.user_mount_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        kStrongObj(self);
        if (videoItem != nil) {
            self.player.videoItem = videoItem;
            [self.player startAnimation];
            [self.animatedArray removeObject:qyParm_detailModel];
            
            [self proessMount :qyParm_detailModel];
        }
    } failureBlock:^(NSError * _Nullable error) {
        self.qyParm_isAnimated = NO;
        [self.animatedArray removeObject:qyParm_detailModel];
        [self qyFunc_showAnimatedView];
        
    }];
    
    
    
}


- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player {
    
    self.qyParm_isAnimated = NO;
    [player stopAnimation];
    [self qyFunc_showAnimatedView];
    
    
}


- (void)proessMount:(QYCLA_VoiceRoomBaseUserModel *)qyParm_detailModel {
    NSString *imgKey = @"";
    NSString *index = @"0";

    if ([qyParm_detailModel.user_mount_name containsString:@"骑士"]) {
        imgKey = kHMD("psd_1248");
        index = @"1";
    } else if ([qyParm_detailModel.user_mount_name containsString:@"男爵"]) {
        imgKey = kHMD("psd_17");
        index = @"2";
    } else if ([qyParm_detailModel.user_mount_name containsString:@"子爵"]) {
        imgKey = kHMD("psd_1319");
        index = @"3";
    } else if ([qyParm_detailModel.user_mount_name containsString:@"伯爵"]) {
        imgKey = kHMD("psd_1602");
        index = @"4";
    } else if ([qyParm_detailModel.user_mount_name containsString:@"侯爵"]) {
        imgKey = kHMD("psd_1857");
        index = @"5";
    } else if ([qyParm_detailModel.user_mount_name containsString:@"公爵"]) {
        imgKey = kHMD("psd_2003");
        index = @"6";
    } else if ([qyParm_detailModel.user_mount_name containsString:@"君王"]) {
        imgKey = kHMD("psd_2277");
        index = @"7";
    }
    [self.player setImage:[UIImage new] forKey:imgKey];
}


- (SVGAParser *)qyParm_parser {
    if (!_qyParm_parser) {
        _qyParm_parser = [[SVGAParser alloc] init];
    }
    return _qyParm_parser;
}

- (SVGAPlayer *)player {
    
    if (!_player) {
        _player = [[SVGAPlayer alloc]initWithFrame:CGRectMake(0,0, kWidth, kHeight)];
        _player.contentMode = UIViewContentModeScaleAspectFit;
        _player.delegate = self;
        _player.loops = 1;
        _player.clearsAfterStop = YES;
        _player.userInteractionEnabled = false;

        [self addSubview:_player];
    }
    return _player;
}

- (NSMutableArray *)animatedArray {
    
    if (!_animatedArray) {
        _animatedArray = [NSMutableArray array];
    }
    return _animatedArray;
}


- (QGVAPWrapView *)vapView{
    if (!_vapView) {
        QGVAPWrapView *wrapView = [[QGVAPWrapView alloc]initWithFrame:CGRectMake(0,0, kWidth, kHeight)];;
        wrapView.contentMode = QGVAPWrapViewContentModeAspectFit;
        wrapView.autoDestoryAfterFinish = false;
        [wrapView enableOldVersion:YES];
        wrapView.userInteractionEnabled = false;
        [self addSubview:wrapView];
        _vapView = wrapView;
    }
    return _vapView;
}

#pragma mark -- 播放流程


- (void)vapWrap_viewDidStartPlayMP4:(VAPView *)container{
    dispatch_async(dispatch_get_main_queue(), ^{
        self.vapView.hidden = false;
    });
    [self.animatedArray removeFirstObject];
}


/// 播放完成
- (void)vapWrap_viewDidFinishPlayMP4:(NSInteger)totalFrameCount view:(VAPView *)container{
    [self stopMp4];
}


- (void)vapWrap_viewDidStopPlayMP4:(NSInteger)lastFrameIndex view:(VAPView *)container{
    dispatch_async(dispatch_get_main_queue(), ^{
        if (self.qyParm_isAnimated && self.vapView.hidden == false) {
            [self stopMp4];
        }
    });
}

- (void)stopMp4 {
    dispatch_async(dispatch_get_main_queue(), ^{
        self.vapView.hidden = true;
    });
    //note:在子线程被调用
    self.qyParm_isAnimated = NO;
    [self qyFunc_showAnimatedView];
}

- (void)vapWrap_viewDidFailPlayMP4:(NSError *)error{
    [self.animatedArray removeFirstObject];

    self.qyParm_isAnimated = NO;
    [self qyFunc_showAnimatedView];
}


@end
