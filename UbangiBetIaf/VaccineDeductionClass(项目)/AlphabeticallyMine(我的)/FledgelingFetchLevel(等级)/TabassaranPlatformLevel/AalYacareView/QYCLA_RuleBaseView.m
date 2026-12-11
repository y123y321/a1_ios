
#import "QYCLA_RuleBaseView.h"
#import "LEEAlert.h"

@interface QYCLA_RuleBaseView ()





@end

@implementation QYCLA_RuleBaseView

- (instancetype)init {
    if (self == [super init]) {
        
        self.frame =CGRectMake(0, 0, kScaleWidth(300), kScaleWidth(350));
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    UIView * btView = [[UIView alloc] init];
    btView.backgroundColor = kWhiteColor;
    [self addSubview:btView];
    
    [btView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self);
        make.width.offset(kScaleWidth(279));
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [btView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(18)];
    });
    
    _qyParm_tipLab = [[UILabel alloc] init];
    _qyParm_tipLab.text = @"等级说明";
    _qyParm_tipLab.font = kGlobelMediumFont(16);
    _qyParm_tipLab.textColor = kTitleColor222;
    [btView addSubview:_qyParm_tipLab];
    
    [_qyParm_tipLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(btView);
        make.top.offset(kMargin16);
    }];
    
    
    _qyParm_titleLab = [[UILabel alloc] init];
    _qyParm_titleLab.text = @"等级说明";
    _qyParm_titleLab.numberOfLines = 0;
    _qyParm_titleLab.font = kGlobelRegularFont(14);
    _qyParm_titleLab.textColor = kTitleColor666;
    _qyParm_titleLab.textAlignment = NSTextAlignmentCenter;
    [btView addSubview:_qyParm_titleLab];
    
    [_qyParm_titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(btView);
        make.top.equalTo(_qyParm_tipLab.mas_bottom).offset(kMargin16);
        make.left.offset(kMargin16);
        make.right.bottom.offset(-kMargin16);
    }];
    

    UIButton *qyParm_backBtn = [[UIButton alloc] init];
    [qyParm_backBtn setImage:kIMAGEMake(kHMD("icon_down_grey-pop")) forState:(UIControlStateNormal)];

    [qyParm_backBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:nil];
    }];
    [btView addSubview:qyParm_backBtn];
    
    [qyParm_backBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(_qyParm_tipLab);
        make.right.offset(-kScaleWidth(20));
    }];
    
 }

@end

