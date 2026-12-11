
#import "QYCLA_PlaceholderTextView.h"

@interface QYCLA_PlaceholderTextView ()<UITextViewDelegate>

@property (nonatomic, weak) UILabel *qyParm_tipsLabel;

@end


@implementation QYCLA_PlaceholderTextView

- (instancetype)initWithFrame:(CGRect)frame
{
    if (self = [super initWithFrame:frame]) {
        [self setData];
    }
    return self;
}


- (instancetype)init {
    
    if (self = [super init]) {
        
        [self setData];
    }
    return self;
}

- (void)setData {
    self.font = kGlobelMediumFont(12);
    
    self.qyParm_placeholderColor = kTitleColor999;
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(textDidChange:) name:UITextViewTextDidChangeNotification object:self];
    
    self.delegate = self;
    
    
    UILabel *qyParm_tipsLabel = [[UILabel alloc] init];
    qyParm_tipsLabel.textAlignment = NSTextAlignmentRight;
    qyParm_tipsLabel.textColor = kColor(0xCCCBD0);
    qyParm_tipsLabel.font = kGlobelMediumFont(10);
    [self addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;
    
    self.layer.borderWidth = 1;
    self.layer.borderColor = [UIColor whiteColor].CGColor;
}

- (void)textDidChange:(NSNotification *)note
{
    [self setNeedsDisplay];
}

- (void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}




- (void)drawRect:(CGRect)rect
{
    if (self.hasText) return;
    
    NSMutableDictionary *qyParm_attrs = [NSMutableDictionary dictionary];
    qyParm_attrs[NSFontAttributeName] = self.font;
    qyParm_attrs[NSForegroundColorAttributeName] = self.qyParm_placeholderColor;
    
    rect.origin.x = self.textContainerInset.left ==0 ? DEFAULT_LEFT_INSET : self.textContainerInset.left + DEFAULT_LEFT_INSET;
    rect.origin.y = self.textContainerInset.top ==0 ? DEFAULT_TOP_INSET : self.textContainerInset.top;;
    rect.size.width -= 2 * rect.origin.x;
    [self.placeholder drawInRect:rect withAttributes:qyParm_attrs];
}


- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text{
    if (self.isLine) {
        return true;
    }
    if ([text isEqualToString:@"\n"]){

        [self endEditing:YES];
        return NO;
    }
    if([text isEqualToString:@""]){
        return true;
    }

    UITextRange *selectedRange = [textView markedTextRange];
    UITextPosition *pos = [textView positionFromPosition:selectedRange.start offset:0];
    if (selectedRange && pos) {
        NSInteger startOffset = [textView offsetFromPosition:textView.beginningOfDocument toPosition:selectedRange.start];
        NSInteger endOffset = [textView offsetFromPosition:textView.beginningOfDocument toPosition:selectedRange.end];
        NSRange offsetRange =NSMakeRange(startOffset, endOffset - startOffset);
        if (offsetRange.location <[self ml_getMaxNumber]) {
            return YES;
        }else{
            return NO;
        }
    }
    NSString *comcatstr = [textView.text stringByReplacingCharactersInRange:range withString:text];
    NSInteger caninputlen = [self ml_getMaxNumber] - comcatstr.length;
    if (caninputlen >=0){
        return YES;
    }else{
        NSInteger len = text.length + caninputlen;
        NSRange rg = {0,MAX(len,0)};
        if (rg.length >0){
            NSString *s =@"";




            BOOL qyParm_asc = [text canBeConvertedToEncoding:NSASCIIStringEncoding];
            if (qyParm_asc) {
                s = [text substringWithRange:rg];
            }else{
                __block NSInteger idx =0;
                __block NSString  *trimString =@"";



                [text enumerateSubstringsInRange:NSMakeRange(0, [text length])
                                         options:NSStringEnumerationByComposedCharacterSequences
                                      usingBlock: ^(NSString* substring,NSRange substringRange,NSRange enclosingRange,BOOL* stop) {
                                          if (idx >= rg.length) {
                                              *stop =YES;
                                              return ;
                                          }
                                          trimString = [trimString stringByAppendingString:substring];
                                          idx++;
                                      }];
                s = trimString;
            }
            
            [Toast showTipsViewWithString:@"亲,已达到最大字数限制了哟!"];
            
            [textView setText:[textView.text stringByReplacingCharactersInRange:range withString:s]];
            
        }
        return NO;
    }
}

