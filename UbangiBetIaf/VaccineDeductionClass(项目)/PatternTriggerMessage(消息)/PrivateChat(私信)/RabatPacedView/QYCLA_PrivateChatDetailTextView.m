#define kATFormat  @"@%@ "
#define kATRegular @"@[\\u4e00-\\u9fa5\\w\\-\\_]+ "

#define BUTTON_WIDTH (self.width * 1.0 / 6)
#define BUTTON_Y  49
#define BUTTON_HEIGHT 49
#define TEXT_FONT   [UIFont systemFontOfSize:16]

#import "QYCLA_PrivateChatDetailTextView.h"
#import <AVFoundation/AVFoundation.h>
#import "QYCLA_CZHRecordVoiceHUD.h"
#import "QYCLA_CZHRecordTool.h"
#import "QYCLA_CZHFileManager.h"
#import "QYCLA_CZHAvRelationTool.h"
#import "QYCLA_HNPrivateChatMoreView.h"
#import "QYCLA_FaceView.h"
#import "QYCLA_ProgressCircleView.h"
#import "UITextView+XZTextView.h"

@interface QYCLA_PrivateChatDetailTextView ()<YZEResponderTextViewDelegate>

@property (nonatomic, copy) NSString *qyParm_audioLocalPath;
@property CGFloat qyParm_previousTextViewHeight;





@property (nonatomic, copy) NSString *qyParm_currentText;
@property (nonatomic, weak) QYCLA_ProgressCircleView *qyParm_circleView;
@property (nonatomic, strong) NSTimer *qyParm_hiTimer;
@property (nonatomic, assign) CGFloat qyParm_hiTime;

@property (nonatomic, strong) UIView *qyParm_cofigView;

@end
static CGFloat const qyParm_HI_TOTAL_TIME = 5.0;
@implementation QYCLA_PrivateChatDetailTextView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if(self){
        self.qyParm_hiTime = qyParm_HI_TOTAL_TIME;
        [self setupViews];
        [self defaultLayout];
    }
    return self;
}


