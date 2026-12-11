
#import "QYCLA_HNPrivateChatVideoPlayerController.h"
#import "ZFPlayer.h"
#import "QYCLA_ZFAVPlayerManager.h"
#import "QYCLA_PlayerControlView.h"
#import "QYCLA_DownloadTool.h"
#import "QYCLA_Loading.h"
@interface QYCLA_HNPrivateChatVideoPlayerController ()

@property (nonatomic, strong) QYCLA_ZFPlayerController *player;
@property (nonatomic, strong) UIImageView *containerView;
@property (nonatomic, strong) QYCLA_PlayerControlView *controlView;

@end

@implementation QYCLA_HNPrivateChatVideoPlayerController

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    self.containerView.frame = self.view.bounds;
}

- (void)dissVC {
    [self.player enterFullScreen:NO animated:NO];
    [self.player stop];
    [self.controlView removeFromSuperview];
    self.controlView = nil;
    [self dismissViewControllerAnimated:NO completion:nil];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor clearColor];
    MJWeakSelf
    self.controlView.qyParm_backBtnClickCallback = ^{
        [weakSelf dissVC];
    };
    
    QYCLA_ZFAVPlayerManager *playerManager = [[QYCLA_ZFAVPlayerManager alloc] init];
    self.player = [[QYCLA_ZFPlayerController alloc] initWithPlayerManager:playerManager containerView:self.containerView];
    self.player.controlView = self.controlView;
    self.player.qyParm_WWANAutoPlay = YES;
    self.player.qyParm_orientationObserver.qyParm_fullScreenMode = ZFFullScreenModePortrait;
    self.player.qyParm_orientationObserver.qyParm_supportInterfaceOrientation = ZFInterfaceOrientationMaskPortrait;
    self.player.qyParm_pauseWhenAppResignActive = NO;
    [self.player enterFullScreen:YES animated:NO];
    
    
    self.player.qyParm_orientationWillChange = ^(QYCLA_ZFPlayerController * _Nonnull player, BOOL qyParm_isFullScreen) {
        [weakSelf setNeedsStatusBarAppearanceUpdate];
        [UIViewController attemptRotationToDeviceOrientation];
    };
    self.player.qyParm_playerDidToEnd = ^(id<ZFPlayerMediaPlayback>  _Nonnull asset) {
        [weakSelf.player.qyParm_currentPlayerManager replay];
    };
    
    

    [self.player.qyParm_gestureControl setQyParm_beganPan:^(QYCLA_ZFPlayerGestureControl * _Nonnull control, ZFPanDirection direction, ZFPanLocation location) {
    }];
    [self.player.qyParm_gestureControl setQyParm_changedPan:^(QYCLA_ZFPlayerGestureControl * _Nonnull control, ZFPanDirection direction, ZFPanLocation location, CGPoint velocity) {
        CGFloat y = weakSelf.player.qyParm_currentPlayerManager.view.mj_y + velocity.y/70;
        CGFloat x = weakSelf.player.qyParm_currentPlayerManager.view.mj_x + velocity.x/70;
        weakSelf.player.qyParm_currentPlayerManager.view.origin = CGPointMake(x, y);

    }];
    
    
    [self.player.qyParm_gestureControl setQyParm_endedPan:^(QYCLA_ZFPlayerGestureControl * _Nonnull control, ZFPanDirection direction, ZFPanLocation location) {
        CGFloat offx = kScaleWidth(100);
        CGFloat mjx = weakSelf.player.qyParm_currentPlayerManager.view.mj_x;
        
        BOOL need0 = true;
        if (mjx < -offx ||mjx > offx) {
            need0 = false;
            [UIView animateWithDuration:0.2 animations:^{
                if (mjx < -offx) {
                    weakSelf.player.qyParm_currentPlayerManager.view.mj_x = -kWidth;
                }else{
                    weakSelf.player.qyParm_currentPlayerManager.view.mj_x = kWidth;
                }
            }];
        }
        
        CGFloat offy = kScaleWidth(170);
        CGFloat mjy = weakSelf.player.qyParm_currentPlayerManager.view.mj_y;
        if (mjy < -offy ||mjy > offy) {
            need0 = false;
            [UIView animateWithDuration:0.2 animations:^{
                if (mjy < -offy) {
                    weakSelf.player.qyParm_currentPlayerManager.view.mj_y = -kHeight;
                }else{
                    weakSelf.player.qyParm_currentPlayerManager.view.mj_y = kHeight;
                }
            }];
        }
        
        if (need0) {
            [UIView animateWithDuration:0.2 animations:^{
                weakSelf.player.qyParm_currentPlayerManager.view.mj_x = 0;
                weakSelf.player.qyParm_currentPlayerManager.view.mj_y = 0;
            }];
        }else{
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [weakSelf dissVC];
            });
        }
    }];


    
    playerManager.qyParm_assetURL = self.qyParm_videoUrl;
    
   
}

