
#import "QYCLA_HNZoneDetailTextView.h"

@interface QYCLA_HNZoneDetailTextView() <HNResponderTextViewDelegate>

@end

@implementation QYCLA_HNZoneDetailTextView

- (id)initWithFrame:(CGRect)frame
{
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
    
    _qyParm_bgView = [[UIView alloc] init];
    _qyParm_bgView.backgroundColor = kColor(0xf4f5fa);
    [_qyParm_bgView.layer setMasksToBounds:YES];
    [_qyParm_bgView.layer setCornerRadius:TTextView_TextView_Height_Min/2];
    [self addSubview:_qyParm_bgView];
    
    _qyParm_lineView = [[UIView alloc] init];
    _qyParm_lineView.backgroundColor = kColor(0xf3f3f3);
    [self addSubview:_qyParm_lineView];

    
    _qyParm_faceButton = [[UIButton alloc] init];
    [_qyParm_faceButton addTarget:self action:@selector(faceUpInside:) forControlEvents:UIControlEventTouchUpInside];
    [_qyParm_faceButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("private_chat_face")] forState:UIControlStateNormal];
    [_qyParm_faceButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("private_chat_face")] forState:UIControlStateHighlighted];
    [_qyParm_bgView addSubview:_qyParm_faceButton];
    
    
    _qyParm_inputTextView = [[QYCLA_HNResponderTextView alloc] init];
    _qyParm_inputTextView.delegate = self;
    [_qyParm_inputTextView setFont:[UIFont systemFontOfSize:16]];
    _qyParm_inputTextView.backgroundColor = [UIColor clearColor];
    [_qyParm_inputTextView.layer setBorderWidth:0];
    _qyParm_inputTextView.layer.borderColor = [UIColor clearColor].CGColor;
    [_qyParm_inputTextView setReturnKeyType:UIReturnKeySend];
    [_qyParm_bgView addSubview:_qyParm_inputTextView];
    
    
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


}


- (void)defaultLayout
{
    _qyParm_lineView.frame = CGRectMake(0, 0, kWidth, 0.5);
    
    _qyParm_sendButton.frame = CGRectMake(kWidth - 56 - 15, (TTextView_Height - 28) * 0.5, 56, 28);
    
    CGFloat beginX = 15;
    CGFloat endX = _qyParm_sendButton.frame.origin.x - 15;
    
    _qyParm_bgView.frame = CGRectMake(beginX, (TTextView_Height - TTextView_TextView_Height_Min) * 0.5, endX - beginX, TTextView_TextView_Height_Min);
    
    _qyParm_faceButton.frame = CGRectMake(_qyParm_bgView.width - 28 - beginX,(_qyParm_bgView.height - 28) * 0.5, 28, 28);

    _qyParm_inputTextView.frame = CGRectMake(0, 0, _qyParm_bgView.width - _qyParm_faceButton.width - beginX, TTextView_TextView_Height_Min);
    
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
    
    CGSize size = [_qyParm_inputTextView sizeThatFits:CGSizeMake(_qyParm_inputTextView.frame.size.width, TTextView_TextView_Height_Max)];
    CGFloat oldHeight = _qyParm_inputTextView.frame.size.height;
    CGFloat newHeight = size.height;
    
    if(newHeight > TTextView_TextView_Height_Max){
        newHeight = TTextView_TextView_Height_Max;
    }
    if(newHeight < TTextView_TextView_Height_Min){
        newHeight = TTextView_TextView_Height_Min;
    }
    if(oldHeight == newHeight){
        return;
    }
    
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.3 animations:^{
        CGRect textFrame = ws.qyParm_bgView.frame;
        textFrame.size.height += newHeight - oldHeight;
        ws.qyParm_inputTextView.height = textFrame.size.height;
        ws.qyParm_bgView.frame = textFrame;
        [ws qyFunc_layoutButton:newHeight + 2 * TTextView_Margin];
    }];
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
    
    kLog(@"shouldChangeTextInRange---%@", textView.text);
    
    if([text isEqualToString:@"\n"]){




        [self sendText];
        return NO;
    }else if (textView.text.length > 0 && ([text isEqualToString:@""] || !text.isNotBlank)) {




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
        }else{
            if (!text.isNotBlank) {
                [self textViewDidChange:_qyParm_inputTextView];
                return true;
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

- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    
}


@end