- (void)setupViews
{
    self.backgroundColor = kBackgroundColor;
    
    self.qyParm_previousTextViewHeight = TTextView_TextView_Height_Min;
    
    _qyParm_cofigView = [[UIView alloc] init];
    _qyParm_cofigView.backgroundColor = kBackgroundColor;
    _qyParm_cofigView.layer.cornerRadius = TTextView_TextView_Height_Min * 0.5;
    _qyParm_inputTextView.layer.masksToBounds = YES;
    [self addSubview:_qyParm_cofigView];
    
    _qyParm_micButton = [[UIButton alloc] init];
    [_qyParm_micButton addTarget:self action:@selector(voiceUpInside:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:_qyParm_micButton];
    
    
    _qyParm_keyboardButton = [[UIButton alloc] init];
    [_qyParm_keyboardButton addTarget:self action:@selector(keyboardUpInside:) forControlEvents:UIControlEventTouchUpInside];
    [_qyParm_keyboardButton setImage:[UIImage imageNamed:kHMD("keyBord_nomel")] forState:UIControlStateNormal];

    _qyParm_keyboardButton.hidden = YES;
    [self addSubview:_qyParm_keyboardButton];
    
    
    _qyParm_callButton = [[UIButton alloc] init];
    [_qyParm_callButton addTarget:self action:@selector(callAction:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:_qyParm_callButton];
    
    _qyParm_cameraBtn = [[UIButton alloc] init];
    [_qyParm_cameraBtn addTarget:self action:@selector(taskPhoto:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:_qyParm_cameraBtn];
    

    _qyParm_photoButton = [[UIButton alloc] init];
    [_qyParm_photoButton addTarget:self action:@selector(photoUpInside:) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:_qyParm_photoButton];
    
    
    _qyParm_videoButton = [[UIButton alloc] init];
    [_qyParm_videoButton addTarget:self action:@selector(videoUpInside:) forControlEvents:UIControlEventTouchUpInside];

    [self addSubview:_qyParm_videoButton];
    
    
    
    
    _qyParm_giftButton = [[UIButton alloc] init];
    [_qyParm_giftButton addTarget:self action:@selector(giftUpInside:) forControlEvents:UIControlEventTouchUpInside];
    [_qyParm_giftButton setImage:[UIImage imageNamed:kHMD("Gift_nomel")] forState:UIControlStateNormal];


    [self addSubview:_qyParm_giftButton];
    

    if (kISTechnician) {
        _qyParm_giftButton.alpha = 0;
    }
    _qyParm_recordButton = [[UIButton alloc] init];
    [_qyParm_recordButton.titleLabel setFont:[UIFont systemFontOfSize:12.0f]];
    [_qyParm_recordButton.layer setMasksToBounds:YES];
    [_qyParm_recordButton.layer setCornerRadius:TTextView_TextView_Height_Min * 0.5];
    [_qyParm_recordButton addTarget:self action:@selector(talkDown:) forControlEvents:UIControlEventTouchDown];
    [_qyParm_recordButton addTarget:self action:@selector(talkUpInside:) forControlEvents:UIControlEventTouchUpInside];
    [_qyParm_recordButton addTarget:self action:@selector(talkCancel:) forControlEvents:UIControlEventTouchUpOutside | UIControlEventTouchCancel];
    [_qyParm_recordButton addTarget:self action:@selector(talkExit:) forControlEvents:UIControlEventTouchDragExit];
    [_qyParm_recordButton addTarget:self action:@selector(talkEnter:) forControlEvents:UIControlEventTouchDragEnter];
    [_qyParm_recordButton setTitle:@"按住说话" forState:UIControlStateNormal];
    [_qyParm_recordButton setTitleColor:kColor(0x5d5b65) forState:UIControlStateNormal];
    _qyParm_recordButton.backgroundColor = [UIColor whiteColor];
    _qyParm_recordButton.hidden = YES;
    
    UIView *bgView = [UIView new];
    bgView.frame = CGRectMake(kMargin16, TTextView_Margin, self.width - kMargin16 * 2 , TTextView_TextView_Height_Min);
    [self addSubview:bgView];
    
    bgView.layer.borderWidth = 0.5;
    bgView.layer.borderColor = kColor(0xE1E1E1).CGColor;
    bgView.layer.masksToBounds = YES;
    bgView.layer.cornerRadius = TTextView_TextView_Height_Min * 0.5;
    bgView.backgroundColor = kColor(0xffffff);

    [self addSubview:_qyParm_recordButton];

    _qyParm_inputTextView = [[QYCLA_ResponderTextView alloc] init];
    _qyParm_inputTextView.delegate = self;
    [_qyParm_inputTextView setFont:TEXT_FONT];
    _qyParm_inputTextView.qyParm_placeHolder = @"请输入聊天内容";
    [_qyParm_inputTextView setReturnKeyType:UIReturnKeySend];
    _qyParm_inputTextView.layer.cornerRadius = 0;
    _qyParm_inputTextView.layer.borderWidth = 0;
    _qyParm_inputTextView.backgroundColor = [UIColor clearColor];
    [self addSubview:_qyParm_inputTextView];
    [_qyParm_inputTextView addObserverBlockForKeyPath:kHMD("frame") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {

        CGRect rec =  [newVal CGRectValue];
        bgView.height = rec.size.height;
    }];
    kWeakObj(self);
    [self addObserverBlockForKeyPath:kHMD("self.qyParm_inputTextView.contentSize") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {




        kStrongObj(self);
        
        [self layoutAndAnimateTextView:self.qyParm_inputTextView];
    }];
    
    
    _qyParm_faceButton = [[UIButton alloc] init];
    [_qyParm_faceButton addTarget:self action:@selector(faceUpInside:) forControlEvents:UIControlEventTouchUpInside];
    [_qyParm_faceButton setImage:[UIImage imageNamed:kHMD("private_chat_face")] forState:UIControlStateNormal];

    [_qyParm_faceButton setImage:[UIImage imageNamed:kHMD("private_chat_keyboard")] forState:UIControlStateSelected];

    [self addSubview:_qyParm_faceButton];
    
    NSArray *qyParm_buttons = @[_qyParm_micButton,_qyParm_callButton,_qyParm_cameraBtn,_qyParm_photoButton,_qyParm_videoButton];
    
    NSArray *normelImg = @[kHMD("private_chat_voice_dis"),kHMD("private_chat_voice_callDis"),kHMD("private_chat_camer_dis"),kHMD("private_chat_photo_dis"),kHMD("private_chat_video_dis")];

    NSArray *seletedImg = @[kHMD("sendVioce_nomel"),kHMD("sendCall_nomel"),kHMD("sendCamer_nomel"),kHMD("sendPhoto_nomel"),kHMD("sendVideo_nomel")];

    
    BOOL qyParm_isVip = ![[QYCLA_UserDefaults qyFunc_getUserModel].multi_media_flg isEqualToString:@"N"];




    
    [qyParm_buttons enumerateObjectsUsingBlock:^(UIButton *obj, NSUInteger idx, BOOL * _Nonnull stop) {
        NSString *imgName = seletedImg[idx];
        [obj setImage:[UIImage imageNamed:imgName] forState:(UIControlStateNormal)];
        [obj setAdjustsImageWhenHighlighted:false];
        if (idx != 0) {
            obj.alpha = qyParm_isVip ? 1 : 0.5;
        }
        
        
    }];
}

- (void)setQyParm_isDefaultVoice:(BOOL)qyParm_isDefaultVoice {
    _qyParm_isDefaultVoice = qyParm_isDefaultVoice;
    
    if (qyParm_isDefaultVoice == YES) {
        [self voiceUpInside:self.qyParm_micButton];
    }
}

- (void)qyFunc_sxDetail {
    
    CGFloat buttonH = BUTTON_HEIGHT;
    CGFloat buttonW = BUTTON_WIDTH;
    CGFloat buttonY = BUTTON_Y;
    CGFloat buttonX = kWidth/3;
    
    self.qyParm_cameraBtn.frame = CGRectMake(0 , buttonY, buttonX, buttonH);

    self.qyParm_photoButton.frame = CGRectMake(buttonX, buttonY, buttonX, buttonH);
   
    [self.qyParm_cameraBtn mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kMargin16);
        make.top.offset(BUTTON_Y);
        make.height.offset(kScaleWidth(40));
    }];
    [self.qyParm_photoButton mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_cameraBtn);
        make.left.equalTo(self.qyParm_cameraBtn.mas_right).offset(kMargin16);
    }];
    
    
    
    
}

