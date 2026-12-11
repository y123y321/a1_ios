typedef NS_ENUM(NSUInteger, InputStatus) {
    Input_Status_Input,
    Input_Status_Input_Face,
    Input_Status_Input_Keyboard
};
#import "QYCLA_HNZoneInputController.h"
#import "QYCLA_YZEUIKit.h"

@interface QYCLA_HNZoneInputController ()<HNZoneDetailTextViewDelegate, YZEFaceViewDelegate, YZEMenuViewDelegate>
@property (nonatomic, assign) InputStatus status;

@property (nonatomic, assign) CGRect qyParm_keyboardFrame;

@end

@implementation QYCLA_HNZoneInputController

- (instancetype)initWithFrame:(CGRect)frame
{
    if (self = [super initWithFrame:frame]) {
       [self setupViews];
        
        [self hn_addObserver];
    }
    return self;
}

- (void)hn_addObserver {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillHide:) name:UIKeyboardWillHideNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillShow:) name:UIKeyboardWillShowNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillChangeFrameNotification object:nil];
    
}



- (void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)setupViews
{
    self.backgroundColor = kColor(0xffffff);
    _status = Input_Status_Input;
    
    _textView = [[QYCLA_HNZoneDetailTextView alloc] initWithFrame:CGRectMake(0, 0, self.frame.size.width, TTextView_Height)];
    _textView.delegate = self;
    [self addSubview:_textView];
}

- (void)keyboardWillHide:(NSNotification *)notification
{
    [self resetBySta:false];
}

- (void)keyboardWillShow:(NSNotification *)notification
{
    if(_status == Input_Status_Input_Face){
        [self hideFaceAnimation];
    } else{
    }
    _status = Input_Status_Input_Keyboard;
        
}
- (void)keyboardWillChangeFrame:(NSNotification *)notification
{
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    self.qyParm_keyboardFrame = keyboardFrame;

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
    
    [self changeSelfwithMargin:0];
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
    
    [self changeSelfwithMargin:self.qyParm_faceView.height];
}







- (void)qyFunc_textViewDidTouchFace:(QYCLA_HNZoneDetailTextView *)textView
{
    if([[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_faceGroups.count == 0){
        return;
    }
    if(_status == Input_Status_Input_Face){
        return;
    }

    [_textView.qyParm_inputTextView resignFirstResponder];
    [self showFaceAnimation];
    _status = Input_Status_Input_Face;
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:)]){
        [_delegate inputController:self didChangeHeight:_textView.frame.size.height + self.qyParm_faceView.frame.size.height + self.qyParm_menuView.frame.size.height + kSafeAreaBottomHeight];
    }
}

- (void)qyFunc_textView:(QYCLA_HNZoneDetailTextView *)textView didChangeInputHeight:(CGFloat)offset
{
    if(_status == Input_Status_Input_Face){
        [self showFaceAnimation];
    }
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:)]){
        [_delegate inputController:self didChangeHeight:self.frame.size.height + offset];
    }
    
}

- (void)qyFunc_textView:(QYCLA_HNZoneDetailTextView *)textView didSendMessage:(NSString *)text
{

    if(_status == Input_Status_Input_Face){
        [self hideFaceAnimation];
    }
    
    [self changeSelfwithMargin:0];
    
    if(_delegate && [_delegate respondsToSelector:@selector(inputController:didSendMessage:)]){
        [_delegate inputController:self didSendMessage:text];
    }

}



- (void)reset
{
    [self resetBySta:true];
}

- (void)resetBySta:(BOOL)sta{
    if(_status == Input_Status_Input){
        return;
    }

    else if(_status == Input_Status_Input_Face){
        [self hideFaceAnimation];
    }
    _status = Input_Status_Input;
    if (sta) {
        [_textView.qyParm_inputTextView resignFirstResponder];
    }
    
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
    [_textView qyFunc_clearInput];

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



- (QYCLA_FaceView *)qyParm_faceView {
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

- (void)changeSelfwithMargin:(NSInteger)margin {
    
    self.height = TTextView_Height + margin;
}

@end

