typedef NS_ENUM(NSUInteger, InputStatus) {
    Input_Status_Input,
    Input_Status_Input_Face,
    Input_Status_Input_More,
    Input_Status_Input_Keyboard,
    Input_Status_Input_Talk,
    Input_Status_Input_Gift,
};

#import "QYCLA_HNPrivateChatInputController.h"
#import "QYCLA_YZEUIKit.h"
#import "QYCLA_XZGiftPackageView.h"

@interface QYCLA_HNPrivateChatInputController ()<YZEPrivateChatDetailTextViewDelegate, YZEMenuViewDelegate, YZEFaceViewDelegate,UIScrollViewDelegate,XZGiftPackageViewDelegate>

@property (nonatomic, assign) InputStatus status;

@property (nonatomic, strong) NSArray *qyParm_moreItems;

@property (nonatomic, strong) NSMutableArray *qyParm_giftViews;
@end

@implementation QYCLA_HNPrivateChatInputController

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupViews];
        
        [self hn_addObserve];
        
        [self GetData];
    }
    return self;
}

- (void)hn_addObserve {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillHide:) name:UIKeyboardWillHideNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillShow:) name:UIKeyboardWillShowNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillChangeFrameNotification object:nil];
    
    kAdd_Observer(kHMD("xz_/hideeGift"), self, hideenGiftView, nil);



    kAdd_Observer(kHMD("xz_/showGiftAction"), self, showGift:, nil);



}

- (void)showGift:(NSNotification *)info {
    
    if (self.qyParm_giftViews.count <= 0) return;
    
    NSDictionary *parameters = info.userInfo;
    
    [UIView animateWithDuration:0.3 animations:^{
        self.qyParm_giftPackageView.alpha = 1;
    } completion:^(BOOL finished) {
        if (parameters.allKeys <= 0) return;
        [self.qyParm_menuView scrollToMenuIndex:1];
    }];
    
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}


- (void)GetData {
    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/getExpressionCategory") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSArray *list = responseObject[@"d"][@"list"];




        
        NSArray *qyParm_modelArr = [NSArray yy_modelArrayWithClass:[QYCLA_GiftClassModel class] json:list.yy_modelToJSONString];
        
        [self.qyParm_menuView setNewGiftData:qyParm_modelArr];
        
        [qyParm_modelArr enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            QYCLA_XZGiftPackageView *view = [[QYCLA_XZGiftPackageView alloc] init];
            view.delegate = self;
            [self.qyParm_giftPackageView addSubview:view];
            view.qyParm_classModel = obj;
            [self.qyParm_giftViews addObject:view];
        }];
        
        if (self.qyParm_giftViews.count <= 0) return;
        
        if (self.qyParm_giftViews.count == 1) {
            [self.qyParm_giftViews.firstObject mas_makeConstraints:^(MASConstraintMaker *make) {
                make.center.width.height.mas_equalTo(self.qyParm_giftPackageView);
//                make.edges.equalTo(self.qyParm_giftPackageView);
            }];
        } else {
            [self.qyParm_giftViews mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedSpacing:0 leadSpacing:0 tailSpacing:0];
            [self.qyParm_giftViews mas_makeConstraints:^(MASConstraintMaker *make) {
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

- (void)setupViews
{
    self.backgroundColor = kBackgroundColor;
    _status = Input_Status_Input;
    MJWeakSelf;
    _qyParm_sayHiView = [[QYCLA_XZSayHiView alloc] initWithFrame:CGRectMake(0, 0, self.frame.size.width, XZSayHiView_Height)];
    _qyParm_sayHiView.hidden = true;
    _qyParm_sayHiView.qyParm_cilkTitleAction = ^(NSString * _Nonnull titles) {
        if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(qyFunc_inputControllerDidTouchHi:didSendMessage:)]) {
            [weakSelf.delegate qyFunc_inputControllerDidTouchHi:weakSelf didSendMessage:titles];
        }
    };
    [self addSubview:_qyParm_sayHiView];
    
    _textView = [[QYCLA_PrivateChatDetailTextView alloc] initWithFrame:CGRectMake(0, XZSayHiView_Height, self.frame.size.width, TTextView_Height)];
    _textView.delegate = self;
    [self addSubview:_textView];
}

- (void)setQyParm_isDefaultVoice:(BOOL)qyParm_isDefaultVoice {
    _qyParm_isDefaultVoice = qyParm_isDefaultVoice;
    
    self.textView.qyParm_isDefaultVoice = qyParm_isDefaultVoice;
}

- (void)keyboardWillHide:(NSNotification *)notification
{
    [self resetBySta:false];

}

- (void)keyboardWillShow:(NSNotification *)notification
{
    if(_status == Input_Status_Input_Face){
        [self hideFaceAnimation];
    }
    else if(_status == Input_Status_Input_More){
        [self hideMoreAnimation];
    }
    else{
    }
    _status = Input_Status_Input_Keyboard;
}

- (void)keyboardWillChangeFrame:(NSNotification *)notification
{
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:)]){
        [_delegate inputController:self didChangeHeight:keyboardFrame.size.height + _textView.frame.size.height + + XZSayHiView_Height];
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

- (void)upDateFaceHeight {
    
    CGRect newFrame = self.qyParm_faceView.frame;
    newFrame.origin.y = self.textView.frame.origin.y + self.textView.frame.size.height;
    self.qyParm_faceView.frame = newFrame;
    
    newFrame = self.qyParm_menuView.frame;
    newFrame.origin.y = self.qyParm_faceView.frame.origin.y + self.qyParm_faceView.frame.size.height;
    self.qyParm_menuView.frame = newFrame;
    
}

- (void)hideMoreAnimation
{
    self.qyParm_moreView.hidden = NO;
    self.qyParm_moreView.alpha = 1.0;
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        ws.qyParm_moreView.alpha = 0.0;
    } completion:^(BOOL finished) {
        ws.qyParm_moreView.hidden = YES;
        ws.qyParm_moreView.alpha = 1.0;
        [ws.qyParm_moreView removeFromSuperview];
    }];
}

