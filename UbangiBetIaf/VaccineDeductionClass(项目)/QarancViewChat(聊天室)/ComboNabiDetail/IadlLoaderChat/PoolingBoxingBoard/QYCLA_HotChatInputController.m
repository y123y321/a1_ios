


#import "QYCLA_HotChatInputController.h"
#import "QYCLA_YZEUIKit.h"

@interface QYCLA_HotChatInputController ()<YZEHotChatDetailTextViewDelegate, YZEMenuViewDelegate, YZEFaceViewDelegate>


@end

@implementation QYCLA_HotChatInputController


- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupViews];
        
        [self hn_addObserve];
    }
    return self;
}

- (void)hn_addObserve {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillHide:) name:UIKeyboardWillHideNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillShow:) name:UIKeyboardWillShowNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillChangeFrameNotification object:nil];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


- (void)setupViews
{
    self.backgroundColor = kColor(0xffffff);
    _status = Input_Status_Input;
    
    _textView = [[QYCLA_HotChatDetailTextView alloc] initWithFrame:CGRectMake(0, 0, self.frame.size.width, TTextView_Height)];
    _textView.delegate = self;
    [self addSubview:_textView];
}

- (void)qyFunc_updateHeadLineTips:(NSString *)headLineTips {
    [self.textView qyFunc_updateHeadLineTips:headLineTips];
}


- (void)keyboardWillHide:(NSNotification *)notification
{
    [self reset];
}

- (void)keyboardWillShow:(NSNotification *)notification
{
    if(_status == Input_Status_Input_Face){
        [self hideFaceAnimation];
    }
    
    else{
    }
    _status = Input_Status_Input_Keyboard;
}

- (void)keyboardWillChangeFrame:(NSNotification *)notification
{
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:)]){
        [_delegate inputController:self didChangeHeight:keyboardFrame.size.height + _textView.frame.size.height];
    }
}

- (void)hideFaceAnimation
{
    self.qyParm_faceView.hidden = NO;
    self.qyParm_faceView.alpha = 1.0;
    self.qyParm_menuView.hidden = NO;
    self.qyParm_menuView.alpha = 1.0;
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        ws.qyParm_faceView.alpha = 0.0;
        ws.qyParm_menuView.alpha = 0.0;
    } completion:^(BOOL finished) {
        ws.qyParm_faceView.hidden = YES;
        ws.qyParm_faceView.alpha = 1.0;
        ws.qyParm_menuView.hidden = YES;
        ws.qyParm_menuView.alpha = 1.0;
        [ws.qyParm_menuView removeFromSuperview];
        [ws.qyParm_faceView removeFromSuperview];
    }];
}

- (void)showFaceAnimation
{
    [self addSubview:self.qyParm_faceView];
    [self addSubview:self.qyParm_menuView];
    
    self.qyParm_faceView.hidden = NO;
    CGRect frame = self.qyParm_faceView.frame;
    frame.origin.y = kHeight;
    self.qyParm_faceView.frame = frame;
    
    self.qyParm_menuView.hidden = NO;
    frame = self.qyParm_menuView.frame;
    frame.origin.y = self.qyParm_faceView.frame.origin.y + self.qyParm_faceView.frame.size.height;
    self.qyParm_menuView.frame = frame;
    
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        CGRect newFrame = ws.qyParm_faceView.frame;
        newFrame.origin.y = ws.textView.frame.origin.y + ws.textView.frame.size.height;
        ws.qyParm_faceView.frame = newFrame;
        
        newFrame = ws.qyParm_menuView.frame;
        newFrame.origin.y = ws.qyParm_faceView.frame.origin.y + ws.qyParm_faceView.frame.size.height;
        ws.qyParm_menuView.frame = newFrame;
    } completion:nil];
}




- (void)qyFunc_textViewDidTouchFace:(QYCLA_HotChatDetailTextView *)textView
{
   
    if(_status == Input_Status_Input_Face){
        [self.textView.qyParm_inputTextView becomeFirstResponder];
        return;
    }
   
    [self.textView qyFunc_layoutButton:self.textView.qyParm_inputTextView.frame.size.height + 64];
    [_textView.qyParm_inputTextView resignFirstResponder];
    [self showFaceAnimation];
    _status = Input_Status_Input_Face;
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:)]){
        [_delegate inputController:self didChangeHeight:_textView.frame.size.height + self.qyParm_faceView.frame.size.height + self.qyParm_menuView.frame.size.height + kSafeAreaBottomHeight];
    }
}




