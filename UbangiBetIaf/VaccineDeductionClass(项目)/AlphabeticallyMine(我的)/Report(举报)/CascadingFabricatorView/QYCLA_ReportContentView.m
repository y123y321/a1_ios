
#import "QYCLA_ReportContentView.h"

@interface QYCLA_ReportContentView ()<UITextViewDelegate>

@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UITextView *qyParm_contentTV;

@end

@implementation QYCLA_ReportContentView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"补充原因";
    titleLabel.textColor = kTitleColor999;
    titleLabel.font = kGlobelRegularFont(14);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UITextView *qyParm_contentTV = [[UITextView alloc] init];
    qyParm_contentTV.textContainerInset = UIEdgeInsetsMake(0, 0, 0, 0);
    qyParm_contentTV.delegate = self;
    qyParm_contentTV.font = kGlobelRegularFont(14);
    qyParm_contentTV.textColor = kTitleColor222;
    [self addSubview:qyParm_contentTV];
    self.qyParm_contentTV = qyParm_contentTV;
    
}

- (void)textViewDidChange:(UITextView *)textView {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_reportContentViewDidSentReportContent:)]) {
        [self.delegate qyFunc_reportContentViewDidSentReportContent:textView.text];
    }
    
}



- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat titleLabelX = kMargin15;
    CGFloat titleLabelY = kMargin15;
    CGFloat titleLabelW = self.width - titleLabelX * 2;
    CGFloat titleLabelH = kScaleWidth(18);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat contentTVX = kMargin15;
    CGFloat contentTVY = self.titleLabel.bottom + kMargin15;
    CGFloat contentTVW = self.width - contentTVX * 2;
    CGFloat contentTVH = self.height - contentTVY - kMargin15;
    self.qyParm_contentTV.frame = CGRectMake(contentTVX, contentTVY, contentTVW, contentTVH);
}

@end
