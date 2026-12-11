
#import "QYCLA_HNPlaceholderTextView.h"

@interface QYCLA_HNPlaceholderTextView ()<UITextViewDelegate>

@property (nonatomic, weak) UILabel *qyParm_tipsLabel;

@end

@implementation QYCLA_HNPlaceholderTextView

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
    self.font = kGlobelRegularFont(14);
    
    self.qyParm_placeholderColor = kColor(0xB8B8B8);
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(textDidChange:) name:UITextViewTextDidChangeNotification object:self];
    
    self.delegate = self;
    
    
    UILabel *qyParm_tipsLabel = [[UILabel alloc] init];
    qyParm_tipsLabel.hidden = YES;
    qyParm_tipsLabel.textAlignment = NSTextAlignmentRight;
    qyParm_tipsLabel.textColor = self.qyParm_placeholderColor;
    qyParm_tipsLabel.font = kGlobelRegularFont(15);
    [self addSubview:qyParm_tipsLabel];
    self.qyParm_tipsLabel = qyParm_tipsLabel;
    
}

- (void)setQyParm_hideTips:(BOOL)qyParm_hideTips {
    _qyParm_hideTips = qyParm_hideTips;
    
    self.qyParm_tipsLabel.hidden = qyParm_hideTips;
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
    
    rect.origin.x = self.textContainerInset.left ==0 ? 5 : self.textContainerInset.left+5;
    rect.origin.y = self.textContainerInset.top ==0 ? 8 : self.textContainerInset.top;;
    rect.size.width -= 2 * rect.origin.x;
    [self.placeholder drawInRect:rect withAttributes:qyParm_attrs];
}


- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text{
    if ([text isEqualToString:@"\n"]){

        [self endEditing:YES];
        return NO;
    }
    if ([[textView textInputMode] primaryLanguage]==nil||[[[textView textInputMode] primaryLanguage]isEqualToString:kHMD("emoji")]) {

        return NO;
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
    
    if (self.placeholderDelegate && [self.placeholderDelegate respondsToSelector:@selector(qyFunc_textViewDidChange:)]) {
        [self.placeholderDelegate qyFunc_textViewDidChange:self];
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
    CGFloat tipsLabelH = kScaleWidth(17);
    CGFloat tipsLabelX = self.width - tipsLabelW - kScaleWidth(10);
    CGFloat tipsLabelY = height - tipsLabelH ;
    CGRect tipsLabelF = CGRectMake(tipsLabelX, tipsLabelY, tipsLabelW, tipsLabelH);
    self.qyParm_tipsLabel.frame = tipsLabelF;
    
    [self setNeedsDisplay];
}


- (NSInteger)ml_getMaxNumber {
    
    if (self.maxNumberOfWords <= 0) {
        self.qyParm_tipsLabel.hidden = YES;
        return MAXFLOAT;
    } else {
        self.qyParm_tipsLabel.hidden = NO;
        return self.maxNumberOfWords;
    }
    
}


- (void)setMaxNumberOfWords:(NSInteger)maxNumberOfWords {
    
    if (maxNumberOfWords <= 0) {
        _maxNumberOfWords = MAXFLOAT;
        self.qyParm_tipsLabel.hidden = YES;
    } else {
        _maxNumberOfWords = maxNumberOfWords;
        self.qyParm_tipsLabel.hidden = NO;
        self.qyParm_tipsLabel.text = [NSString stringWithFormat:@"0/%ld", (long)maxNumberOfWords];
    }
    
    [self setNeedsDisplay];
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

    [self endEditing:YES];
    [self setNeedsDisplay];
}

- (void)setAttributedText:(NSAttributedString *)attributedText
{
    [super setAttributedText:attributedText];
    
    [self setNeedsDisplay];
}


@end
