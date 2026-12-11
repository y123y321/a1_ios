
#import "QYCLA_AnnouncementAlertView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_AnnouncementAlertView ()<UIScrollViewDelegate>
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, weak) YYLabel *qyParm_contentlabel;

@property (nonatomic, strong) UIImageView *qyParm_rightImgView;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *content;
@property (nonatomic, assign) CGPoint origin;

@property (nonatomic, assign) BOOL qyParm_isScroller;

@property (nonatomic, assign) BOOL qyParm_isLive;

@end

@implementation QYCLA_AnnouncementAlertView




- (instancetype)initWithFrame:(CGRect)frame title:(NSString *)title content:(NSString *)content origin:(CGPoint)origin {
    if (self = [super initWithFrame:frame]) {
        self.title = title.isNotBlank ? title : @"";

        self.content = content.isNotBlank ? content : @"欢迎光临";
        self.origin = origin;
        [self qyFunc_setUpView];
        [self qyFunc_addRouter];
        [self qyFunc_setData];
        [self addGesture];
        [self qyFunc_showView];
        MJWeakSelf;
        [QYCLA_MGJRouter registerURLPattern:kHMD("Cannle") toHandler:^(NSDictionary *routerParameters) {

            if (!weakSelf.qyParm_isScroller) {
                [weakSelf qyFunc_hideView];
            }
        }];
    }
    return self;
}
- (instancetype)initWithFrame:(CGRect)frame title:(NSString *)title origin:(CGPoint)origin{
    if (self = [super initWithFrame:frame]) {
        self.title = title.isNotBlank ? title : @"欢迎光临";
        self.origin = origin;
        self.qyParm_isLive = true;
        
        CGFloat containerViewW = kScaleWidth(243);
        CGFloat containerViewX = (self.width - containerViewW) * 0.2;
        CGFloat containerViewH = kScaleWidth(40);
        CGFloat containerViewY = self.origin.y + 8;
        CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
        UIView *containerView = [[UIView alloc] init];
        containerView.layer.cornerRadius = kScaleWidth(5);
        containerView.frame = containerViewF;
        containerView.backgroundColor = kColor(0xffffff);
        [self addSubview:containerView];
        self.containerView = containerView;
        UILabel *titleLabel = [[UILabel alloc] init];;
        titleLabel.textColor = kTitleColor222;
        titleLabel.font = kGlobelRegularFont(14);
        [containerView addSubview:titleLabel];
        titleLabel.whc_Center(0, 0);
        titleLabel.text = title;
        
        [self addGesture];
        [self qyFunc_showView];
        MJWeakSelf;
        [QYCLA_MGJRouter registerURLPattern:kHMD("LiveBackCannle") toHandler:^(NSDictionary *routerParameters) {

                [weakSelf qyFunc_hideView];
        }];
        
    }
    return self;
}

- (void)addGesture {
    
    kWeakObj(self);
    [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        kStrongObj(self);
        [self qyFunc_hideView];
    }]];
    
}

- (void)drawRect:(CGRect)rect {
    
    CGContextRef context=UIGraphicsGetCurrentContext();
    
    CGFloat startX = self.origin.x;
    CGFloat qyParm_startY = self.origin.y;
    CGContextMoveToPoint(context, startX, qyParm_startY);
    CGContextAddLineToPoint(context, startX + 10, qyParm_startY + 8);
    CGContextAddLineToPoint(context, startX -10, qyParm_startY+ 8);
    
    CGContextClosePath(context);
    [kColor(0xffffff) setFill];
    [kColor(0xffffff) setStroke];
    CGContextDrawPath(context, kCGPathFillStroke);
}

- (void)qyFunc_addRouter {
    

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_updateNotice:) name:qyParm_MCOUpdateNoticeSuccessNotification object:nil];
}

- (void)qyFunc_updateNotice:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    self.content = [data valueForKey:kHMD("room_notice_word")];

    self.title = [data valueForKey:kHMD("room_notice_title")];

    
    [self qyFunc_setData];
    
}