- (void)qyFunc_textView:(QYCLA_HotChatDetailTextView *)textView didChangeInputHeight:(CGFloat)offset
{
    if(_status == Input_Status_Input_Face){
        [self showFaceAnimation];
    }
  
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:)]){
        [_delegate inputController:self didChangeHeight:self.frame.size.height + offset];
    }
}

- (void)qyFunc_textView:(QYCLA_HotChatDetailTextView *)textView didSendMessage:(NSString *)text {
   
    if(_delegate && [_delegate respondsToSelector:@selector(inputController:didSendMessage:)]){
        [_delegate inputController:self didSendMessage:text];
    }
}


- (void)reset
{
    if(_status == Input_Status_Input){
        return;
    }
    else if(_status == Input_Status_Input_Face){
        [self hideFaceAnimation];
    }
    _status = Input_Status_Input;
    [_textView.qyParm_inputTextView resignFirstResponder];
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:)]){
        [_delegate inputController:self didChangeHeight:_textView.frame.size.height + kSafeAreaBottomHeight];
    }
}

- (void)qyParm_menuView:(QYCLA_MenuView *)qyParm_menuView didSelectItemAtIndex:(NSInteger)index
{
    [self.qyParm_faceView scrollToFaceGroupIndex:index];
}

- (void)qyFunc_menuViewDidSendMessage:(QYCLA_MenuView *)qyParm_menuView
{
    NSString *text = [_textView getInput];
    if([text isEqualToString:@""]){




        return;
    }
   
    if(_delegate && [_delegate respondsToSelector:@selector(inputController:didSendMessage:)]){
        [_delegate inputController:self didSendMessage:text];
    }
}

- (void)qyParm_faceView:(QYCLA_FaceView *)qyParm_faceView scrollToFaceGroupIndex:(NSInteger)index
{
    [self.qyParm_menuView scrollToMenuIndex:index];
}

- (void)qyFunc_faceViewDidBackDelete:(QYCLA_FaceView *)qyParm_faceView
{
    [_textView qyFunc_backDelete];
}

- (void)qyParm_faceView:(QYCLA_FaceView *)qyParm_faceView didSelectItemAtIndexPath:(NSIndexPath *)indexPath
{
    YZEFaceGroup *group = [[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_faceGroups[indexPath.section];
    YZEFaceCellData *qyParm_face = group.qyParm_faces[indexPath.row];
    if(indexPath.section == 0){
        [_textView qyFunc_addEmoji:qyParm_face.name];
    }
}


- (QYCLA_FaceView *)qyParm_faceView
{
    if(!_qyParm_faceView){
        _qyParm_faceView = [[QYCLA_FaceView alloc] initWithFrame:CGRectMake(0, _textView.frame.origin.y + _textView.frame.size.height, self.frame.size.width, TFaceView_Height)];
        _qyParm_faceView.delegate = self;
        [_qyParm_faceView setData:[[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_faceGroups];
    }
    return _qyParm_faceView;
}



- (QYCLA_MenuView *)qyParm_menuView {
    if(!_qyParm_menuView){
        _qyParm_menuView = [[QYCLA_MenuView alloc] initWithFrame:CGRectMake(0, self.qyParm_faceView.frame.origin.y + self.qyParm_faceView.frame.size.height, self.frame.size.width, TMenuView_Menu_Height)];
        _qyParm_menuView.delegate = self;
        
        QYCLA_YZEUIKitConfig *config = [[QYCLA_YZEUIKit sharedInstance] getConfig];
        NSMutableArray *menus = [NSMutableArray array];
        for (NSInteger i = 0; i < config.qyParm_faceGroups.count; ++i) {
            YZEFaceGroup *group = config.qyParm_faceGroups[i];
            YZEMenuCellData *data = [[YZEMenuCellData alloc] init];
            data.path = group.qyParm_menuPath;
            data.isSelected = NO;
            if(i == 0){
                data.isSelected = YES;
            }
            [menus addObject:data];
        }
        [_qyParm_menuView setData:menus];
    }
    return _qyParm_menuView;
}


@end
