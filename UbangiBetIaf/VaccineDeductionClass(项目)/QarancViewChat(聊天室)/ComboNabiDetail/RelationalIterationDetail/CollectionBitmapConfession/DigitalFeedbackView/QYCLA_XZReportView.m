
#import "QYCLA_XZReportView.h"
#import "LEEAlert.h"
#import "UITextView+XZTextView.h"

@interface QYCLA_XZReportView ()

@property (strong, nonatomic) UITextView *textView;

@property (strong, nonatomic) UIButton *qyParm_sumbitBtn;

@end

@implementation QYCLA_XZReportView



- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}


- (void)setupUI {
    
    [self qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(12)];
    
    self.backgroundColor = [UIColor whiteColor];
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"举报原因";
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelMediumFont(16);
    [self addSubview:titleLabel];
    
    [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.offset(kScaleWidth(17));
    }];
    
    UIButton *disBtn = [[UIButton alloc] init];
    [disBtn setImage:[UIImage imageNamed:kHMD("icon_cancel")] forState:(UIControlStateNormal)];

    [disBtn addTarget:self action:@selector(dismiss) forControlEvents:(UIControlEventTouchUpInside)];
    [self addSubview:disBtn];
    
    [disBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(titleLabel);
        make.right.offset(kScaleWidth(-18));
    }];
    
    self.textView = [[UITextView alloc] init];
    self.textView.font = kGlobelRegularFont(14);
    self.textView.backgroundColor = kBackgroundColor;
    self.textView.placeholder = @"请输入举报理由";
    self.textView.qyParm_limitLength = @500;
    self.textView.qyParm_placeholderAlignment = NSTextAlignmentLeft;
    self.textView.layer.cornerRadius = kScaleWidth(12);
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(textFieldDidChange) name:UITextViewTextDidChangeNotification object:nil];

    
    [self addSubview:self.textView];
    
    [self.textView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.right.offset(kScaleWidth(-16));
        make.height.offset(kScaleWidth(138));
        make.top.equalTo(titleLabel.mas_bottom).offset(kScaleWidth(17));
    }];
    
    UIButton *senderBtn = [[UIButton alloc] init];
    [senderBtn setBackgroundColor:kColor(0xDEDEDE)];
    [senderBtn setTitle:@"提交" forState:(UIControlStateNormal)];
    [senderBtn addTarget:self action:@selector(sumbit) forControlEvents:(UIControlEventTouchUpInside)];
    [self addSubview:senderBtn];
    [senderBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.offset(-kScaleWidth(22));
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(100), kScaleWidth(40)));
        make.centerX.equalTo(self);
    }];
    
    self.qyParm_sumbitBtn = senderBtn;
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [senderBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(40)/2];
    });
}

- (void)textFieldDidChange {
    
    if (_textView.text.length > 5) {
        [self.qyParm_sumbitBtn setBackgroundColor:kThemeColor];
    } else {
        [self.qyParm_sumbitBtn setBackgroundColor:kColor(0xDEDEDE)];
    }
    
}

- (void)dismiss {
    [LEEAlert closeWithCompletionBlock:nil];
}

- (void)sumbit {
    if (_textView.text.length < 5) {
        return;
    }
    
    if (_qyParm_sumbitAction) {
        _qyParm_sumbitAction(_textView.text);
    }
}

@end
