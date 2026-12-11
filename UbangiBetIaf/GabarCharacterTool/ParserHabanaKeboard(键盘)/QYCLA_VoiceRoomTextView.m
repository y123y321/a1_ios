#define kATFormat  @"@%@ "
#define kATRegular @"@[\\u4e00-\\u9fa5\\w\\-\\_]+ "

#define TEXT_FONT   [UIFont systemFontOfSize:16]

#import "QYCLA_VoiceRoomTextView.h"

@interface QYCLA_VoiceRoomTextView ()<YZEResponderTextViewDelegate>
@property CGFloat qyParm_previousTextViewHeight;




@property (nonatomic, copy) NSString *qyParm_currentText;
@end


@implementation QYCLA_VoiceRoomTextView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if(self){
      
        [self setupViews];
        [self defaultLayout];
        
    }
    return self;
}

- (void)setupViews
{
    self.backgroundColor = kColor(0xffffff);
    
    self.qyParm_previousTextViewHeight = TTextView_TextView_Height_Min;
    
    _qyParm_lineView = [[UIView alloc] init];
    [self addSubview:_qyParm_lineView];
    
    
    _qyParm_faceButton = [[UIButton alloc] init];
    [_qyParm_faceButton addTarget:self action:@selector(faceUpInside:) forControlEvents:UIControlEventTouchUpInside];
    [_qyParm_faceButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_keyboard_face")] forState:UIControlStateNormal];
    [_qyParm_faceButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_keyboard_face")] forState:UIControlStateHighlighted];

    [self addSubview:_qyParm_faceButton];
    
 
    
    
    _qyParm_inputTextView = [[QYCLA_ResponderTextView alloc] init];
    _qyParm_inputTextView.delegate = self;
    [_qyParm_inputTextView setFont:TEXT_FONT];
    _qyParm_inputTextView.layer.borderWidth = 0.5;
    _qyParm_inputTextView.layer.borderColor = kColor(0xE1E1E1).CGColor;
    _qyParm_inputTextView.layer.masksToBounds = YES;
    _qyParm_inputTextView.layer.cornerRadius = TTextView_TextView_Height_Min * 0.5;
    _qyParm_inputTextView.backgroundColor = kColor(0xffffff);
    [_qyParm_inputTextView setReturnKeyType:UIReturnKeySend];
    
    [self addSubview:_qyParm_inputTextView];
    
    
    _qyParm_sendButton = [[QYCLA_GradientButton alloc] init];
    [_qyParm_sendButton setTitle:@"发送" forState:UIControlStateNormal];
    [_qyParm_sendButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
//    _qyParm_sendButton.backgroundColor = kThemeColor;
    _qyParm_sendButton.titleLabel.font = kGlobelRegularFont(14);
    _qyParm_sendButton.layer.cornerRadius = 14;
    _qyParm_sendButton.layer.masksToBounds = YES;
    [_qyParm_sendButton addTarget:self action:@selector(sendText) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:_qyParm_sendButton];
    
    _qyParm_sendButton.qyParm_gradientType = YZEGradientTypeLeftToRight;
    _qyParm_sendButton.qyParm_gradientColorArrays = @[kThemeColor2,kThemeColor3];

    kWeakObj(self);
    [self addObserverBlockForKeyPath:kHMD("self.qyParm_inputTextView.contentSize") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {



        kStrongObj(self);

        [self layoutAndAnimateTextView:self.qyParm_inputTextView];
    }];
}


- (void)defaultLayout
{
    _qyParm_lineView.frame = CGRectMake(0, 0, kWidth, 0.5);
    
    
    CGFloat sendButtonW = 63;
    CGFloat sendButtonH = 30;
    CGFloat sendButtonY = (TTextView_Height - sendButtonH) * 0.5;
    CGFloat sendButtonX = kWidth - 15 - sendButtonW;
    _qyParm_sendButton.frame = CGRectMake(sendButtonX, sendButtonY, sendButtonW, sendButtonH);
    
    
    CGFloat faceButtonW = 29;
    CGFloat faceButtonH = 29;
    CGFloat faceButtonX = _qyParm_sendButton.left - 10 - faceButtonW;
    CGFloat faceButtonY = (TTextView_Height - faceButtonH) * 0.5;
    _qyParm_faceButton.frame = CGRectMake(faceButtonX, faceButtonY, faceButtonW, faceButtonH);
    
    
    CGFloat inputTextViewH = TTextView_TextView_Height_Min;
    CGFloat inputTextViewX = 15;
    CGFloat inputTextViewY = (TTextView_Height - inputTextViewH) * 0.5;
    CGFloat inputTextViewW = _qyParm_faceButton.left - 10 - inputTextViewX;
    _qyParm_inputTextView.frame = CGRectMake(inputTextViewX, inputTextViewY, inputTextViewW, inputTextViewH);
    
}

- (void)qyFunc_layoutButton:(CGFloat)height
{
    CGRect frame = self.frame;
    CGFloat offset = height - frame.size.height;
    frame.size.height = height;
    self.frame = frame;
    
    CGFloat buttonHeight = 28;
    CGFloat bottomMargin = (TTextView_Height - buttonHeight) * 0.5;
    CGFloat originY = frame.size.height - buttonHeight - bottomMargin;
    
    CGRect faceFrame = _qyParm_faceButton.frame;
    faceFrame.origin.y = originY;
    _qyParm_faceButton.frame = faceFrame;

    CGRect sendFrame = _qyParm_sendButton.frame;
    sendFrame.origin.y = originY;
    _qyParm_sendButton.frame = sendFrame;
    
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textView:didChangeInputHeight:)]){
        [_delegate qyFunc_textView:self didChangeInputHeight:offset];
    }
}

