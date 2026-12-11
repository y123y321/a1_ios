
#import "QYCLA_DefaultPageController.h"
#import "QYCLA_GradientButton.h"
@interface QYCLA_DefaultPageController ()
@property (nonatomic, weak) UIImageView *qyParm_placeholderImageView;
@property (nonatomic, weak) UILabel *qyParm_placeholderLabel;
@property (nonatomic, weak) QYCLA_GradientButton *qyParm_placeholderButton;
@property (nonatomic, copy) void (^qyParm_clickHandler)(void);
@property (nonatomic, copy) void (^qyParm_hideHandler)(void);
@property (nonatomic, assign) CGFloat qyParm_startY;
@property (nonatomic, assign) YZEBaseEmptyStatusControllerType qyParm_lastType;
@end

@implementation QYCLA_DefaultPageController

- (void)viewDidLoad {
    [super viewDidLoad];
}

- (void)qyFunc_showEmptyStatusWithType:(YZEBaseEmptyStatusControllerType)type qyParm_clickHandler:(void (^)(void))qyParm_clickHandler {
    
    [self qyFunc_showEmptyStatusWithType:type qyParm_startY:0 qyParm_clickHandler:qyParm_clickHandler];
    
}

- (void)qyFunc_showEmptyStatusWithType:(YZEBaseEmptyStatusControllerType)type qyParm_startY:(CGFloat)qyParm_startY qyParm_clickHandler:(void (^)(void))qyParm_clickHandler {
    
    self.qyParm_startY = qyParm_startY;
    
    
    if (self.qyParm_lastType == type && self.qyParm_defaultView != nil) {
        return;
    }
    
    self.qyParm_clickHandler = qyParm_clickHandler;
    
    self.qyParm_lastType = type;
    
    if (self.qyParm_defaultView == nil) {
        
        [self eiliao_setUpEmptyViewWithType:type];
    }
    [self qyFunc_setDataWithType:type];
    
}


