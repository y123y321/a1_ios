
#import "QYCLA_EggInstructionView.h"
#import "QYCLA_WebBaseView.h"

@interface QYCLA_EggInstructionView ()
@property (nonatomic, weak) QYCLA_WebBaseView *qyParm_web;
@end

@implementation QYCLA_EggInstructionView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = self.height;
    CGFloat containerViewW = self.width - containerViewX * 2;
    CGFloat containerViewH = kScaleWidth(398) + kSafeAreaBottomHeight;
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    
    
    QYCLA_WebBaseView *qyParm_web = [[QYCLA_WebBaseView alloc] init];
    [self.containerView insertSubview:qyParm_web belowSubview:self.shadowView];
    self.qyParm_web = qyParm_web;
    

}

- (void)qyFunc_setInstructionUrl:(NSString *)url {
    self.qyParm_web.url = url;
    if (self.qyParm_isBox) {
        self.titleLabel.textColor = kColor(0xFEE7FF);
        self.containerView.backgroundColor = kColor(0x040629);
        self.shadowView.backgroundColor = kColor(0x040629);
        [self qyFunc_setTitle:@""];




    }else{
        [self qyFunc_setTitle:@"玩法介绍"];
        self.titleLabel.textColor = kTitleColor222;
        self.containerView.backgroundColor = kColor(0xffffff);
        self.shadowView.backgroundColor = kColor(0xffffff);
    }
    if (self.qyParm_isBlackWeb) {
        self.containerView.backgroundColor = kColor(0x020420);
        self.shadowView.backgroundColor = kColor(0x020420);
        UIImage *img = [QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")];
        img = [img imageChangeColor:kWhiteColor];
        [self.qyParm_closeButton setImage:img forState:UIControlStateNormal];
        self.titleLabel.textColor = kWhiteColor;
        [self qyFunc_setTitle:@"粉丝团说明"];
        self.qyParm_web.webView.scrollView.bounces = false;
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat webX = 0;
    CGFloat webY = TITLE_HEIGHT;
    CGFloat webH = self.containerView.height - kSafeAreaBottomHeight - TITLE_HEIGHT;

    if (self.qyParm_isBox) {
        webY = 0;
        self.shadowView.hidden = true;
        webH = self.containerView.height;
    }
    CGFloat webW = self.containerView.width - webX * 2;
    self.qyParm_web.frame = CGRectMake(webX, webY, webW, webH);
}

@end