- (void)showMoreAnimation
{
    [self addSubview:self.qyParm_moreView];
    
    self.qyParm_moreView.hidden = NO;
    CGRect frame = self.qyParm_moreView.frame;
    frame.origin.y = kHeight;
    self.qyParm_moreView.frame = frame;
    __weak typeof(self) ws = self;
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        CGRect newFrame = ws.qyParm_moreView.frame;
        newFrame.origin.y = ws.textView.frame.origin.y + ws.textView.frame.size.height;
        ws.qyParm_moreView.frame = newFrame;
    } completion:nil];
}
- (void)setDataSource:(id<HNPrivateChatInputControllerDataSource>)dataSource {
    
    _dataSource = dataSource;
    
    if (dataSource == nil) {
        return;
    }
    if ([dataSource respondsToSelector:@selector(qyFunc_inputControllerLoadMoreItems:)]) {
        
        NSArray <HNPrivateChatMoreItem *> *itemArrays = [self.dataSource qyFunc_inputControllerLoadMoreItems:self];
        
        [self.qyParm_moreView qyFunc_loadMoreItems:itemArrays];
    }
    
    
}


- (void)qyFunc_textViewDidTouchVoice:(QYCLA_PrivateChatDetailTextView *)textView
{
    [self hideFaceAnimation];
    [self hideMoreAnimation];
    if(_status == Input_Status_Input_Talk){
        return;
    }
    [_textView.qyParm_inputTextView resignFirstResponder];
    [self hideMoreAnimation];
    _status = Input_Status_Input_Talk;
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:)]){
        [_delegate inputController:self didChangeHeight:TTextView_Height + kSafeAreaBottomHeight + XZSayHiView_Height];
    }
}