- (void)customLayout
{
}



- (void)faceUpInside:(UIButton *)sender
{
    
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textViewDidTouchFace:)]){
        [_delegate qyFunc_textViewDidTouchFace:self];
    }
}




- (void)textViewDidChange:(UITextView *)textView
{
    
    kLog(@"---%@", textView.text);
    
    NSString *sendString = textView.text;
    [self.qyParm_inputTextView.textStorage addAttribute:NSFontAttributeName value:TEXT_FONT range:NSMakeRange(0, sendString.length)];
    [self.qyParm_inputTextView.textStorage addAttribute:NSForegroundColorAttributeName value:[UIColor blackColor] range:NSMakeRange(0, sendString.length)];
    
    NSError *error = nil;
    NSRegularExpression *atPersionRE = [NSRegularExpression regularExpressionWithPattern:
                                        @"@[\u4e00-\u9fa5a-zA-Z0-9_-]+" options:NSRegularExpressionCaseInsensitive error:&error];

    [atPersionRE enumerateMatchesInString:textView.text options:NSMatchingReportProgress range:NSMakeRange(0, textView.text.length) usingBlock:^(NSTextCheckingResult * _Nullable result, NSMatchingFlags flags, BOOL * _Nonnull stop) {
        if (result.range.location != NSNotFound) {
            [self.qyParm_inputTextView.textStorage addAttribute:NSForegroundColorAttributeName value:kThemeColor range:result.range];
        }
    }];
    



    
    
}

- (NSArray<NSTextCheckingResult *> *)findAllAt
{
    NSString *string = self.qyParm_inputTextView.text;
    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:kATRegular options:NSRegularExpressionCaseInsensitive error:nil];
    NSArray *matches = [regex matchesInString:string options:NSMatchingReportProgress range:NSMakeRange(0, [string length])];
    return matches;
}

- (void)sendText{
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textView:didSendMessage:)]){
        if([_qyParm_inputTextView.text stringByReplacingOccurrencesOfString:@" " withString:@""].length > 0){
            [_delegate qyFunc_textView:self didSendMessage:_qyParm_inputTextView.text];
            [self qyFunc_clearInput];
        }
    }
}


- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text
{

    kLog(@"shouldChangeTextInRange---%@---%@", textView.text, text);
    
    

    if([text isEqualToString:@"\n"]){




        [self sendText];
        return NO;
    }
    else if (textView.text.length > 0 && [text isEqualToString:@""]) {



        if (textView.text.length > range.location && [textView.text characterAtIndex:range.location] == ']') {
            NSUInteger location = range.location;
            NSUInteger length = range.length;
            while (location != 0) {
                location --;
                length ++ ;
                char c = [textView.text characterAtIndex:location];
                if (c == '[') {
                    textView.text = [textView.text stringByReplacingCharactersInRange:NSMakeRange(location, length) withString:@""];




                    [self textViewDidChange:_qyParm_inputTextView];
                    return NO;
                }
                else if (c == ']') {
                    [self textViewDidChange:_qyParm_inputTextView];
                    return YES;
                }
            }
        }
        else{

            NSRange selectRange = self.qyParm_inputTextView.selectedRange;
            if (selectRange.length > 0)
            {
                return YES;
            }

            NSMutableString *string = [NSMutableString stringWithString:self.qyParm_inputTextView.text];
            NSArray *matches = [self findAllAt];

            BOOL qyParm_inAt = NO;
            NSInteger index = range.location;
            for (NSTextCheckingResult *match in matches)
            {
                NSRange newRange = NSMakeRange(match.range.location + 1, match.range.length - 1);
                if (NSLocationInRange(range.location, newRange))
                {
                    qyParm_inAt = YES;
                    index = match.range.location;
                    [string replaceCharactersInRange:match.range withString:@""];




                    break;
                }
            }

            if (qyParm_inAt)
            {
                self.qyParm_inputTextView.text = string;
                self.qyParm_inputTextView.selectedRange = NSMakeRange(index, 0);
                return NO;
            }

            if ([text isEqualToString:@""]) {




                return YES;
            }

            textView.text = [textView.text stringByReplacingCharactersInRange:range withString:@""];




            return NO;
        }
    }
    return YES;
}

- (void)qyFunc_clearInput
{
    _qyParm_inputTextView.text = @"";




    [self textViewDidChange:_qyParm_inputTextView];
}

- (NSString *)getInput
{
    return _qyParm_inputTextView.text;
}

- (void)qyFunc_addEmoji:(NSString *)emoji
{
    [_qyParm_inputTextView setText:[_qyParm_inputTextView.text stringByAppendingString:emoji]];
    if(_qyParm_inputTextView.contentSize.height > TTextView_TextView_Height_Max){
        float offset = _qyParm_inputTextView.contentSize.height - _qyParm_inputTextView.frame.size.height;
        [_qyParm_inputTextView scrollRectToVisible:CGRectMake(0, offset, _qyParm_inputTextView.frame.size.width, _qyParm_inputTextView.frame.size.height) animated:YES];
    }
    [self textViewDidChange:_qyParm_inputTextView];
}

- (void)qyFunc_backDelete
{
    [self textView:_qyParm_inputTextView shouldChangeTextInRange:NSMakeRange(_qyParm_inputTextView.text.length - 1, 1) replacementText:@""];




    [self textViewDidChange:_qyParm_inputTextView];
}




- (CGFloat)getTextViewContentH:(QYCLA_ResponderTextView *)textView {
    if ([[[UIDevice currentDevice] systemVersion] floatValue] >= 7.0) {
        return ceilf([textView sizeThatFits:textView.frame.size].height);
    } else {
        return textView.contentSize.height;
    }
}

- (CGFloat)fontWidth
{
    return 36.f; 
}

- (CGFloat)maxLines
{
    CGFloat h = [[UIScreen mainScreen] bounds].size.height;
    CGFloat line = 5;
    if (h == 480) {
        line = 3;
    }else if (h == 568){
        line = 3.5;
    }else if (h == 667){
        line = 4;
    }else if (h == 736){
        line = 4.5;
    }
    return 3;
}

