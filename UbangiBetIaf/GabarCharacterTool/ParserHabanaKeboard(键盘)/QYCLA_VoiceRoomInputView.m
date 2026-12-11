typedef NS_ENUM(NSUInteger, InputStatus) {
    Input_Status_Input,
    Input_Status_Input_Face,
    Input_Status_Input_Keyboard
};
#import "QYCLA_VoiceRoomInputView.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_GiftClassModel.h"

@interface QYCLA_VoiceRoomInputView ()<YZEVoiceRoomTextViewDelegate, YZEFaceViewDelegate, YZEMenuViewDelegate,UIScrollViewDelegate,XZGiftPackageViewDelegate,YZEGameViewDelegate>
@property (nonatomic, assign) InputStatus status;
@property (nonatomic, assign) CGFloat qyParm_keyboardY;

@property (nonatomic, strong) NSMutableArray *qyParm_giftViews;

@property (nonatomic, strong) NSMutableArray *gameArray;
@end

@implementation QYCLA_VoiceRoomInputView


- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {

        [self setupViews];
        
        [self hn_addObserver];
        
        [self GetData];
    }
    return self;
}

- (void)hn_addObserver {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillHide:) name:UIKeyboardWillHideNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillShow:) name:UIKeyboardWillShowNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillChangeFrameNotification object:nil];
    

    MJWeakSelf;
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/showGiftAction") toHandler:^(NSDictionary *routerParameters) {



        
        if (weakSelf.qyParm_giftViews.count <= 0) return;
        
        NSDictionary *parameters = [routerParameters valueForKey:MGJRouterParameterUserInfo];
        
        [UIView animateWithDuration:0.3 animations:^{
            weakSelf.qyParm_giftPackageView.alpha = 1;
        } completion:^(BOOL finished) {
            if (parameters.allKeys <= 0) return;
            [weakSelf.qyParm_menuView scrollToMenuIndex:1];
        }];
    }];
    
    [QYCLA_MGJRouter registerURLPattern:kHMD("xz_/hideeGift") toHandler:^(NSDictionary *routerParameters) {



        [weakSelf hideenGiftView];
    }];
}


- (void)GetData {
    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/getExpressionCategory") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *list = responseObject[@"d"][@"list"];




        
        NSArray *qyParm_modelArr = [NSArray yy_modelArrayWithClass:[QYCLA_GiftClassModel class] json:list.yy_modelToJSONString];
        
        [weakSelf.qyParm_menuView setNewGiftData:qyParm_modelArr];
        
        [qyParm_modelArr enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            QYCLA_XZGiftPackageView *view = [[QYCLA_XZGiftPackageView alloc] init];
            view.delegate = weakSelf;
            [weakSelf.qyParm_giftPackageView addSubview:view];
            view.qyParm_classModel = obj;
            [weakSelf.qyParm_giftViews addObject:view];
        }];
        
        
        
        if (weakSelf.qyParm_giftViews.count <= 0) return;
        
        if (weakSelf.qyParm_giftViews.count == 1) {
            [weakSelf.qyParm_giftViews.firstObject mas_makeConstraints:^(MASConstraintMaker *make) {
                make.center.width.height.mas_equalTo(self.qyParm_giftPackageView);
//                make.edges.equalTo(self.qyParm_giftPackageView);
            }];
        } else {
            [weakSelf.qyParm_giftViews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
            [weakSelf.qyParm_giftViews mas_makeConstraints:^(MASConstraintMaker *make) {
                make.height.equalTo(self.qyParm_giftPackageView);
                make.width.offset(kWidth);
            }];
        }
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
}

- (void)hideenGiftView {
    MJWeakSelf
    [UIView animateWithDuration:0.3 animations:^{
        weakSelf.qyParm_giftPackageView.alpha = 0;
    } completion:^(BOOL finished) {
        [self.qyParm_menuView scrollToMenuIndex:0];
    }];
    
}


- (void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)setupViews
{
    self.backgroundColor = kColor(0xffffff);
    _status = Input_Status_Input;
    
    _textView = [[QYCLA_VoiceRoomTextView alloc] initWithFrame:CGRectMake(0, 0, self.frame.size.width, TTextView_Height)];
    _textView.qyParm_inputTextView.qyParm_placeHolder = @"请输入聊天内容";
    _textView.delegate = self;
    [self addSubview:_textView];
}