- (void)qyFunc_textViewDidTouchMore:(QYCLA_PrivateChatDetailTextView *)textView
{
    
    if(_status == Input_Status_Input_More){
        return;
    }
    if(_status == Input_Status_Input_Face){
        [self hideFaceAnimation];
    }
    [_textView.qyParm_inputTextView resignFirstResponder];
    [self showMoreAnimation];
    _status = Input_Status_Input_More;
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:)]){
        [_delegate inputController:self didChangeHeight:_textView.frame.size.height + self.qyParm_moreView.frame.size.height + kSafeAreaBottomHeight + XZSayHiView_Height];
    }
}


- (void)qyFunc_textViewDidTouchHi:(QYCLA_PrivateChatDetailTextView *)textView {
    
   
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_inputControllerDidTouchHi:)]) {
        [self.delegate qyFunc_inputControllerDidTouchHi:self];
    }
    
}

- (void)qyFunc_textViewDidTouchFace:(QYCLA_PrivateChatDetailTextView *)textView
{
   
    if(_status == Input_Status_Input_Face){
        return;
    }
    if(_status == Input_Status_Input_More){
        [self hideMoreAnimation];
    }
    [self.textView qyFunc_layoutButton:TTextView_Height];
    [_textView.qyParm_inputTextView resignFirstResponder];
    [self showFaceAnimation];
    _status = Input_Status_Input_Face;
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:)]){
        [_delegate inputController:self didChangeHeight:_textView.frame.size.height + self.qyParm_faceView.frame.size.height + self.qyParm_menuView.frame.size.height + kSafeAreaBottomHeight+ XZSayHiView_Height];
    }
}

- (void)qyFunc_textViewDidTouchGift:(QYCLA_PrivateChatDetailTextView *)textView {
    [self hideFaceAnimation];
    [self hideMoreAnimation];
    if (_status == Input_Status_Input_Gift) {
        return;
    }
    if (_status == Input_Status_Input_Keyboard) {
        [textView.qyParm_inputTextView resignFirstResponder];
    }
    if (_status == Input_Status_Input_Face) {
        [self hideFaceAnimation];
    }
    _status = Input_Status_Input_Gift;
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_inputControllerDidTouchGift:)]) {
        [self.delegate qyFunc_inputControllerDidTouchGift:self];
    }
    
}

- (void)qyFunc_textViewDidTouchPhoto:(QYCLA_PrivateChatDetailTextView *)textView {
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_inputControllerDidTouchPhoto:)]) {
        [self.delegate qyFunc_inputControllerDidTouchPhoto:self];
    }
}

- (void)qyFunc_textViewDidTouchVideo:(QYCLA_PrivateChatDetailTextView *)textView {
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_inputControllerDidTouchVideo:)]) {
        [self.delegate qyFunc_inputControllerDidTouchVideo:self];
    }
}

- (void)qyFunc_didSeletedModel:(XZGiftItemBaseModel *)model {
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_inputControllerDidTouchGiftSendPath:)]) {
        [self.delegate qyFunc_inputControllerDidTouchGiftSendPath:model];
    }
}

- (void)qyFunc_textView:(QYCLA_PrivateChatDetailTextView *)textView didChangeInputHeight:(CGFloat)offset
{
    if(_status == Input_Status_Input_Face){
        [self upDateFaceHeight];
    }
    else if(_status == Input_Status_Input_More){
        [self showMoreAnimation];
    }
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:)]){
        [_delegate inputController:self didChangeHeight:self.frame.size.height + offset];
    }
}

- (void)qyFunc_textView:(QYCLA_PrivateChatDetailTextView *)textView didSendMessage:(NSString *)text {
   
    if(_delegate && [_delegate respondsToSelector:@selector(inputController:didSendMessage:)]){
        [_delegate inputController:self didSendMessage:text];
    }
}

- (void)qyFunc_textView:(QYCLA_PrivateChatDetailTextView *)textView didSendVoice:(NSString *)path
{
    if(_delegate && [_delegate respondsToSelector:@selector(inputController:didSendVoice:)]){
        [_delegate inputController:self didSendVoice:path];
    }
}

- (void)qyFunc_textViewDidCallVoice {
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_inputControllerDidTouchcallAction)]){
        [_delegate qyFunc_inputControllerDidTouchcallAction];
    }
}