- (void)layoutAndAnimateTextView:(QYCLA_ResponderTextView *)textView
{
    CGFloat maxHeight = [self fontWidth] * [self maxLines];
    CGFloat qyParm_contentH = [self getTextViewContentH:textView];
    
    BOOL qyParm_isShrinking = qyParm_contentH < self.qyParm_previousTextViewHeight;
    CGFloat changeInHeight = qyParm_contentH - self.qyParm_previousTextViewHeight;
    
    if (!qyParm_isShrinking && (self.qyParm_previousTextViewHeight == maxHeight || textView.text.length == 0)) {
        changeInHeight = 0;
    }
    else {
        changeInHeight = MIN(changeInHeight, maxHeight - self.qyParm_previousTextViewHeight);
    }
    
    if (changeInHeight != 0.0f) {
        [UIView animateWithDuration:0.25f
                         animations:^{
                             if (qyParm_isShrinking) {
                                 if ([[[UIDevice currentDevice] systemVersion] floatValue] < 7.0) {
                                     self.qyParm_previousTextViewHeight = MIN(qyParm_contentH, maxHeight);
                                 }
                                 [self adjustTextViewHeightBy:changeInHeight];
                             }
                             
                             [self qyFunc_layoutButton:self.qyParm_inputTextView.height + 2 * TTextView_Margin];
                             
                             if (!qyParm_isShrinking) {
                                 if ([[[UIDevice currentDevice] systemVersion] floatValue] < 7.0) {
                                     self.qyParm_previousTextViewHeight = MIN(qyParm_contentH, maxHeight);
                                 }
                                 [self adjustTextViewHeightBy:changeInHeight];
                             }
                         }
                         completion:^(BOOL finished) {
                         }];
        self.qyParm_previousTextViewHeight = MIN(qyParm_contentH, maxHeight);
    }
    
    if (self.qyParm_previousTextViewHeight == maxHeight) {
        double qyParm_delayInSeconds = 0.01;
        dispatch_time_t popTime = dispatch_time(DISPATCH_TIME_NOW, (int64_t)(qyParm_delayInSeconds * NSEC_PER_SEC));
        dispatch_after(popTime,
                       dispatch_get_main_queue(),
                       ^(void) {
                           CGPoint bottomOffset = CGPointMake(0.0f, qyParm_contentH - textView.bounds.size.height);
                           [textView setContentOffset:bottomOffset animated:YES];
                       });
    }
}

- (void)adjustTextViewHeightBy:(CGFloat)changeInHeight
{
    CGRect prevFrame = self.qyParm_inputTextView.frame;
    
    NSUInteger numLines = MAX([self.qyParm_inputTextView numberOfLinesOfText],
                              [[self.qyParm_inputTextView.text componentsSeparatedByString:@"\n"] count] + 1);




    
    
    self.qyParm_inputTextView.frame = CGRectMake(prevFrame.origin.x, prevFrame.origin.y, prevFrame.size.width, prevFrame.size.height + changeInHeight);
    
    self.qyParm_inputTextView.contentInset = UIEdgeInsetsMake((numLines >=5 ? 4.0f : 0.0f), 0.0f, (numLines >=5 ? 4.0f : 0.0f), 0.0f);
    
    if (numLines >=5) {
        CGPoint bottomOffset = CGPointMake(0.0f, self.qyParm_inputTextView.contentSize.height-self.qyParm_inputTextView.bounds.size.height);
        [self.qyParm_inputTextView setContentOffset:bottomOffset animated:YES];
        [self.qyParm_inputTextView scrollRangeToVisible:NSMakeRange(self.qyParm_inputTextView.text.length-2, 1)];
    }
    
    
}



- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    [self removeObserverBlocks];
}


@end


 