- (void)keyboardWillHide:(NSNotification *)notification
{
    
    [self reset];
    
}

- (void)keyboardWillShow:(NSNotification *)notification
{
    if (!self.textView.qyParm_inputTextView.isFirstResponder) {
        _status = Input_Status_Input;
        return;
    }
    if(_status == Input_Status_Input_Face){
        [self hideFaceAnimation];
    } else{
    }
    _status = Input_Status_Input_Keyboard;
}
- (void)keyboardWillChangeFrame:(NSNotification *)notification
{
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    
    kLog(@"---keyboardFrame=%@", NSStringFromCGRect(keyboardFrame));
    kLog(@"bottomheight = %d",kSafeAreaBottomHeight);
    if (keyboardFrame.origin.y < kHeight) {
        if (!self.textView.qyParm_inputTextView.isFirstResponder) {
            return;
        }
    }
    self.qyParm_keyboardY = keyboardFrame.origin.y;
    
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:qyParm_keyboardY:isFace:)]){
        [_delegate inputController:self didChangeHeight:keyboardFrame.size.height + _textView.frame.size.height qyParm_keyboardY:keyboardFrame.origin.y isFace:NO];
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
        newFrame.origin.y = ws.textView.frame.origin.y + ws.textView.frame.size.height  + 10;
        ws.qyParm_faceView.frame = newFrame;
        
        newFrame = ws.qyParm_menuView.frame;
        newFrame.origin.y = ws.qyParm_faceView.frame.origin.y + ws.qyParm_faceView.frame.size.height;
        ws.qyParm_menuView.frame = newFrame;
    } completion:nil];
}







- (void)qyFunc_textViewDidTouchFace:(QYCLA_VoiceRoomTextView *)textView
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
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:qyParm_keyboardY:isFace:)]){
        [_delegate inputController:self didChangeHeight:_textView.frame.size.height + self.qyParm_faceView.frame.size.height + self.qyParm_menuView.frame.size.height + kSafeAreaBottomHeight + (kIsiPhoneX ? 0 : 10) qyParm_keyboardY:self.qyParm_keyboardY isFace:YES];
    }
}




- (void)qyFunc_textView:(QYCLA_VoiceRoomTextView *)textView didChangeInputHeight:(CGFloat)offset
{
    if(_status == Input_Status_Input_Face){
        [self showFaceAnimation];
    }
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:qyParm_keyboardY:isFace:)]){
        [_delegate inputController:self didChangeHeight:self.frame.size.height + offset qyParm_keyboardY:self.qyParm_keyboardY isFace:self.status == Input_Status_Input_Face];
    }
}

- (void)qyFunc_textView:(QYCLA_VoiceRoomTextView *)textView didSendMessage:(NSString *)text
{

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
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:qyParm_keyboardY:isFace:)]){
        [_delegate inputController:self didChangeHeight:_textView.frame.size.height + kSafeAreaBottomHeight + (kIsiPhoneX ? 0 : 10) qyParm_keyboardY:self.qyParm_keyboardY isFace:NO];
    }
}

