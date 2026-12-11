
#import "QYCLA_InputMaskView.h"
#import "QYCLA_YZEUIKit.h"
@interface QYCLA_InputMaskView ()<UIGestureRecognizerDelegate>

@end

@implementation QYCLA_InputMaskView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        self.hidden = YES;
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    kWeakObj(self);
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithActionBlock:^(UIGestureRecognizer * _Nonnull sender) {
        kStrongObj(self);
        
        [self qyFunc_didTouchToResign];
    }];
    
    tap.delegate = self;
    [self addGestureRecognizer:tap];
    
    UISwipeGestureRecognizer *swipe = [[UISwipeGestureRecognizer alloc] initWithActionBlock:^(UIGestureRecognizer *  _Nonnull sender) {
        kStrongObj(self);
        
        [self qyFunc_didTouchToResign];
    }];
    swipe.delegate = self;
    swipe.direction = UISwipeGestureRecognizerDirectionLeft | UISwipeGestureRecognizerDirectionRight;
    [self addGestureRecognizer:swipe];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    
    
    if ([touch.view isDescendantOfView:self.qyParm_roomInputView]) {
        
        return NO;
    }
    
    
    return YES;
}


- (void)qyFunc_setUpView {
    
    
}
- (void)qyFunc_becomeFirstResponder {
    [[IQKeyboardManager sharedManager]setKeyboardDistanceFromTextField:10];

    [self.qyParm_roomInputView.textView.qyParm_inputTextView becomeFirstResponder];
}


- (void)inputController:(QYCLA_VoiceRoomInputView *)inputController didChangeHeight:(CGFloat)height qyParm_keyboardY:(CGFloat)qyParm_keyboardY isFace:(BOOL)isFace {
    
    if (self.hidden == YES) {
        return;
    }
    
    kWeakObj(self);
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        kStrongObj(self);
        CGRect inputFrame = self.qyParm_roomInputView.frame;
      
        if (isFace == NO && qyParm_keyboardY == kHeight) {
            self.hidden = YES;
            inputFrame.origin.y = self.height;
        } else {
            self.hidden = NO;
            inputFrame.origin.y = self.height - height;
        }
        
        
        inputFrame.size.height = height;
        
        self.qyParm_roomInputView.frame = inputFrame;
        
    } completion:^(BOOL finished) {
        
        
    }];
    
}

- (void)inputController:(QYCLA_VoiceRoomInputView *)inputController didSendMessage:(NSString *)msg {
    [self qyFunc_sendMessage:msg];
}

- (void)qyFunc_sendMessage:(NSString *)message {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_inputView:didSendMessage:)]) {
        [self.delegate qyFunc_inputView:self didSendMessage:message];
    }
}

-(void)inputController:(QYCLA_VoiceRoomInputView *)inputController type:(NSString *)type didSendMessage:(NSInteger)num{
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_inputView:type:didSendMessage:)]) {
        [self.delegate qyFunc_inputView:self type:type didSendMessage:num];
    }
}

- (void)qyFunc_didTouchToResign {
    [self.qyParm_roomInputView reset];
}


- (QYCLA_VoiceRoomInputView *)qyParm_roomInputView {
    
    if (!_qyParm_roomInputView) {
        
        
        CGFloat roomInputViewX = 0;
        CGFloat roomInputViewW = self.width - roomInputViewX * 2;
        CGFloat roomInputViewY = self.height;
        CGFloat roomInputViewH = INPUTVIEW_HEIGHT;
        CGRect roomInputViewF = CGRectMake(roomInputViewX, roomInputViewY, roomInputViewW, roomInputViewH);
        
        _qyParm_roomInputView = [[QYCLA_VoiceRoomInputView alloc] initWithFrame:roomInputViewF];
        _qyParm_roomInputView.delegate = self;
        [self addSubview:_qyParm_roomInputView];
        
    }
    return _qyParm_roomInputView;
}


@end
