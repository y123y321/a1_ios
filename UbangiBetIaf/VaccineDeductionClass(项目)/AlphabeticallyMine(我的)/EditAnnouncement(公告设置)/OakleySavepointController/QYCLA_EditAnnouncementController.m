#define TITLE_MAX_COUNT  12
#import "QYCLA_EditAnnouncementController.h"
#import "QYCLA_PlaceholderTextView.h"

@interface QYCLA_EditAnnouncementController ()<UITextFieldDelegate>

@property (nonatomic, weak) UITextField *qyParm_titleTF;
@property (nonatomic, weak) UILabel *qyParm_leftLabel;
@property (nonatomic, weak) QYCLA_PlaceholderTextView *qyParm_contentTV;

@end

@implementation QYCLA_EditAnnouncementController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"公告设置";
    self.view.backgroundColor = kBackgroundColor;

    [self qyFunc_setNavigationBar];
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setData];
    
}

- (void)qyFunc_setNavigationBar {
    
    
    UIBarButtonItem *backItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(back) resourceImage:[UIImage backNavBlackStr]];;

    self.gk_navLeftBarButtonItem = backItem;
    
    UIBarButtonItem *saveItem = [UIBarButtonItem qyFunc_itemWithTarget:self action:@selector(qyFunc_save) titleColor:kTitleColor222 titleFont:kGlobelRegularFont(14) title:@"保存"];
    self.gk_navRightBarButtonItem = saveItem;
    
}

- (void)qyFunc_setUpView {
    
    UITextField *qyParm_titleTF = [[UITextField alloc] init];
    qyParm_titleTF.backgroundColor = kColor(0xffffff);
    qyParm_titleTF.delegate = self;
   [qyParm_titleTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    qyParm_titleTF.textColor = kTitleColor222;
    qyParm_titleTF.font = kGlobelMediumFont(12);
    qyParm_titleTF.returnKeyType = UIReturnKeyDone;
    [self.view addSubview:qyParm_titleTF];
    self.qyParm_titleTF = qyParm_titleTF;
    self.qyParm_titleTF.attributedPlaceholder = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kTitleColor999} text:@"请输入公告标题"];
    
    UIView *leftView = [[UIView alloc] init];
    leftView.width = kScaleWidth(11) + DEFAULT_LEFT_INSET;
    qyParm_titleTF.leftView = leftView;
    qyParm_titleTF.leftViewMode = UITextFieldViewModeAlways;
    
    
    UILabel *qyParm_leftLabel = [[UILabel alloc] init];
    qyParm_leftLabel.text = [NSString stringWithFormat:kHMD("0/%d"), TITLE_MAX_COUNT];

    qyParm_leftLabel.textAlignment = NSTextAlignmentRight;
    qyParm_leftLabel.textColor = kTitleColor222;
    qyParm_leftLabel.font = kGlobelRegularFont(10);
    [self.view addSubview:qyParm_leftLabel];
    self.qyParm_leftLabel = qyParm_leftLabel;
    
    QYCLA_PlaceholderTextView *qyParm_contentTV = [[QYCLA_PlaceholderTextView alloc] init];
    qyParm_contentTV.textContainerInset = UIEdgeInsetsMake(kScaleWidth(16), kScaleWidth(11), 0, 0);
    qyParm_contentTV.backgroundColor = kColor(0xffffff);
    qyParm_contentTV.placeholder = @"请输入公告内容";
    qyParm_contentTV.qyParm_placeholderColor = kTitleColor999;
    qyParm_contentTV.maxNumberOfWords = 10000000;
    qyParm_contentTV.font = kGlobelRegularFont(12);
    qyParm_contentTV.textColor = kTitleColor222;
    qyParm_contentTV.returnKeyType = UIReturnKeyDone;
    [self.view addSubview:qyParm_contentTV];
    self.qyParm_contentTV = qyParm_contentTV;
    
}

- (void)qyFunc_setData {
    
    self.qyParm_titleTF.text = self.qyParm_baseModel.room_notice_title;
    self.qyParm_contentTV.text = self.qyParm_baseModel.room_notice_word;
    
    self.qyParm_leftLabel.text = [NSString stringWithFormat:kHMD("%ld/%d"), self.qyParm_titleTF.text.length, TITLE_MAX_COUNT];

    
}

- (void)back {
    
    [self dismissViewControllerAnimated:YES completion:nil];
    
}