- (void)defaultLayout
{
    CGFloat faceWH = kScaleWidth(36);

    
    CGFloat inputTextViewH = TTextView_TextView_Height_Min;
    CGFloat inputTextViewX = kMargin16;
    CGFloat inputTextViewY = TTextView_Margin;
    CGFloat inputTextViewW = self.width - inputTextViewX * 2;
    _qyParm_inputTextView.frame = CGRectMake(inputTextViewX, inputTextViewY, inputTextViewW - faceWH, inputTextViewH);
    _qyParm_recordButton.frame = CGRectMake(inputTextViewX, inputTextViewY, inputTextViewW, inputTextViewH);
    
    CGFloat faceY = TTextView_Margin + (inputTextViewH - faceWH)*0.5;
    
    _qyParm_faceButton.frame = CGRectMake(kWidth - faceWH - kMargin16, faceY, faceWH, faceWH);
    

    NSArray *buttons = @[self.qyParm_micButton,self.qyParm_callButton,self.qyParm_cameraBtn,self.qyParm_photoButton,self.qyParm_giftButton];
    
    [buttons mas_distributeViewsAlongAxis:(MASAxisTypeHorizontal) withFixedItemLength:kScaleWidth(40) leadSpacing:kMargin16 tailSpacing:kMargin16];
    
    [buttons mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(BUTTON_Y);
        make.height.offset(kScaleWidth(40));
    }];
    
    
    [self.qyParm_keyboardButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.qyParm_micButton);
    }];
    
}

- (void)qyFunc_layoutButton:(CGFloat)height {
    
    CGRect frame = self.frame;
    CGFloat offset = height - frame.size.height;
    frame.size.height = height;
    self.frame = frame;
    

    CGFloat originY = frame.size.height - BUTTON_HEIGHT;
    
    CGRect voiceFrame = _qyParm_micButton.frame;
    voiceFrame.origin.y = originY;
    _qyParm_micButton.frame = voiceFrame;
    
    CGRect keyboardFrame = _qyParm_keyboardButton.frame;
    keyboardFrame.origin.y = originY;
    _qyParm_keyboardButton.frame = keyboardFrame;
    
    CGRect hiFrame = _qyParm_callButton.frame;
    hiFrame.origin.y = originY;
    _qyParm_callButton.frame = hiFrame;
    
    CGRect photoFrame = _qyParm_photoButton.frame;
    photoFrame.origin.y = originY;
    _qyParm_photoButton.frame = photoFrame;
    
    
    CGRect videoFrame = _qyParm_videoButton.frame;
    videoFrame.origin.y = originY;
    _qyParm_videoButton.frame = videoFrame;
    
    CGRect faceFrame = _qyParm_cameraBtn.frame;
    faceFrame.origin.y = originY;
    _qyParm_cameraBtn.frame = faceFrame;
    
    CGRect giftFrame = _qyParm_giftButton.frame;
    giftFrame.origin.y = originY;
    _qyParm_giftButton.frame = giftFrame;
    
    CGRect moreFrame = _qyParm_moreButton.frame;
    moreFrame.origin.y = originY;
    _qyParm_moreButton.frame = moreFrame;

    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textView:didChangeInputHeight:)]){
        [_delegate qyFunc_textView:self didChangeInputHeight:offset];
    }
}

