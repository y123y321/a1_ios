
#define MAX_TEXT_COUNT 150

#import "QYCLA_VoiceRoomSetWelcomeView.h"
#import "QYCLA_PlaceholderTextView.h"

@interface QYCLA_VoiceRoomSetWelcomeView ()<UITextViewDelegate>

@property (nonatomic, strong) QYCLA_VoiceRoomBaseModel *qyParm_baseModel;
@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UIButton *qyParm_closeButton;
@property (nonatomic, weak) UIView *contentView;
@property (nonatomic, weak) UITextView *qyParm_contentTV;
@property (nonatomic, weak) UIButton *qyParm_completeButton;


@end

@implementation QYCLA_VoiceRoomSetWelcomeView

- (instancetype)initWithFrame:(CGRect)frame qyParm_baseModel:(nonnull QYCLA_VoiceRoomBaseModel *)qyParm_baseModel{
    
    if (self = [super initWithFrame:frame]) {
        
        self.qyParm_baseModel = qyParm_baseModel;
        
        [self eiliao_setUpView];
        
        [self qyFunc_showView];
        
        [self qyFunc_addObserver];
        
    }
    return self;
}

- (void)qyFunc_addObserver {
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillChangeFrame:) name:UIKeyboardWillChangeFrameNotification object:nil];
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    
}

- (void)keyboardWillChangeFrame:(NSNotification *)notification {
    
    CGRect keyboardFrame = [notification.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    CGFloat duration = [notification.userInfo[UIKeyboardAnimationDurationUserInfoKey] floatValue];
    
    CGFloat qyParm_keyboardY = keyboardFrame.origin.y;
    
    
    [UIView animateWithDuration:duration animations:^{
        
        if (qyParm_keyboardY == kHeight) {
            self.containerView.centerY = self.centerY;
            
        } else {
            self.containerView.bottom = qyParm_keyboardY;
        }
    }];
    
}


- (void)eiliao_setUpView {
    
    CGFloat containerViewW = kScaleWidth(300);
    CGFloat containerViewH = kScaleWidth(330);
    CGFloat containerViewX = (self.width - containerViewW) * 0.5;
    CGFloat containerViewY = (self.height - containerViewH) * 0.5;
    CGRect containerViewF = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    UIView *containerView = [[UIView alloc] init];
    containerView.frame = containerViewF;
    [self addSubview:containerView];
    self.containerView = containerView;
    [self.containerView qyFunc_cornerWithRectCorner:^(YZERectCorner * _Nonnull rectCorner) {
        rectCorner.radius = YZERectSameCornerRadiusMake(kScaleWidth(8));
        rectCorner.fillColor = kColor(0xffffff);
    }];
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"设置房间欢迎语";
    titleLabel.textColor = kTitleColor222;
    titleLabel.font = kGlobelMediumFont(17);
    titleLabel.textAlignment = NSTextAlignmentCenter;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    
    UIButton *qyParm_closeButton = [[UIButton alloc] init];
    [qyParm_closeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("room_close_button")] forState:UIControlStateNormal];

    [qyParm_closeButton addTarget:self action:@selector(qyFunc_hideView) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_closeButton];
    self.qyParm_closeButton = qyParm_closeButton;
    
    UIView *contentView = [[UIView alloc] init];
    contentView.layer.borderColor = kColor(0XF0F0F0).CGColor;
    contentView.layer.masksToBounds = YES;
    contentView.layer.borderWidth = 1;
    [containerView addSubview:contentView];
    self.contentView = contentView;
    
    
    UITextView *qyParm_contentTV = [[UITextView alloc] init];
    qyParm_contentTV.delegate = self;
    qyParm_contentTV.backgroundColor = kColor(0xffffff);
    qyParm_contentTV.font = kGlobelRegularFont(14);
    qyParm_contentTV.textColor = kTitleColor666;
    qyParm_contentTV.returnKeyType = UIReturnKeyDone;
    qyParm_contentTV.text = self.qyParm_baseModel.room_welcome_word;
    [contentView addSubview:qyParm_contentTV];
    self.qyParm_contentTV = qyParm_contentTV;
    
    UIButton *qyParm_completeButton = [[UIButton alloc] init];
    [qyParm_completeButton setTitle:@"完成" forState:UIControlStateNormal];
    [qyParm_completeButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_completeButton.backgroundColor = kThemeColor;
    qyParm_completeButton.titleLabel.font = kGlobelRegularFont(14);
    [qyParm_completeButton addTarget:self action:@selector(qyFunc_complete) forControlEvents:UIControlEventTouchUpInside];
    [containerView addSubview:qyParm_completeButton];
    self.qyParm_completeButton = qyParm_completeButton;
}

- (void)qyFunc_complete {
    

    
    if (!self.qyParm_contentTV.text.isNotBlank) {
        [self.qyParm_contentTV becomeFirstResponder];
        [Toast showTipsViewWithString:@"请设置欢迎语"];
        return;
    }
    [self.qyParm_contentTV resignFirstResponder];
    
    if ([self.qyParm_contentTV.text isEqualToString:self.qyParm_baseModel.room_welcome_word]) {
        [self qyFunc_hideView];
        return;
    }
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    parameters[kHMD("welcome_word")] = self.qyParm_contentTV.text;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setWelcome") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        
        self.qyParm_baseModel.room_welcome_word = self.qyParm_contentTV.text;
        
        [self qyFunc_hideView];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    
}


- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text{

    if ([[textView textInputMode] primaryLanguage]==nil||[[[textView textInputMode] primaryLanguage]isEqualToString:kHMD("emoji")]) {


        return NO;
    }
    UITextRange *selectedRange = [textView markedTextRange];
    UITextPosition *pos = [textView positionFromPosition:selectedRange.start offset:0];
    if (selectedRange && pos) {
        NSInteger startOffset = [textView offsetFromPosition:textView.beginningOfDocument toPosition:selectedRange.start];
        NSInteger endOffset = [textView offsetFromPosition:textView.beginningOfDocument toPosition:selectedRange.end];
        NSRange offsetRange =NSMakeRange(startOffset, endOffset - startOffset);
        if (offsetRange.location <MAX_TEXT_COUNT) {
            return YES;
        }else{
            return NO;
        }
    }
    NSString *comcatstr = [textView.text stringByReplacingCharactersInRange:range withString:text];
    NSInteger caninputlen = MAX_TEXT_COUNT - comcatstr.length;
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
    
    
    if (existTextNum >= MAX_TEXT_COUNT){
        
        
        NSString *s = [nsTextContent substringToIndex:MAX_TEXT_COUNT];
        
        
        [Toast showTipsViewWithString:@"亲,已达到最大字数限制了哟!"];
        
        [textView setText:s];
        
    }
    
}



- (void)qyFunc_showView {
    
    self.backgroundColor = [UIColor clearColor];
    self.containerView.alpha = 0;
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.backgroundColor = kRGBColor(0x000000, 0.3);
        self.containerView.alpha = 1;
        
    }];
    
}

