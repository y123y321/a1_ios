
#import "QYCLA_ResponderTextView.h"

@implementation QYCLA_ResponderTextView


@dynamic delegate;
- (id<YZEResponderTextViewDelegate>)delegate
{
    id curDelegate = [super delegate];
    return curDelegate;
}

- (void)setDelegate:(id<YZEResponderTextViewDelegate>)delegate
{
    [super setDelegate:delegate];
}

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.font = kGlobelRegularFont(14);
        self.textColor = [UIColor blackColor];
        self.layer.borderColor = [UIColor colorWithWhite:0.6 alpha:1.0].CGColor;
        self.layer.cornerRadius = 5.0f;
        self.layer.borderWidth = 0.65f;
        self.contentMode = UIViewContentModeRedraw;
        self.dataDetectorTypes = UIDataDetectorTypeNone;
        self.returnKeyType = UIReturnKeySend;
        self.enablesReturnKeyAutomatically = YES;
        
        _qyParm_placeHolder = nil;
        _qyParm_placeholderTextColor = [UIColor lightGrayColor];
        
        [self _addTextViewNotificationObservers];
    }
    return self;
}

- (void)dealloc
{
    [self _removeTextViewNotificationObservers];
}

- (void)deleteBackward
{
    if (IsTextContainFace(self.text)) { 
        if ([self.delegate respondsToSelector:@selector(qyFunc_textViewDeleteBackward:)]) {
            [self.delegate qyFunc_textViewDeleteBackward:self];
        }
    }else {
        
        [super deleteBackward];
    }
}

- (NSUInteger)numberOfLinesOfText{
    return [QYCLA_ResponderTextView numberOfLinesForMessage:self.text];
}

+ (NSUInteger)maxCharactersPerLine{
    return ([UIDevice currentDevice].userInterfaceIdiom == UIUserInterfaceIdiomPhone)? 33:109;
}

+ (NSUInteger)numberOfLinesForMessage:(NSString *)text{
    return (text.length / [self maxCharactersPerLine]) + 1;
}

- (void)setQyParm_placeHolder:(NSString *)qyParm_placeHolder
{
    if ([qyParm_placeHolder isEqualToString:_qyParm_placeHolder]) {
        return;
    }
    
    _qyParm_placeHolder = [qyParm_placeHolder copy];
    [self setNeedsDisplay];
}

- (void)setQyParm_placeholderTextColor:(UIColor *)qyParm_placeholderTextColor
{
    if ([qyParm_placeholderTextColor isEqual:_qyParm_placeholderTextColor]) {
        return;
    }
    
    _qyParm_placeholderTextColor = qyParm_placeholderTextColor;
    [self setNeedsDisplay];
}

- (void)setText:(NSString *)text
{
    [super setText:text];
    [self setNeedsDisplay];
}

- (void)setAttributedText:(NSAttributedString *)attributedText
{
    [super setAttributedText:attributedText];
    [self setNeedsDisplay];
}

- (void)setFont:(UIFont *)font
{
    [super setFont:font];
    [self setNeedsDisplay];
}

- (void)setTextAlignment:(NSTextAlignment)textAlignment
{
    [super setTextAlignment:textAlignment];
    [self setNeedsDisplay];
}

- (void)drawRect:(CGRect)rect
{
    [super drawRect:rect];
    
    if ([self.text length] == 0 && self.qyParm_placeHolder) {
        [self.qyParm_placeholderTextColor set];
        [self.qyParm_placeHolder drawInRect:CGRectInset(rect, 10, 6) withAttributes:[self _placeholderTextAttributes]];
    }
}

- (void)_addTextViewNotificationObservers
{
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(_didReceiveTextViewNotification:)
                                                 name:UITextViewTextDidChangeNotification
                                               object:self];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(_didReceiveTextViewNotification:)
                                                 name:UITextViewTextDidBeginEditingNotification
                                               object:self];
    
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(_didReceiveTextViewNotification:)
                                                 name:UITextViewTextDidEndEditingNotification
                                               object:self];
}

- (void)_didReceiveTextViewNotification:(NSNotification *)notification
{
    [self setNeedsDisplay];
}

- (void)_removeTextViewNotificationObservers
{
    [[NSNotificationCenter defaultCenter] removeObserver:self
                                                    name:UITextViewTextDidChangeNotification
                                                  object:self];
    
    [[NSNotificationCenter defaultCenter] removeObserver:self
                                                    name:UITextViewTextDidBeginEditingNotification
                                                  object:self];
    
    [[NSNotificationCenter defaultCenter] removeObserver:self
                                                    name:UITextViewTextDidEndEditingNotification
                                                  object:self];
    
}

- (NSDictionary *)_placeholderTextAttributes
{
    NSMutableParagraphStyle *paragraphStyle = [[NSMutableParagraphStyle alloc] init];
    paragraphStyle.lineBreakMode = NSLineBreakByTruncatingTail;
    paragraphStyle.alignment = self.textAlignment;
    
    return @{ NSFontAttributeName : self.font,
              NSForegroundColorAttributeName : self.qyParm_placeholderTextColor,
              NSParagraphStyleAttributeName : paragraphStyle };
}



@end