- (void)customLayout
{
}

- (BOOL)isSend {
    BOOL qyParm_isVip = ![[QYCLA_UserDefaults qyFunc_getUserModel].multi_media_flg isEqualToString:@"N"];




    if (!qyParm_isVip) [Toast showTipsViewWithString:@"提升你的等级后，才能发送多媒体消息哦~"];
    return qyParm_isVip;
}

- (void)voiceUpInside:(UIButton *)sender
{
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }
    
    _qyParm_recordButton.hidden = NO;
    _qyParm_inputTextView.hidden = YES;
    _qyParm_micButton.hidden = YES;
    _qyParm_keyboardButton.hidden = NO;
    _qyParm_faceButton.hidden = YES;
    [_qyParm_inputTextView resignFirstResponder];
    [self qyFunc_layoutButton:TTextView_Height];
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textViewDidTouchVoice:)]){
        [_delegate qyFunc_textViewDidTouchVoice:self];
    }
}

- (void)keyboardUpInside:(UIButton *)sender
{
    _qyParm_micButton.hidden = NO;
    _qyParm_keyboardButton.hidden = YES;
    _qyParm_recordButton.hidden = YES;
    _qyParm_inputTextView.hidden = NO;
    _qyParm_faceButton.hidden = false;
    [self qyFunc_layoutButton:_qyParm_inputTextView.frame.size.height + 2 * TTextView_Margin + 49];
    [_qyParm_inputTextView becomeFirstResponder];
    
}

- (void)callAction:(UIButton *) sender {
    
    if (![self isSend]) return;
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textViewDidCallVoice)]){
        [_delegate qyFunc_textViewDidCallVoice];
    }
    
}



- (void)photoUpInside:(UIButton *)sender {
    if (![self isSend]) return;
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textViewDidTouchPhoto:)]){
        [_delegate qyFunc_textViewDidTouchPhoto:self];
    }
}

- (void)videoUpInside:(UIButton *)sender {
    if (![self isSend]) return;
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textViewDidTouchVideo:)]){
        [_delegate qyFunc_textViewDidTouchVideo:self];
    }
}

- (void)giftUpInside:(UIButton *)sender {
    
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textViewDidTouchGift:)]){
        [_delegate qyFunc_textViewDidTouchGift:self];
    }
}

- (void)faceUpInside:(UIButton *)sender
{
    sender.selected = !sender.selected;
    
    if (!sender.selected) {
        [_qyParm_inputTextView becomeFirstResponder];
        return;
    }
    
    _qyParm_micButton.hidden = NO;
    _qyParm_keyboardButton.hidden = YES;
    _qyParm_recordButton.hidden = YES;
    _qyParm_inputTextView.hidden = NO;
    
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textViewDidTouchFace:)]){
        [_delegate qyFunc_textViewDidTouchFace:self];
    }
}

- (void)moreUpInside:(UIButton *)sender
{
    _qyParm_micButton.hidden = NO;
    _qyParm_keyboardButton.hidden = YES;
    _qyParm_recordButton.hidden = YES;
    _qyParm_inputTextView.hidden = NO;
    
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textViewDidTouchMore:)]){
        [_delegate qyFunc_textViewDidTouchMore:self];
    }
}

- (void)taskPhoto:(UIButton *)sender {
    if (![self isSend]) return;
    sender.selected = sender.selected;
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textViewDidTaskPhoto)]){
        [_delegate qyFunc_textViewDidTaskPhoto];
    }
}