- (void)textViewDidChange:(UITextView *)textView{
    UITextRange *selectedRange = [textView markedTextRange];
    UITextPosition *pos = [textView positionFromPosition:selectedRange.start offset:0];
    if (selectedRange && pos) {
        return;
    }
    NSString  *nsTextContent = textView.text;
    NSInteger existTextNum = nsTextContent.length;
    
    self.qyParm_tipsLabel.text = [NSString stringWithFormat:@"%ld/%ld", (long)existTextNum, (long)[self ml_getMaxNumber]];

    if (existTextNum >= [self ml_getMaxNumber]){
        
        
        NSString *s = [nsTextContent substringToIndex:[self ml_getMaxNumber]];
        [Toast showTipsViewWithString:@"亲,已达到最大字数限制了哟!"];
        [textView setText:s];
        
    }
    
}


- (void)layoutSubviews
{
    [super layoutSubviews];
    CGFloat height = self.height;
    if (height < self.contentSize.height) {
        height = self.contentSize.height;
    }
    CGFloat tipsLabelW = kScaleWidth(100);
    CGFloat tipsLabelH = kScaleWidth(11);
    CGFloat tipsLabelX = self.width - tipsLabelW - kScaleWidth(17);
    CGFloat tipsLabelY = height - tipsLabelH - kScaleWidth(6);
    CGRect tipsLabelF = CGRectMake(tipsLabelX, tipsLabelY, tipsLabelW, tipsLabelH);
    self.qyParm_tipsLabel.frame = tipsLabelF;
    
    [self setNeedsDisplay];
}


- (NSInteger)ml_getMaxNumber {
    
    if (self.maxNumberOfWords <= 0) {
        return MAXFLOAT;
    } else {
        return self.maxNumberOfWords;
    }
    
}


- (void)setMaxNumberOfWords:(NSInteger)maxNumberOfWords {
    
    if (maxNumberOfWords <= 0) {
        _maxNumberOfWords = MAXFLOAT;
        self.qyParm_tipsLabel.hidden = YES;
    } else if (maxNumberOfWords == MAXFLOAT) {
        _maxNumberOfWords = MAXFLOAT;
        self.qyParm_tipsLabel.hidden = YES;
    } else {
        _maxNumberOfWords = maxNumberOfWords;
        self.qyParm_tipsLabel.hidden = NO;
        self.qyParm_tipsLabel.text = [NSString stringWithFormat:@"0/%ld", (long)maxNumberOfWords];

    }
    
    if (self.showTips == NO) {
        self.qyParm_tipsLabel.hidden = YES;
    }
    
    [self setNeedsDisplay];
}
- (void)setShowTips:(BOOL)showTips {
    _showTips = showTips;
    
    self.qyParm_tipsLabel.hidden = !showTips;
}

- (void)setQyParm_tipsColor:(UIColor *)qyParm_tipsColor{
    _qyParm_tipsColor = qyParm_tipsColor;
    self.qyParm_tipsLabel.textColor = qyParm_tipsColor;
}
- (void)setPlaceholder:(NSString *)placeholder
{
    _placeholder = [placeholder copy];
    
    [self setNeedsDisplay];
}

- (void)setQyParm_placeholderColor:(UIColor *)qyParm_placeholderColor
{
    _qyParm_placeholderColor = qyParm_placeholderColor;
    
    [self setNeedsDisplay];
}

- (void)setFont:(UIFont *)font
{
    [super setFont:font];
    
    [self setNeedsDisplay];
}

- (void)setText:(NSString *)text
{
    [super setText:text];
    self.qyParm_tipsLabel.text = [NSString stringWithFormat:
                                  @"%lu/%ld", (unsigned long)text.length, (long)[self ml_getMaxNumber]];

//    [self endEditing:YES];
    [self setNeedsDisplay];
}

- (void)setAttributedText:(NSAttributedString *)attributedText
{
    [super setAttributedText:attributedText];
    
    [self setNeedsDisplay];
}


@end