- (void)qyFunc_save {
    

    if (!self.qyParm_titleTF.text.isNotBlank) {
        [Toast showTipsViewWithString:@"请输入公告标题"];
        return;
    }
    
    if (!self.qyParm_contentTV.text.isNotBlank) {
        [Toast showTipsViewWithString:@"请输入公告内容"];
        return;
    }
    
    if ([self.qyParm_titleTF.text isEqualToString:self.qyParm_baseModel.room_notice_title] && [self.qyParm_contentTV.text isEqualToString:self.qyParm_baseModel.room_notice_word]) {
        [self back];
        return;
    }
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = self.qyParm_baseModel.room_id;



    parameters[kHMD("notice_title")] = self.qyParm_titleTF.text;

    parameters[kHMD("notice_word")] = self.qyParm_contentTV.text;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/setNotice") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        
        NSMutableDictionary *data = [NSMutableDictionary dictionary];
        data[@"room_id"] = self.qyParm_baseModel.room_id;



        data[kHMD("room_notice_title")] = self.qyParm_titleTF.text;

        data[kHMD("room_notice_word")] = self.qyParm_contentTV.text;

        
        
        [[NSNotificationCenter defaultCenter] postNotificationName:qyParm_MCOUpdateNoticeSuccessNotification object:data];
        
        [self back];
        
        NSString *message = [responseObject valueForKey:@"m"];




        
        [Toast showTipsViewWithString:message];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    } showLoading:YES];
}

- (void)textFieldDidChange:(UITextField *)textFiled {
    
    UITextRange *selectedRange = [textFiled markedTextRange];
    UITextPosition *pos = [textFiled positionFromPosition:selectedRange.start offset:0];
    if (selectedRange && pos) {
        return;
    }
    NSString  *nsTextContent = textFiled.text;
    NSInteger existTextNum = nsTextContent.length;
    
    self.qyParm_leftLabel.text = [NSString stringWithFormat:kHMD("%ld/%d"), (long)existTextNum, TITLE_MAX_COUNT];

    if (existTextNum >= TITLE_MAX_COUNT){
        
        
        NSString *s = [nsTextContent substringToIndex:TITLE_MAX_COUNT];
        
        
        [Toast showTipsViewWithString:@"亲,已达到最大字数限制了哟!"];
        
        [textFiled setText:s];
        
         self.qyParm_leftLabel.text = [NSString stringWithFormat:kHMD("%ld/%d"), (long)textFiled.text.length, TITLE_MAX_COUNT];

        
    }
}

- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    
    if ([string isEqualToString:@"\n"]){




        [self.view endEditing:YES];
        return NO;
    }
 
    UITextRange *selectedRange = [textField markedTextRange];
    UITextPosition *pos = [textField positionFromPosition:selectedRange.start offset:0];
    if (selectedRange && pos) {
        NSInteger startOffset = [textField offsetFromPosition:textField.beginningOfDocument toPosition:selectedRange.start];
        NSInteger endOffset = [textField offsetFromPosition:textField.beginningOfDocument toPosition:selectedRange.end];
        NSRange offsetRange =NSMakeRange(startOffset, endOffset - startOffset);
        if (offsetRange.location <TITLE_MAX_COUNT) {
            return YES;
        }else{
            return NO;
        }
    }
    NSString *comcatstr = [textField.text stringByReplacingCharactersInRange:range withString:string];
    NSInteger caninputlen = TITLE_MAX_COUNT - comcatstr.length;
    if (caninputlen >=0){
        return YES;
    }else{
        NSInteger len = string.length + caninputlen;
        NSRange rg = {0,MAX(len,0)};
        if (rg.length >0){
            NSString *s =@"";




            BOOL qyParm_asc = [string canBeConvertedToEncoding:NSASCIIStringEncoding];
            if (qyParm_asc) {
                s = [string substringWithRange:rg];
            }else{
                __block NSInteger idx =0;
                __block NSString  *trimString =@"";



                [string enumerateSubstringsInRange:NSMakeRange(0, [string length])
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
            
            [textField setText:[textField.text stringByReplacingCharactersInRange:range withString:s]];
            
            self.qyParm_leftLabel.text = [NSString stringWithFormat:kHMD("%ld/%d"), (long)textField.text.length, TITLE_MAX_COUNT];

            
        }
        return NO;
    }
    
}



- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    CGFloat titleTFX = 0;
    CGFloat titleTFY = kNavigationBarHeight;
    CGFloat titleTFW = self.view.width - titleTFX;
    CGFloat titleTFH = kScaleWidth(40);
    self.qyParm_titleTF.frame = CGRectMake(titleTFX, titleTFY, titleTFW, titleTFH);
    
    
    CGFloat leftLabelW = kScaleWidth(50);
    CGFloat leftLabelX = self.view.width - kScaleWidth(11) - DEFAULT_LEFT_INSET - leftLabelW;
    CGFloat leftLabelY = titleTFY;
    CGFloat leftLabelH = titleTFH;
    self.qyParm_leftLabel.frame = CGRectMake(leftLabelX, leftLabelY, leftLabelW, leftLabelH);
    
    CGFloat contentTVX = 0;
    CGFloat contentTVY = self.qyParm_titleTF.bottom + 0.5;
    CGFloat contentTVW = self.view.width;
    CGFloat contentTVH = kScaleWidth(290);
    self.qyParm_contentTV.frame = CGRectMake(contentTVX, contentTVY, contentTVW, contentTVH);
}

@end

 