- (void)qyParm_menuView:(QYCLA_MenuView *)qyParm_menuView didSelectItemAtIndex:(NSInteger)index
{
    kWeakSelf
    if (index == 0) { //表情
        [self hideenGiftView];
        self.gameView.hidden = true;
        [self.qyParm_faceView scrollToFaceGroupIndex:index];
        return;
    }
    
    if (index == 1) { //抽签
        MJWeakSelf
        [UIView animateWithDuration:0.3 animations:^{
            weakSelf.qyParm_giftPackageView.alpha = 0;
        } completion:^(BOOL finished) {
            [self.qyParm_menuView scrollToMenuIndex:1];
        }];
        self.gameView.hidden = false;
    }
    
    
    if (self.qyParm_giftPackageView.alpha == 0) [QYCLA_MGJRouter openURL:kHMD("xz_/showGiftAction")];
    [self.qyParm_giftPackageView qyFunc_scrollToHorizontalPageIndex:index-1 animated:true];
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
//游戏抽签点击的方法
-(void)qyParm_gameView:(QYCLA_GameView *)qyParm_faceView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    NSString *path = [self.gameArray ls_objectAtIndex:indexPath.row];
    if(_delegate && [_delegate respondsToSelector:@selector(inputController:type:didSendMessage:)]){
        if ([path hasSuffix:@"gif35"]){
            [_delegate inputController:self type:@"[恭]" didSendMessage:1];
        }else if ([path hasSuffix:@"gif36"]){
            [_delegate inputController:self type:@"[喜]" didSendMessage:2];
        }else if ([path hasSuffix:@"gif37"]){
            [_delegate inputController:self type:@"[发]" didSendMessage:3];
        }else if ([path hasSuffix:@"gif38"]){
            [_delegate inputController:self type:@"[财]" didSendMessage:4];
        }else if ([path hasSuffix:@"gif39"]){
            [_delegate inputController:self type:@"[吉]" didSendMessage:5];
        }
        
        else if ([path hasSuffix:@"gif40"]){
            [_delegate inputController:self type:@"[骰子]" didSendMessage:1];
        }else if ([path hasSuffix:@"gif41"]){
            [_delegate inputController:self type:@"[石头]" didSendMessage:1];
        }
    }
    
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView{
    NSInteger index = scrollView.contentOffset.x / kWidth;
    [self.qyParm_menuView scrollToMenuIndex:index+1];
}


- (void)qyFunc_didSeletedModel:(XZGiftItemBaseModel *)model {
    
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_inputDidSendGifMsg:)]){
        [_delegate qyFunc_inputDidSendGifMsg:model.expression_gif_image];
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
        
        YZEFaceGroup *group = config.qyParm_faceGroups[0];
        YZEMenuCellData *data = [[YZEMenuCellData alloc] init];
        data.path = group.qyParm_menuPath;
        data.isSelected = YES;
        [menus addObject:data];
        
        YZEMenuCellData *gameData = [[YZEMenuCellData alloc] init];
        gameData.path = @"emoji_game";
        gameData.isSelected = NO;
        [menus addObject:gameData];                                                                              
        
        [_qyParm_menuView setData:menus];
    }
    return _qyParm_menuView;
}

- (UIScrollView *)qyParm_giftPackageView {
    if (!_qyParm_giftPackageView) {
        _qyParm_giftPackageView = [[UIScrollView alloc] init];
        _qyParm_giftPackageView.alpha = 0;
        _qyParm_giftPackageView.delegate = self;
        _qyParm_giftPackageView.pagingEnabled = true;
        [self.qyParm_faceView addSubview:_qyParm_giftPackageView];
        
        [_qyParm_giftPackageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.qyParm_faceView);
        }];
    }
    return _qyParm_giftPackageView;
}

-(QYCLA_GameView *)gameView{
    if(!_gameView){
        _gameView = [[QYCLA_GameView alloc] initWithFrame:CGRectZero];
        _gameView.delegate = self;
     
        [_gameView setData:self.gameArray];
        [self.qyParm_faceView addSubview:_gameView];
        [_gameView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self.qyParm_faceView);
        }];
    }
    return _gameView;
}
-(NSMutableArray *)gameArray{
    if (!_gameArray){
        NSMutableArray * array = [NSMutableArray array];
//        [array addObject:TUIKitFace(@"gif/gif35")];
//        [array addObject:TUIKitFace(@"gif/gif36")];
//        [array addObject:TUIKitFace(@"gif/gif37")];
//        [array addObject:TUIKitFace(@"gif/gif38")];
//        [array addObject:TUIKitFace(@"gif/gif39")];
        
        [array addObject:TUIKitFace(@"gif/gif40")];
        [array addObject:TUIKitFace(@"gif/gif41")];
        _gameArray = array;
    }
    return _gameArray;
}
- (NSMutableArray *)qyParm_giftViews {
    if (!_qyParm_giftViews) {
        _qyParm_giftViews = @[].mutableCopy;
    }
    return _qyParm_giftViews;
}

@end
