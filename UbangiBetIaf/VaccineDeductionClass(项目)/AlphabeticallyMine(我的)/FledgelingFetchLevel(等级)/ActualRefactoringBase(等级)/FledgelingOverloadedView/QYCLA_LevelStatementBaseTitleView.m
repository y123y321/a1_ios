
#import "QYCLA_LevelStatementBaseTitleView.h"

@implementation QYCLA_LevelStatementBaseTitleView

- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    CALayer *line = [[CALayer alloc] init];
    line.hidden = true;
    [self.layer addSublayer:line];
    self.line = line;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.font = kGlobelMediumFont(14);
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.numberOfLines = 0;
    detailLabel.font = kGlobelRegularFont(12);
    detailLabel.textColor = kTitleColor999;
    [self addSubview:detailLabel];
    self.detailLabel = detailLabel;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat titleLabelH = kScaleWidth(16);
    CGFloat titleLabelX = kMargin16;
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = self.width - titleLabelX - kScaleWidth(15);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    CGFloat lineW = kScaleWidth(3);
    CGFloat lineH = kScaleWidth(13);
    CGFloat lineX = kScaleWidth(16);
    CGFloat lineY = titleLabelY + (titleLabelH - lineH) * 0.5;
    self.line.frame = CGRectMake(lineX, lineY, lineW, lineH);
    
    
    CGFloat detailLabelX = kMargin16;
    CGFloat detailLabelY = self.titleLabel.bottom + 5;
    CGFloat detailLabelW = self.width - detailLabelX * 2;
    CGFloat detailLabelH = self.height - detailLabelY;
    self.detailLabel.frame = CGRectMake(detailLabelX, detailLabelY, detailLabelW, detailLabelH);
    
}

@end

