

#import "QYCLA_FeedbackContentView.h"

@interface QYCLA_FeedbackContentView ()
@property (nonatomic, weak) UILabel *qyParm_asteriskLabel;


@end
static NSInteger const qyParm_MAX_NUMBER = 150;
@implementation QYCLA_FeedbackContentView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UILabel *qyParm_asteriskLabel = [[UILabel alloc] init];
    qyParm_asteriskLabel.textColor = kTitleColor999;
    qyParm_asteriskLabel.font = kGlobelRegularFont(14);
    [self addSubview:qyParm_asteriskLabel];
    self.qyParm_asteriskLabel = qyParm_asteriskLabel;
    
    qyParm_asteriskLabel.attributedText = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kColor(0xFF3535)} text:[NSString stringWithFormat: @"* 请描述您遇到的问题（最多输入%ld字）", qyParm_MAX_NUMBER] rangString:@"*"];
    

    QYCLA_PlaceholderTextView *qyParm_feedBackTV = [[QYCLA_PlaceholderTextView alloc] init];
    qyParm_feedBackTV.textColor = kTitleColor222;
    qyParm_feedBackTV.font = kGlobelRegularFont(14);
    qyParm_feedBackTV.maxNumberOfWords = qyParm_MAX_NUMBER;
    qyParm_feedBackTV.showTips = NO;
    [self addSubview:qyParm_feedBackTV];
    self.qyParm_feedBackTV = qyParm_feedBackTV;
    
   
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat asteriskLabelX = kMargin15;
    CGFloat asteriskLabelY = kScaleWidth(18);
    CGFloat asteriskLabelW = self.width - asteriskLabelX * 2;
    CGFloat asteriskLabelH = kScaleWidth(14);
    self.qyParm_asteriskLabel.frame = CGRectMake(asteriskLabelX, asteriskLabelY, asteriskLabelW, asteriskLabelH);
    
    
    
    CGFloat feedBackTVX = asteriskLabelX;
    CGFloat feedBackTVY = self.qyParm_asteriskLabel.bottom;
    CGFloat feedBackTVW = asteriskLabelW;
    CGFloat feedBackTVH = self.height - feedBackTVY;
    self.qyParm_feedBackTV.frame = CGRectMake(feedBackTVX, feedBackTVY, feedBackTVW, feedBackTVH);
 
}

@end