- (void)talkDown:(UIButton *)sender {

    _qyParm_recordButton.backgroundColor = [UIColor lightGrayColor];
    [_qyParm_recordButton setTitle:@"松开结束" forState:UIControlStateNormal];
    
    NSString *qyParm_audioLocalPath = [QYCLA_CZHFileManager czh_filePath];
    self.qyParm_audioLocalPath = qyParm_audioLocalPath;
    
    [[QYCLA_CZHRecordTool shareInstance] czh_beginRecordWithRecordPath:qyParm_audioLocalPath];
    
    [[QYCLA_CZHRecordVoiceHUD shareInstance] czh_showHUDWithType:CZHRecordVoiceHUDTypeBeginRecord];
    
}

- (void)talkUpInside:(UIButton *)sender {
    _qyParm_recordButton.backgroundColor = kWhiteColor;
    [_qyParm_recordButton setTitle:@"按住说话" forState:UIControlStateNormal];
    
    [[QYCLA_CZHRecordVoiceHUD shareInstance] czh_showHUDWithType:CZHRecordVoiceHUDTypeEndRecord];
    
    [[QYCLA_CZHRecordTool shareInstance] czh_endRecord];
    
    NSString *amrFilePath = [QYCLA_CZHFileManager czh_convertWavtoAMRWithVoiceFilePath:self.qyParm_audioLocalPath];
    
    
    NSInteger duration = [QYCLA_CZHAvRelationTool czh_getLocalAvTimeWithLocalPath:amrFilePath];
    
    if (duration < 1) {
        [QYCLA_CZHFileManager czh_removeFile:amrFilePath];
        return;
    }
    
    if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textView:didSendVoice:)]){
        [_delegate qyFunc_textView:self didSendVoice:amrFilePath];
    }
    
}

- (void)talkCancel:(UIButton *)sender
{
    
    _qyParm_recordButton.backgroundColor = kWhiteColor;
    [_qyParm_recordButton setTitle:@"按住说话" forState:UIControlStateNormal];
    
    [[QYCLA_CZHRecordVoiceHUD shareInstance] czh_showHUDWithType:CZHRecordVoiceHUDTypeEndRecord];
    [[QYCLA_CZHRecordTool shareInstance] czh_endRecord];
    [[QYCLA_CZHRecordTool shareInstance] czh_deleteRecord];
    
    
}

- (void)talkExit:(UIButton *)sender
{
    [[QYCLA_CZHRecordVoiceHUD shareInstance] czh_showHUDWithType:CZHRecordVoiceHUDTypeReleaseToCancle];
    [_qyParm_recordButton setTitle:@"上拉取消" forState:UIControlStateNormal];
}

- (void)talkEnter:(UIButton *)sender
{
    [[QYCLA_CZHRecordVoiceHUD shareInstance] czh_showHUDWithType:CZHRecordVoiceHUDTypeRecording];
    [_qyParm_recordButton setTitle:@"松开结束" forState:UIControlStateNormal];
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

- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text
{
    if([text isEqualToString:@"\n"]){




        if(_delegate && [_delegate respondsToSelector:@selector(qyFunc_textView:didSendMessage:)]){
            if(![textView.text isEqualToString:@""]){


                if (textView.text.length > 300) {
                    [Toast showTipsViewWithString:@"您已经超出300字~"];
                } else {
                    [_delegate qyFunc_textView:self didSendMessage:textView.text];
                    [self qyFunc_clearInput];
                }
                
            }
        }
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
                } else if (c == ']') {
                    [self textViewDidChange:_qyParm_inputTextView];
                    return YES;
                }
            }
        } else{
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





- (void)layoutAndAnimateTextView:(QYCLA_ResponderTextView *)textView {
    CGSize size = [textView.text qyFunc_sizeWithFont:kGlobelRegularFont(14) maxW:textView.width - kScaleWidth(30)];
    
    CGFloat qyParm_contentH = MAX(MIN(size.height, TTextView_TextView_Height_Max), TTextView_TextView_Height_Min);
    
    [UIView animateWithDuration:0.3 animations:^{
        self.qyParm_inputTextView.height = qyParm_contentH;
    }];
    
    [self qyFunc_layoutButton:self.qyParm_inputTextView.height + 2 * TTextView_Margin + 49];
}


- (void)dealloc {
    
    kLog(@"---%@销毁了", self);
    [self removeObserverBlocks];
}

- (void)qyFunc_deallocView {
    if (self.qyParm_hiTimer) {
        [self.qyParm_hiTimer invalidate];
        self.qyParm_hiTimer = nil;
    }
}



@end

 








