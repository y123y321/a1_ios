//
//  QYCLA_GiftVideoPlayView.m
//  QYPUCT
//
//  Created by wqw on 2022/4/24.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_GiftVideoPlayView.h"


#import "ZFPlayer.h"
#import "QYCLA_ZFAVPlayerManager.h"
#import "QYCLA_PlayerControlView.h"


#import "UIView+VAP.h"
#import "QGVAPWrapView.h"

#import "WHC_AutoLayout.h"

@interface QYCLA_GiftVideoPlayView()<HWDMP4PlayDelegate,VAPWrapViewDelegate>

//@property (nonatomic, strong) QYCLA_ZFPlayerController *player;
//@property (nonatomic, strong) UIImageView *containerView;
//@property (nonatomic, strong) QYCLA_PlayerControlView *controlView;

@property (nonatomic, strong) QGVAPWrapView *vapView;

@end

@implementation QYCLA_GiftVideoPlayView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.userInteractionEnabled = false;

        QGVAPWrapView *wrapView = [[QGVAPWrapView alloc] initWithFrame:CGRectZero];
//        self.vapView = wrapView;
//        wrapView.center = self.view.center;
        wrapView.contentMode = QGVAPWrapViewContentModeAspectFill;
        wrapView.autoDestoryAfterFinish = false;
        wrapView.userInteractionEnabled = false;
        [self addSubview:wrapView];
        

        [wrapView whc_AutoSize:0 top:0 right:0 bottom:0];

//        mp4View.hwd_enterBackgroundOP = HWDMP4EBOperationTypeStop;
        
        
//        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(onImageviewTap:)];
//        [mp4View addGestureRecognizer:tap];
        NSString *resPath = [NSString stringWithFormat:@"%@/vap.mp4", [[NSBundle mainBundle] resourcePath]];
        //单纯播放的接口
//        [wrapView playHWDMp4:resPath];
        //指定素材混合模式，重复播放次数，delegate的接口
        
        //注意若素材不含vapc box，则必须用调用如下接口设置enable才可播放
        //[mp4View enableOldVersion:YES];
//        [mp4View playHWDMP4:resPath repeatCount:-1 delegate:self];
        
        [wrapView playHWDMP4:resPath delegate:self];
        
//        [self setupView];

        
        
        
    }
    return self;
}



#pragma mark -  mp4 hwd delegate



#pragma mark -- 播放流程

- (BOOL)shouldStartPlayMP4:(VAPView *)container config:(QGVAPConfigModel *)config {
    NSLog(@"666666111");
    return YES;
}


- (void)viewDidStartPlayMP4:(VAPView *)container {
    NSLog(@"1111112");
}

// 播放中
- (void)viewDidPlayMP4AtFrame:(QGMP4AnimatedImageFrame *)frame view:(UIView *)container {
    //note:在子线程被调用
    NSLog(@"33333333");
}

/// 播放完成
- (void)viewDidFinishPlayMP4:(NSInteger)totalFrameCount view:(UIView *)container {
    //note:在子线程被调用
    NSLog(@"22222244");
}

- (void)viewDidStopPlayMP4:(NSInteger)lastFrameIndex view:(UIView *)container {
    //note:在子线程被调用
    NSLog(@"44444455");
//    dispatch_async(dispatch_get_main_queue(), ^{
//        [container removeFromSuperview];
//    });
}


- (void)viewDidFailPlayMP4:(NSError *)error {
    NSLog(@"66666632323232");
    NSLog(@"%@", error.userInfo);
}

#pragma mark -- 融合特效的接口 vapx

//provide the content for tags, maybe text or url string ...
//- (NSString *)contentForVapTag:(NSString *)tag resource:(QGVAPSourceInfo *)info {
//
//    NSDictionary *extraInfo = @{@"[sImg1]" : @"http://shp.qlogo.cn/pghead/Q3auHgzwzM6GuU0Y6q6sKHzq3MjY1aGibIzR4xrJc1VY/60",
//                                @"[textAnchor]" : @"我是主播名",
//                                @"[textUser]" : @"我是用户名😂😂",};
//    return extraInfo[tag];
//}

//provide image for url from tag content
//- (void)loadVapImageWithURL:(NSString *)urlStr context:(NSDictionary *)context completion:(VAPImageCompletionBlock)completionBlock {
    
//    //call completionBlock as you get the image, both sync or asyn are ok.
//    //usually we'd like to make a net request
//    dispatch_async(dispatch_get_main_queue(), ^{
//        UIImage *image = [UIImage imageNamed:[NSString stringWithFormat:@"%@/Resource/qq.png", [[NSBundle mainBundle] resourcePath]]];
//        //let's say we've got result here
//        completionBlock(image, nil, urlStr);
//    });
//}

#pragma mark - gesture
//
//- (void)onImageviewTap:(UIGestureRecognizer *)ges {
//
//    [ges.view removeFromSuperview];
//}
//
//- (void)doNothingonImageviewTap:(UIGestureRecognizer *)ges {
//
//}

