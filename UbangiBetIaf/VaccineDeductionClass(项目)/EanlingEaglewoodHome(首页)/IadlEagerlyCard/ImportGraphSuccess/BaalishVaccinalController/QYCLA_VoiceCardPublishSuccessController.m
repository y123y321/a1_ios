
#import "QYCLA_VoiceCardPublishSuccessController.h"
#import "QYCLA_VoiceCardPublishSuccessStatusView.h"
#import "QYCLA_VoiceCardPublishSuccessRoomView.h"
@interface QYCLA_VoiceCardPublishSuccessController ()
@property (nonatomic, weak) UIImageView *qyParm_wholeBackgroud;
@property (nonatomic, weak) QYCLA_VoiceCardPublishSuccessStatusView *qyParm_statusView;
@property (nonatomic, weak) QYCLA_VoiceCardPublishSuccessRoomView *qyParm_roomView;
@end

@implementation QYCLA_VoiceCardPublishSuccessController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"心情";

    
    [self qyFunc_setUpView];
}
- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_wholeBackgroud = [[UIImageView alloc] init];
    qyParm_wholeBackgroud.image = [kHMD("voice_card_publish_background") qyFunc_defaultCapInsetsResizableImage];

    [self.view addSubview:qyParm_wholeBackgroud];
    self.qyParm_wholeBackgroud = qyParm_wholeBackgroud;
    
    QYCLA_VoiceCardPublishSuccessStatusView *qyParm_statusView = [[QYCLA_VoiceCardPublishSuccessStatusView alloc] init];
    [self.view addSubview:qyParm_statusView];
    self.qyParm_statusView = qyParm_statusView;
    
    QYCLA_VoiceCardPublishSuccessRoomView *qyParm_roomView = [[QYCLA_VoiceCardPublishSuccessRoomView alloc] init];
    [self.view addSubview:qyParm_roomView];
    self.qyParm_roomView = qyParm_roomView;
    
}


- (void)didMoveToParentViewController:(UIViewController *)parent {
    if (parent == nil) {
        
        [self.qyParm_statusView qyFunc_deallocView];
        
    }
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    self.qyParm_wholeBackgroud.frame = self.view.bounds;
    
    
    CGFloat roomViewH = kScaleWidth(375);
    CGFloat roomViewX = 0;
    CGFloat roomViewY = self.view.height - roomViewH;
    CGFloat roomViewW = self.view.width - roomViewX * 2;
    self.qyParm_roomView.frame = CGRectMake(roomViewX, roomViewY, roomViewW, roomViewH);
    [self.qyParm_roomView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(9)];
    
    
    CGFloat statusViewX = 0;
    CGFloat statusViewY = 0;
    CGFloat statusViewW = self.view.width - statusViewX * 2;
    CGFloat statusViewH = roomViewY;
    self.qyParm_statusView.frame = CGRectMake(statusViewX, statusViewY, statusViewW, statusViewH);
}

- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    
}

@end