//保存视频到相册
- (void)saveVideo {
    
    [QYCLA_DownloadTool qyFunc_downloadWithDownloadString:self.qyParm_videoUrl.absoluteString progress:^(NSProgress * _Nonnull qyParm_downloadProgress) {
        
        CGFloat progress = 100.0 * qyParm_downloadProgress.completedUnitCount / qyParm_downloadProgress.totalUnitCount;
     
        
    } compleHandler:^(NSURLResponse * _Nonnull response, NSURL * _Nonnull filePath, NSError * _Nonnull error) {
        
        if (UIVideoAtPathIsCompatibleWithSavedPhotosAlbum(filePath.path)) {
            UISaveVideoAtPathToSavedPhotosAlbum(filePath.path, self, @selector(savedPhotoImage:didFinishSavingWithError:contextInfo:), nil);
        }
        
    }];
    
}

- (void) savedPhotoImage:(UIImage*)image didFinishSavingWithError: (NSError *)error contextInfo: (void *)contextInfo {
    
    NSString *content = @"保存视频成功";
    if (error) {
        kLog(@"保存视频失败%@", error.localizedDescription);
        content = @"保存视频失败";
    }
    [Toast showTipsViewWithString:content];
}


- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    self.player.viewControllerDisappear = NO;
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    self.player.viewControllerDisappear = YES;
}

- (UIStatusBarStyle)preferredStatusBarStyle {
    if (self.player.qyParm_isFullScreen) {
        return UIStatusBarStyleLightContent;
    }
    return UIStatusBarStyleDefault;
}

- (BOOL)prefersStatusBarHidden {
    return self.player.isStatusBarHidden;
}

- (UIStatusBarAnimation)preferredStatusBarUpdateAnimation {
    return UIStatusBarAnimationSlide;
}

- (BOOL)qyParm_shouldAutorotate {
    return self.player.qyParm_shouldAutorotate;
}

- (UIInterfaceOrientationMask)supportedInterfaceOrientations {
    return UIInterfaceOrientationMaskPortrait;
}

- (UIInterfaceOrientation)preferredInterfaceOrientationForPresentation {
    return UIInterfaceOrientationPortrait;
}

- (QYCLA_PlayerControlView *)controlView {
    if (!_controlView) {
        _controlView = [QYCLA_PlayerControlView new];
        _controlView.qyParm_fastViewAnimated = YES;
        _controlView.qyParm_effectViewShow = false;
        _controlView.qyParm_prepareShowLoading = YES;
        _controlView.bottomPgrogress.minimumTrackTintColor = [UIColor redColor];
        _controlView.qyParm_autoHiddenTimeInterval = MAXFLOAT;
        [_controlView setValue:@"1" forKey:kHMD("qyParm_controlViewAppeared")];
    }
    return _controlView;
}

- (UIImageView *)containerView {
    if (!_containerView) {
        _containerView = [UIView new];
        [_containerView setBackgroundColor: [UIColor clearColor]];
        
    }
    return _containerView;
}



- (void)dealloc {
    kLog(@"---销毁了")
}
@end
