
#import "QYCLA_HNPublishTipsView.h"

@implementation QYCLA_HNPublishTipsView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self ttz_createView];
        
    }
    return self;
}

- (void)ttz_createView {
    
    CGFloat lineX = 0;
    CGFloat lineY = 0;
    CGFloat lineW = self.width;
    CGFloat lineH = 0.5;
    CGRect lineF = CGRectMake(lineX, lineY, lineW, lineH);
    
    CALayer *line = [[CALayer alloc] init];
    line.backgroundColor = kBackgroundColor.CGColor;
    line.frame = lineF;
    [self.layer addSublayer:line];
    
    YYLabel *qyParm_tipsLabel = [[YYLabel alloc] init];
    qyParm_tipsLabel.numberOfLines = 0;
    qyParm_tipsLabel.font = kGlobelRegularFont(12);
    [self addSubview:qyParm_tipsLabel];
    
    NSMutableAttributedString *strings = [[NSMutableAttributedString alloc] initWithString:@"为营造和谐友爱的社区环境，请遵守"];
    strings.yy_color = kTitleColor999;
    NSMutableAttributedString *qyParm_tip = [[NSMutableAttributedString alloc] initWithString:@"社区规则"];
    qyParm_tip.yy_color = kThemeColor;
    [qyParm_tip addAttribute:NSUnderlineStyleAttributeName value:@(NSUnderlineStyleSingle) range:qyParm_tip.yy_rangeOfAll];
    [qyParm_tip yy_setTextHighlightRange:qyParm_tip.yy_rangeOfAll color:qyParm_tip.yy_color backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect) {
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:[qyParm_MCODynamicPtotocol qyFunc_returnWebUrl]];

    }];
    
    [strings appendAttributedString:qyParm_tip];
    
    NSMutableAttributedString *lastString = [[NSMutableAttributedString alloc] initWithString:@"违者将根据情节严重程度进行处罚"];
    lastString.yy_color = kTitleColor999;
    [strings appendAttributedString:lastString];
    
    strings.yy_lineSpacing = 3;
    YYTextLayout *layout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(kWidth - kScaleWidth(24*2), MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)] text:strings];
    qyParm_tipsLabel.textLayout = layout;
    
    CGFloat tipsLabelX = 0;
    CGFloat tipsLabelY = 0;
    CGFloat tipsLabelW = layout.textBoundingSize.width;
    CGFloat tipsLabelH = layout.textBoundingSize.height;
    qyParm_tipsLabel.frame = CGRectMake(tipsLabelX, tipsLabelY, tipsLabelW, tipsLabelH);
    
}


@end