#pragma mark - WrapViewDelegate

////provide the content for tags, maybe text or url string ...
//- (NSString *)vapWrapview_contentForVapTag:(NSString *)tag resource:(QGVAPSourceInfo *)info {
//    NSDictionary *extraInfo = @{@"[sImg1]" : @"http://shp.qlogo.cn/pghead/Q3auHgzwzM6GuU0Y6q6sKHzq3MjY1aGibIzR4xrJc1VY/60",
//                                @"[textAnchor]" : @"我是主播名",
//                                @"[textUser]" : @"我是用户名😂😂",};
//    return extraInfo[tag];
//}

//provide image for url from tag content
//- (void)vapWrapView_loadVapImageWithURL:(NSString *)urlStr context:(NSDictionary *)context completion:(VAPImageCompletionBlock)completionBlock {
//    dispatch_async(dispatch_get_main_queue(), ^{
//        UIImage *image = [UIImage imageNamed:[NSString stringWithFormat:@"%@/Resource/qq.png", [[NSBundle mainBundle] resourcePath]]];
//        completionBlock(image, nil, urlStr);
//    });
//}





//
//- (void)setupView {
//    QYCLA_ZFAVPlayerManager *playerManager = [[QYCLA_ZFAVPlayerManager alloc] init];
//    self.player = [[QYCLA_ZFPlayerController alloc] initWithPlayerManager:playerManager containerView:self.containerView];
////    self.player.newtt_shouldAutoPlay = false;
//    self.player.controlView = self.controlView;
//    self.player.qyParm_WWANAutoPlay = YES;
//    self.player.qyParm_orientationObserver.qyParm_fullScreenMode = ZFFullScreenModePortrait;
//    self.player.qyParm_orientationObserver.qyParm_supportInterfaceOrientation = ZFInterfaceOrientationMaskPortrait;
//    self.player.qyParm_pauseWhenAppResignActive = NO;
//    [self.player enterFullScreen:YES animated:NO];
//
//
//    self.player.qyParm_orientationWillChange = ^(QYCLA_ZFPlayerController * _Nonnull player, BOOL qyParm_isFullScreen) {
//    };
//    MJWeakSelf
//    self.player.qyParm_playerDidToEnd = ^(id<ZFPlayerMediaPlayback>  _Nonnull asset) {
//        [weakSelf dissView];
//        [weakSelf removeFromSuperview];
//        NSLog(@"结束播放");
////        [weakSelf.player.qyParm_currentPlayerManager replay];
//    };
//
//}
//
//
//- (void)dissView {
//    [self.player enterFullScreen:NO animated:NO];
//    [self.player stop];
//    [self.controlView removeFromSuperview];
//    self.controlView = nil;
////    [self dismissViewControllerAnimated:NO completion:nil];
//}
//
//- (void)setVideoUrl:(NSString *)videoUrl{
//    _videoUrl = videoUrl;
//
//    self.player.qyParm_currentPlayerManager.qyParm_assetURL = [NSURL URLWithString:videoUrl];
//}
//
//- (void)viewWillAppear:(BOOL)animated {
//    [super viewWillAppear:animated];
//    self.player.viewControllerDisappear = NO;
//}
//
//- (void)viewWillDisappear:(BOOL)animated {
//    [super viewWillDisappear:animated];
//    self.player.viewControllerDisappear = YES;
//}



//- (BOOL)qyParm_shouldAutorotate {
//    return false;
//}
//
//- (UIInterfaceOrientationMask)supportedInterfaceOrientations {
//    return UIInterfaceOrientationMaskPortrait;
//}
//
//- (UIInterfaceOrientation)preferredInterfaceOrientationForPresentation {
//    return UIInterfaceOrientationPortrait;
//}
//
//- (QYCLA_PlayerControlView *)controlView {
//    if (!_controlView) {
//        _controlView = [QYCLA_PlayerControlView new];
//        _controlView.qyParm_fastViewAnimated = YES;
//        _controlView.qyParm_effectViewShow = false;
//        _controlView.qyParm_prepareShowLoading = YES;
//        _controlView.bottomPgrogress.minimumTrackTintColor = [UIColor redColor];
//        _controlView.qyParm_autoHiddenTimeInterval = MAXFLOAT;
//
//        _controlView.userInteractionEnabled = false;
//
//
////        _controlView.qyParm_customDisablePanMovingDirection = true;
////        _controlView.qyParm_controlViewAppeared = false;
////        [_controlView setValue:@"1" forKey:kHMD("qyParm_controlViewAppeared")];
//    }
//    return _controlView;
//}
//
//- (UIImageView *)containerView {
//    if (!_containerView) {
//        _containerView = [UIView new];
//        [_containerView setBackgroundColor: [UIColor clearColor]];
//
//    }
//    return _containerView;
//}



- (void)dealloc {
    kLog(@"---销毁了")
}

@end