- (void)eiliao_setUpEmptyViewWithType:(YZEBaseEmptyStatusControllerType)type {
    
    
    
    kLog(@"contentInset--%@---%f---%f----%f----%@", NSStringFromCGRect(self.qyParm_associatedScollView.frame), self.qyParm_associatedScollView.contentInset.top,self.qyParm_associatedScollView.contentInset.bottom, self.qyParm_associatedScollView.contentOffset.y, self.qyParm_associatedScollView);
    
    CGFloat contentInsetTop = self.qyParm_associatedScollView.contentInset.top;

    
    UIView *qyParm_defaultView = [[UIView alloc] init];
    qyParm_defaultView.backgroundColor = [UIColor clearColor];
    qyParm_defaultView.frame = CGRectMake(0, kNavigationBarHeight, kWidth, self.view.height - kNavigationBarHeight);
    self.qyParm_defaultView = qyParm_defaultView;
    
    
    CGFloat placeholderImageViewY = 0;
    CGFloat totalDisplayHeight = self.qyParm_associatedScollView.height - contentInsetTop;
    
    if (self.qyParm_startY > 0) {
        placeholderImageViewY = self.qyParm_startY;
    } else {
        if (totalDisplayHeight < kHeight) {
            
            placeholderImageViewY = kScaleWidth(60);
            
        } else {
            placeholderImageViewY = kScaleWidth(60) + kNavigationBarHeight;
        }
    }
    UIImage *placeImage = kListNullImage;;

   
    if (type == YZEBaseEmptyStatusControllerTypeNumber) {
        placeImage = kListNullImage;

    } else if (type == YZEBaseEmptyStatusControllerTypeGrayImage) {
        placeImage = kListNullImage;

    } else if (type == YZEBaseEmptyStatusControllerTypeRequestFailure){
        placeImage = kListNullImage;

    } else {
        placeImage = kListNullImage;

    }
    
    CGFloat placeholderImageViewW = placeImage.size.width;
    CGFloat placeholderImageViewH = placeImage.size.height;
    CGFloat placeholderImageViewX = (qyParm_defaultView.width - placeholderImageViewW) * 0.5;
    CGRect placeholderImageViewF = CGRectMake(placeholderImageViewX, placeholderImageViewY, placeholderImageViewW, placeholderImageViewH);
    
    
    
    UIImageView *qyParm_placeholderImageView = [[UIImageView alloc] init];
    qyParm_placeholderImageView.frame = placeholderImageViewF;
    qyParm_placeholderImageView.contentMode = UIViewContentModeScaleAspectFit;
    qyParm_placeholderImageView.image = placeImage;
    [qyParm_defaultView addSubview:qyParm_placeholderImageView];
    self.qyParm_placeholderImageView = qyParm_placeholderImageView;
    
    
    
    CGRect placeholderF = CGRectMake(0, qyParm_placeholderImageView.bottom + kMargin20, qyParm_defaultView.width, kScaleWidth(40));
    UILabel *qyParm_placeholderLabel = [[UILabel alloc] init];
    qyParm_placeholderLabel.numberOfLines = 0;
    qyParm_placeholderLabel.frame = placeholderF;
    qyParm_placeholderLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_placeholderLabel.textColor = kTitleColor666;
    qyParm_placeholderLabel.font = kGlobelRegularFont(14);
    [qyParm_defaultView addSubview:qyParm_placeholderLabel];
    self.qyParm_placeholderLabel = qyParm_placeholderLabel;
    
    
    CGFloat placeholderButtonY = qyParm_placeholderLabel.bottom + kScaleWidth(10);
    CGFloat placeholderButtonW = kScaleWidth(150);
    CGFloat placeholderButtonH = kScaleWidth(35);
    CGFloat placeholderButtonX = (qyParm_defaultView.width - placeholderButtonW) * 0.5;
    CGRect placeholderButtonF = CGRectMake(placeholderButtonX, placeholderButtonY, placeholderButtonW, placeholderButtonH);
    QYCLA_GradientButton *qyParm_placeholderButton = [[QYCLA_GradientButton alloc] init];
    qyParm_placeholderButton.frame = placeholderButtonF;
    [qyParm_placeholderButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_placeholderButton.titleLabel.font = kGlobelRegularFont(14);
    qyParm_placeholderButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    qyParm_placeholderButton.qyParm_gradientColorArrays = @[kThemeColor2, kThemeColor3];
    [qyParm_placeholderButton addTarget:self action:@selector(retryButtonClick:) forControlEvents:UIControlEventTouchUpInside];
    qyParm_placeholderButton.layer.masksToBounds = YES;
    qyParm_placeholderButton.layer.cornerRadius = placeholderButtonH * 0.5;
    [qyParm_defaultView addSubview:qyParm_placeholderButton];
    self.qyParm_placeholderButton = qyParm_placeholderButton;
    
    
    if ([self.qyParm_associatedScollView isKindOfClass:[UITableView class]]) {
        
        UITableView *tableView = (UITableView *)self.qyParm_associatedScollView;
        
        tableView.backgroundView = self.qyParm_defaultView;
        
    } else if ([self.qyParm_associatedScollView isKindOfClass:[UICollectionView class]]) {
        UICollectionView *collectionView = (UICollectionView *)self.qyParm_associatedScollView;
        
        collectionView.backgroundView = self.qyParm_defaultView;
        
    } else if ([self.qyParm_associatedScollView isKindOfClass:[UIScrollView class]]) {
        [self.view addSubview:self.qyParm_defaultView];
    } else if (self.qyParm_associatedScollView == nil) {
        [self.view addSubview:self.qyParm_defaultView];
    }
}

- (void)qyFunc_setDataWithType:(YZEBaseEmptyStatusControllerType)type {
    
    NSString *placeholderString;
    NSString *buttonString;
    
    if (type == YZEBaseEmptyStatusControllerTypeRequestFailure) {
        placeholderString = @"努力连不上网线，请检查后重试哦～";
        buttonString = @"重新加载";
    } else if (type == YZEBaseEmptyStatusControllerTypeNull) {
        placeholderString = @"空空的没有数据哦～";
        buttonString = nil;
    }  else if (type == YZEBaseEmptyStatusControllerTypeNoPhoto) {
        placeholderString = @"暂无照片";
        buttonString = nil;
    } else if (type == YZEBaseEmptyStatusControllerTypeNumber) {
        placeholderString = [NSString stringWithFormat:@"暂无靓号出售\n有需要请联系官方人员%@", [QYCLA_UserDefaults qyFunc_getConfigModel].service_wechat];
        buttonString = nil;
    } else if (type == YZEBaseEmptyStatusControllerTypeOrderNull){
        placeholderString = @"暂时没有派单消息哦";
        buttonString = nil;
    } else if (type == YZEBaseEmptyStatusControllerTypeConfessionNull) {
        placeholderString = @"还没有人评论哦\n给TA写评论送上祝福吧";
        buttonString = nil;
    } else if (type == YZEBaseEmptyStatusControllerCommentsConfessionNull) {
        placeholderString = @"还没有评论哦，快来互动吧~";
        buttonString = nil;
    } else if(type == YZEBaseEmptyStatusControllerCommentsDynmicNull){
        placeholderString = @"Ta还没有动态哦";
        buttonString = nil;
    } else if(type == YZEBaseEmptyStatusControllerChatListMsrNull){
        placeholderString = @"哎呀，没有陌生人消息哦～";
        buttonString = nil;
    } else if(type == YZEBaseEmptyStatusControllerChatListNull){
        placeholderString = @"哎呀，还没有人给你发消息哦～";
        buttonString = nil;
    } else {
        placeholderString = @"空空的没有数据哦～";
        buttonString = nil;
    }
    self.qyParm_placeholderLabel.text = placeholderString;
    if (buttonString.length > 0) {
        self.qyParm_placeholderButton.hidden = NO;
        [self.qyParm_placeholderButton setTitle:buttonString forState:UIControlStateNormal];
    } else {
        self.qyParm_placeholderButton.hidden = YES;
    }
    
    
}

- (void)qyFunc_hideEmptyStatusWithHideHandler:(void (^)(void))qyParm_hideHandler {
    
    self.qyParm_hideHandler = qyParm_hideHandler;
    
    
    if (self.qyParm_defaultView != nil) {
        
        if ([self.qyParm_associatedScollView isKindOfClass:[UITableView class]]) {
            
            UITableView *tableView = (UITableView *)self.qyParm_associatedScollView;
            [self.qyParm_defaultView removeFromSuperview];
            self.qyParm_defaultView = nil;
            tableView.backgroundView = nil;
            
        } else if ([self.qyParm_associatedScollView isKindOfClass:[UICollectionView class]]) {
            
            UICollectionView *collectionView = (UICollectionView *)self.qyParm_associatedScollView;
            [self.qyParm_defaultView removeFromSuperview];
            self.qyParm_defaultView = nil;
            collectionView.backgroundView = nil;
            
        } else if ([self.qyParm_associatedScollView isKindOfClass:[UIScrollView class]]) {
            [self.qyParm_defaultView removeFromSuperview];
            self.qyParm_defaultView = nil;
        } else if (self.qyParm_associatedScollView == nil) {
            [self.qyParm_defaultView removeFromSuperview];
            self.qyParm_defaultView = nil;
        }
    }
    
    
}

- (void)qyFunc_showEmptyStatusWithType:(YZEBaseEmptyStatusControllerType)type display:(BOOL)display networkStatus:(BOOL)networkStatus qyParm_clickHandler:(void (^)(void))qyParm_clickHandler qyParm_hideHandler:(void (^)(void))qyParm_hideHandler {
    
    [self qyFunc_showEmptyStatusWithType:type display:display qyParm_startY:0 networkStatus:networkStatus qyParm_clickHandler:qyParm_clickHandler qyParm_hideHandler:qyParm_hideHandler];
    
}

- (void)qyFunc_showEmptyStatusWithType:(YZEBaseEmptyStatusControllerType)type display:(BOOL)display qyParm_startY:(CGFloat)qyParm_startY networkStatus:(BOOL)networkStatus qyParm_clickHandler:(void (^)(void))qyParm_clickHandler qyParm_hideHandler:(void (^)(void))qyParm_hideHandler {
    
    
    if (networkStatus == YES) {
        if (display == YES) {
            [self qyFunc_showEmptyStatusWithType:type qyParm_startY:qyParm_startY qyParm_clickHandler:qyParm_clickHandler];
        } else {
            [self qyFunc_hideEmptyStatusWithHideHandler:qyParm_hideHandler];
        }
    } else {
        
        if (display == YES) {
            [self qyFunc_showEmptyStatusWithType:YZEBaseEmptyStatusControllerTypeRequestFailure qyParm_startY:qyParm_startY qyParm_clickHandler:qyParm_clickHandler];
        } else {
            [self qyFunc_hideEmptyStatusWithHideHandler:qyParm_hideHandler];
        }
    }
    
}

- (void)retryButtonClick:(UIButton *)sender {
    
    if (self.qyParm_clickHandler) {
        self.qyParm_clickHandler();
    }
}

- (void)dealloc {
    kLog(@"---%@销毁了",self);
}

@end