- (void)qyFunc_textViewDidTaskPhoto {
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_inputControllerDidTouchTaskPhoto)]){
        [_delegate qyFunc_inputControllerDidTouchTaskPhoto];
    }
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView{
    NSInteger index = scrollView.contentOffset.x / kWidth;
    [self.qyParm_menuView scrollToMenuIndex:index+1];
}


- (void)reset
{
    [self resetBySta:true];
}

- (void)resetBySta:(BOOL)sta{
    if(_status == Input_Status_Input){
        return;
    }
    else if(_status == Input_Status_Input_More){
        [self hideMoreAnimation];
    }
    else if(_status == Input_Status_Input_Face){
        [self hideFaceAnimation];
    }
    _status = Input_Status_Input;
    if (sta) {
        [_textView.qyParm_inputTextView resignFirstResponder];
    }
    if (_delegate && [_delegate respondsToSelector:@selector(inputController:didChangeHeight:)]){
        [_delegate inputController:self didChangeHeight:_textView.frame.size.height + kSafeAreaBottomHeight + + XZSayHiView_Height];
    }

}

- (void)qyParm_menuView:(QYCLA_MenuView *)qyParm_menuView didSelectItemAtIndex:(NSInteger)index
{
    if (index == 0) {
        [self hideenGiftView];
        [self.qyParm_faceView scrollToFaceGroupIndex:index];
        return;
    }
    
    if (self.qyParm_giftPackageView.alpha == 0) SendMessage(kHMD("xz_/showGiftAction"), nil);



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


- (QYCLA_FaceView *)qyParm_faceView
{
    if(!_qyParm_faceView){
        _qyParm_faceView = [[QYCLA_FaceView alloc] initWithFrame:CGRectMake(0, _textView.bottom, self.frame.size.width, TFaceView_Height)];
        _qyParm_faceView.delegate = self;
        [_qyParm_faceView setData:[[QYCLA_YZEUIKit sharedInstance] getConfig].qyParm_faceGroups];
    }
    return _qyParm_faceView;
}

- (QYCLA_HNPrivateChatMoreView *)qyParm_moreView
{
    if(!_qyParm_moreView){
        _qyParm_moreView = [[QYCLA_HNPrivateChatMoreView alloc] initWithFrame:CGRectMake(0, _textView.bottom, self.qyParm_faceView.frame.size.width, MORE_VIEW_HEIGHT)];
        [_qyParm_moreView qyFunc_loadMoreItems:self.qyParm_moreItems];
    }
    return _qyParm_moreView;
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

- (NSArray *)qyParm_moreItems {
    if (!_qyParm_moreItems) {
        
        kWeakObj(self);
        HNPrivateChatMoreItem *item1 = [HNPrivateChatMoreItem qyFunc_moreItemWithImageName:@"private_chat_photo" title:@"相片" qyParm_itemHandler:^(HNPrivateChatMoreItem * _Nonnull item) {
            kStrongObj(self);
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_inputControllerDidTouchPhoto:)]) {
                [self.delegate qyFunc_inputControllerDidTouchPhoto:self];
            }
            
        }];
        
        HNPrivateChatMoreItem *item2 = [HNPrivateChatMoreItem qyFunc_moreItemWithImageName:@"private_chat_video" title:@"视频" qyParm_itemHandler:^(HNPrivateChatMoreItem * _Nonnull item) {
            kStrongObj(self);
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_inputControllerDidTouchVideo:)]) {
                 [self.delegate qyFunc_inputControllerDidTouchVideo:self];
             }
        }];
        

        
        _qyParm_moreItems = @[item1,item2];
    }
    return _qyParm_moreItems;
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

- (NSMutableArray *)qyParm_giftViews {
    if (!_qyParm_giftViews) {
        _qyParm_giftViews = @[].mutableCopy;
    }
    return _qyParm_giftViews;
}


- (void)qyFunc_deallocView {
    [self.textView qyFunc_deallocView];
}

@end