- (void)qyFunc_hideView {
    
    [UIView animateWithDuration:0.3 animations:^{
        
        self.backgroundColor = [UIColor clearColor];
        self.containerView.alpha = 0;
        
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    CGFloat titleLabelW = self.containerView.width;
    CGFloat titleLabelH = kScaleWidth(19);
    CGFloat titleLabelX = (self.containerView.width - titleLabelW) * 0.5;
    CGFloat titleLabelY = kScaleWidth(19);
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat closeButtonW = kScaleWidth(37);
    CGFloat closeButtonH = kScaleWidth(37);
    CGFloat closeButtonX = self.containerView.width - closeButtonW - kScaleWidth(13);
    CGFloat closeButtonY = 0;
    self.qyParm_closeButton.frame = CGRectMake(closeButtonX, closeButtonY, closeButtonW, closeButtonH);
    
    
    CGFloat contentViewW = kScaleWidth(250);
    CGFloat contentViewH = kScaleWidth(170);
    CGFloat contentViewX = (self.containerView.width - contentViewW) * 0.5;
    CGFloat contentViewY = self.titleLabel.bottom + self.titleLabel.top;
    self.contentView.frame = CGRectMake(contentViewX, contentViewY, contentViewW, contentViewH);
   
    
    CGFloat contentTVW = kScaleWidth(225);
    CGFloat contentTVX = kScaleWidth(13);
    CGFloat contentTVY = contentTVX;
    CGFloat contentTVH = contentViewH - contentTVY * 0.5;
    self.qyParm_contentTV.frame = CGRectMake(contentTVX, contentTVY, contentTVW, contentTVH);
    
    CGFloat completeButtonH = kScaleWidth(35);
    CGFloat completeButtonX = kScaleWidth(80);
    CGFloat completeButtonY = self.containerView.height - completeButtonH - kScaleWidth(35);
    CGFloat completeButtonW = self.containerView.width - completeButtonX * 2;
    self.qyParm_completeButton.frame = CGRectMake(completeButtonX, completeButtonY, completeButtonW, completeButtonH);
    [self.qyParm_completeButton qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_completeButton.height * 0.5];
    
}


@end
