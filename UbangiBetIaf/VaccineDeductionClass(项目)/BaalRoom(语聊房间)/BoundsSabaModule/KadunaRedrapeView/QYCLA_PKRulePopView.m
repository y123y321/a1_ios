
#import "QYCLA_PKRulePopView.h"
#import "QYCLA_WebBaseView.h"
#import "LEEAlert.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_PKRulePopView ()<UIGestureRecognizerDelegate>


@property (strong, nonatomic) QYCLA_WebBaseView *qyParm_baseView;

@property (nonatomic, weak) UIView *containerView;

@end

@implementation QYCLA_PKRulePopView

-(instancetype)init {
   if (self == [super init]) {
       self.backgroundColor = kWhiteColor;
       
       self.frame = CGRectMake(0, 0, kScaleWidth(300), kScaleWidth(392));

       [self initUI];
              
   }
   return self;
}


- (instancetype)init2{
    if (self == [super init]) {
        UIView *containerView = [[UIView alloc] init];
        containerView.backgroundColor = [UIColor clearColor];
        [self addSubview:containerView];
        self.containerView = containerView;

        _qyParm_baseView = [[QYCLA_WebBaseView alloc] init];
        _qyParm_baseView.backgroundColor = [UIColor clearColor];
        _qyParm_baseView.webView.backgroundColor = [UIColor clearColor];
        _qyParm_baseView.webView.opaque = NO;
        [containerView addSubview:_qyParm_baseView];
        
        [_qyParm_baseView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(containerView);
        }];
        
        UIButton *qyParm_canleBtn = [[UIButton alloc] init];
        [qyParm_canleBtn setImage:kIMAGEMake(kHMD("icon_cancel-pk")) forState:(UIControlStateNormal)];

        [containerView addSubview:qyParm_canleBtn];
        
        [qyParm_canleBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
            [self qyFunc_hideView];
        }];
        
        [qyParm_canleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.right.equalTo(containerView);
            make.size.mas_equalTo(CGSizeMake(kScaleWidth(50), kScaleWidth(50)));
        }];
        containerView.whc_Size( kScaleWidth(300), kScaleWidth(392)).whc_Center(0, 0);
        
        kWeakObj(self);
        
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            kStrongObj(self);
            
            [self qyFunc_hideView];
        }];
        tap.delegate = self;
        [self addGestureRecognizer:tap];

        kCornerViewBorderRadius(containerView, 5, 1, kThemeColor);

    }
    return self;
}


- (void)qyFunc_showView {
    
    self.backgroundColor = [UIColor clearColor];
    self.containerView.alpha = 0;
    [UIView animateWithDuration:0.3 animations:^{
        self.backgroundColor = kRGBColor(0x000000, 0.3);
        self.containerView.alpha = 1;
    }];
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.backgroundColor = [UIColor clearColor];
        self.containerView.top =self.height;
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch{
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    return YES;
}





- (void)initUI {
    


    _qyParm_baseView = [[QYCLA_WebBaseView alloc] init];
    _qyParm_baseView.backgroundColor = [UIColor clearColor];
    _qyParm_baseView.webView.backgroundColor = [UIColor clearColor];
    _qyParm_baseView.webView.opaque = NO;
    [self addSubview:_qyParm_baseView];
    
    [_qyParm_baseView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    UIButton *qyParm_canleBtn = [[UIButton alloc] init];
    [qyParm_canleBtn setImage:kIMAGEMake(kHMD("icon_cancel-pk")) forState:(UIControlStateNormal)];

    [self addSubview:qyParm_canleBtn];
    
    [qyParm_canleBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:nil];
    }];
    
    [qyParm_canleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.right.equalTo(self);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(50), kScaleWidth(50)));
    }];

}

- (void)setUrl:(NSString *)url {
    _url = url;
    
    [_qyParm_baseView setUrl:url];
}


@end