- (void)qyFunc_setUpView {
    
    CGFloat containerViewW = kScaleWidth(243);
    CGFloat containerViewX = (self.width - containerViewW) * 0.2;
    CGFloat containerViewH = 0;
    CGFloat containerViewY = self.origin.y+ 8;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    UIView *containerView = [[UIView alloc] init];
    containerView.layer.cornerRadius = kScaleWidth(5);
    containerView.frame = containerViewF;
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
    
    
    CGFloat titleLabelX = kScaleWidth(18);
    CGFloat titleLabelW = containerViewW - titleLabelX * 2;
    CGFloat titleLabelY = kScaleWidth(20);
    CGFloat titleLabelH = kScaleWidth(16);
    CGRect qyParm_titleF = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.frame = qyParm_titleF;
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelRegularFont(14);
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UIScrollView *scrollView = [[UIScrollView alloc] init];
    [scrollView qyFunc_contentInsetAdjustmentBehavior];
    scrollView.showsVerticalScrollIndicator = NO;
    scrollView.delegate = self;
    [containerView addSubview:scrollView];
    self.scrollView = scrollView;
    
    
    YYLabel *qyParm_contentlabel = [[YYLabel alloc] init];
    [scrollView addSubview:qyParm_contentlabel];
    self.qyParm_contentlabel = qyParm_contentlabel;
    
    
    
    self.qyParm_rightImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("bgRand")]];

    [containerView addSubview:self.qyParm_rightImgView];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        CABasicAnimation *basic = [CABasicAnimation animationWithKeyPath:kHMD("position")];



        basic.fromValue = [NSValue valueWithCGPoint:self.qyParm_rightImgView.center];
        basic.toValue = [NSValue valueWithCGPoint:CGPointMake(self.containerView.width - kScaleWidth(28) - kScaleWidth(20), self.containerView.height - kScaleWidth(30) - kScaleWidth(28))];
        basic.autoreverses = true;
        basic.duration = 1.5;
        basic.repeatCount = MAXFLOAT;
        [self.qyParm_rightImgView.layer addAnimation:basic forKey:@""];




    });
}

- (void)qyFunc_setData {
    
    self.titleLabel.text = self.title;
    if (!self.title.isNotBlank) {
        self.titleLabel.height = 0;
    }else{
        self.titleLabel.height = kScaleWidth(16);
    }
    NSMutableAttributedString *contentAttributed = [[NSMutableAttributedString alloc] initWithString:self.content];
    contentAttributed.yy_font = kGlobelRegularFont(14);
    contentAttributed.yy_color = kTitleColor666;
    
    YYTextLayout *qyParm_contentLayout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(210), MAXFLOAT)] text:contentAttributed];
    
    self.qyParm_contentlabel.textLayout = qyParm_contentLayout;
    
    
    CGFloat scrollViewX = 0;
    CGFloat scrollViewW = self.containerView.width;
    CGFloat scrollViewY = self.titleLabel.bottom + kScaleWidth(10);
    
    CGFloat contentlabelH = self.qyParm_contentlabel.textLayout.textBoundingSize.height;
    CGFloat contentlabelW = scrollViewW - kScaleWidth(36);
    CGFloat contentlabelX = kScaleWidth(18);
    CGFloat contentlabelY = 0;
    self.qyParm_contentlabel.frame = CGRectMake(contentlabelX, contentlabelY, contentlabelW, contentlabelH);
    

    CGFloat scrollViewH = MIN(kScaleWidth(300), contentlabelH);
    self.scrollView.frame = CGRectMake(scrollViewX, scrollViewY, scrollViewW, scrollViewH);
    self.scrollView.contentSize = CGSizeMake(0, contentlabelH);
    
    self.containerView.height = self.scrollView.bottom + kScaleWidth(20);
      
    CGFloat rightImgViewH = kScaleWidth(30);
    CGFloat rightImgViewW = kScaleWidth(28);
    CGFloat rightImgViewX = self.containerView.width - rightImgViewW - kScaleWidth(10);
    CGFloat rightImgViewY = self.containerView.height - rightImgViewH - kScaleWidth(8);
    self.qyParm_rightImgView.frame = CGRectMake(rightImgViewX, rightImgViewY, rightImgViewW, rightImgViewH);
}


- (void)qyFunc_showView {
    
    self.alpha = 0;
    self.backgroundColor = [UIColor clearColor];
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.alpha = 1;
        
    }];
    
    
}



- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.alpha = 0;
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView {

    self.qyParm_isScroller = true;
}

@end
