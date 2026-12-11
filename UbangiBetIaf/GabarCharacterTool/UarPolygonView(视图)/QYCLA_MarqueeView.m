
#import "QYCLA_MarqueeView.h"

@implementation QYCLA_MarqueeView{
    UILabel *_qyParm_marqueeLabel;
    


    YYTimer *_qyParm_displayLink;

    NSInteger _count;
    
    UIView *_marqueeBgView;
}

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        [self setUpUI];
        
        [self config];
    }
    return self;
}

- (instancetype)init {
    if (self = [super init]) {
        [self setUpUI];
        
        [self config];
    }
    return self;
}

- (void)config {
    
    self.textColor = kColor(0xffffff);
    self.qyParm_textFont = kGlobelRegularFont(12);
}





- (void)setUpUI {
    
    self.userInteractionEnabled = NO;
    
    self.backgroundColor = [UIColor clearColor];
    self.clipsToBounds = YES;
    

    
    _marqueeBgView = [[UIView alloc] init];
    [self addSubview:_marqueeBgView];
    _marqueeBgView.clipsToBounds = YES;
    
    _qyParm_marqueeLabel = [[UILabel alloc] init];
    [_marqueeBgView addSubview:_qyParm_marqueeLabel];
    _qyParm_marqueeLabel.textColor = [UIColor colorWithHexString:kHMD("ff6666")];

    _qyParm_marqueeLabel.font = [UIFont systemFontOfSize:13];
}




- (void)closeButtonClicked:(UIButton *)sender {
    if (_qyParm_displayLink) {
        [_qyParm_displayLink invalidate];
        _qyParm_displayLink = nil;
    }
    
  
}

- (void)qyFunc_deallocView {
    
    if (_qyParm_displayLink) {
        [_qyParm_displayLink invalidate];
        _qyParm_displayLink = nil;
    }
}


- (void)setTextColor:(UIColor *)textColor {
    _textColor = textColor;
    
    _qyParm_marqueeLabel.textColor = textColor;
}

- (void)setQyParm_textFont:(UIFont *)qyParm_textFont {
    _qyParm_textFont = qyParm_textFont;
    
    _qyParm_marqueeLabel.font = qyParm_textFont;
}

- (void)setTextAlignment:(NSTextAlignment)textAlignment {
    _textAlignment = textAlignment;
    
    
    
}

- (void)secSetAttrStr:(NSAttributedString *)attr{
    _qyParm_marqueeLabel.attributedText = attr;
}

- (void)setAttrStr:(NSAttributedString *)attr{

    [self qyFunc_deallocView];

    _qyParm_marqueeLabel.attributedText = attr;
    [_qyParm_marqueeLabel sizeToFit];
    _qyParm_marqueeLabel.centerY = self.height / 2;


    
    CGSize size = [_qyParm_marqueeLabel.text qyFunc_sizeWithFont:_qyParm_marqueeLabel.font];

    kLog(@"size--%f---%f", _marqueeBgView.width, size.width);
    
    

    if (size.width  <= _marqueeBgView.width - kScaleWidth(5)) {
        
        _qyParm_marqueeLabel.textAlignment = NSTextAlignmentCenter;
        _qyParm_marqueeLabel.left = (_marqueeBgView.width -size.width)/2;

        return;
    }
    self.qyParm_isLeft = true;
    _qyParm_marqueeLabel.left = 0;
    
    
    
    if (_qyParm_displayLink) {
        [_qyParm_displayLink invalidate];
        _qyParm_displayLink = nil;
    }
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        self->_count = 0;
        self->_qyParm_displayLink = [YYTimer timerWithTimeInterval:0.02 target:self selector:@selector(refreshMarqueeLabelFrame2) repeats:true]; 

    });

}

- (void)setQyParm_marqueeTextArray:(NSArray *)qyParm_marqueeTextArray {
    _qyParm_marqueeTextArray = qyParm_marqueeTextArray;
    [self layoutSubviews];
    
    [self qyFunc_deallocView];
    [self setMarqueeText:_qyParm_marqueeTextArray.firstObject];
    
    CGSize size = [_qyParm_marqueeLabel.text qyFunc_sizeWithFont:_qyParm_marqueeLabel.font];

    kLog(@"--%f---%f", _marqueeBgView.width, size.width);
    
    
    
    if ((size.width <= _marqueeBgView.width) && qyParm_marqueeTextArray.count <= 1) {
        
        _qyParm_marqueeLabel.textAlignment = self.textAlignment;
        
        _qyParm_marqueeLabel.left = 0;
        return;
    }

    _qyParm_marqueeLabel.left = 0;
    
    
    
    if (_qyParm_displayLink) {
        [_qyParm_displayLink invalidate];
        _qyParm_displayLink = nil;
    }
    
    
    
    _count = 0;
    _qyParm_displayLink = [YYTimer timerWithTimeInterval:0.02 target:self selector:@selector(refreshMarqueeLabelFrame) repeats:true];
    
}

- (void)refreshMarqueeLabelFrame2 {
    if (self.qyParm_isLeft) {
        _qyParm_marqueeLabel.right -= 0.8;
        if (_qyParm_marqueeLabel.right <= self.width) {
            self.qyParm_isLeft = false;
        }
    }else{
        _qyParm_marqueeLabel.left += 0.8;
        if (_qyParm_marqueeLabel.left >= 0) {
            self.qyParm_isLeft = true;
        }
    }
}



- (void)refreshMarqueeLabelFrame {
    _qyParm_marqueeLabel.right -= 1;
    if (_qyParm_marqueeLabel.right <= 0) { 
        _count ++;
        _qyParm_marqueeLabel.left = self.width; 
        [self setMarqueeText:_qyParm_marqueeTextArray[_count % self.qyParm_marqueeTextArray.count]];
    }
}




- (void)setMarqueeText:(NSString *)marqueeText {
    _qyParm_marqueeLabel.text = marqueeText;
    [_qyParm_marqueeLabel sizeToFit];
    _qyParm_marqueeLabel.centerY = self.height / 2;
}

- (void)layoutSubviews {
    [super layoutSubviews];

    CGFloat marqueeBgViewX = 0;
    CGFloat marqueeBgViewY = 0;
    CGFloat marqueeBgViewW = self.width;

    CGFloat marqueeBgViewH = self.height - marqueeBgViewY * 2;
    _marqueeBgView.frame = CGRectMake(marqueeBgViewX, marqueeBgViewY, marqueeBgViewW, marqueeBgViewH);
    
    _qyParm_marqueeLabel.frame = _marqueeBgView.bounds;


}

@end
