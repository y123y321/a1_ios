
#define SEARCH_TEXTFIELD_HEIGHT  kScaleWidth(30)

#import "QYCLA_VoiceRoomAddView.h"

@interface QYCLA_VoiceRoomAddView ()<UITextFieldDelegate>
@property (nonatomic, weak) UITextField *qyParm_searchTF;
@property (nonatomic, weak) UIButton *qyParm_cancelButton;

@end

@implementation QYCLA_VoiceRoomAddView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UITextField *qyParm_searchTF = [[UITextField alloc] init];
    qyParm_searchTF.textColor = kColor(0xFFFFFF);
    qyParm_searchTF.delegate = self;
    qyParm_searchTF.font = kGlobelMediumFont(14);
    qyParm_searchTF.backgroundColor = kRGBColor(0xffffff, 0.2);
    qyParm_searchTF.leftViewMode = UITextFieldViewModeAlways;
    qyParm_searchTF.returnKeyType = UIReturnKeyDone;
    [qyParm_searchTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    [self addSubview:qyParm_searchTF];
    self.qyParm_searchTF = qyParm_searchTF;
    
    UIView *leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(39), SEARCH_TEXTFIELD_HEIGHT)];
    qyParm_searchTF.leftView = leftView;
    
    CGFloat searchImageViewW = kScaleWidth(13);
    CGFloat searchImageViewH = kScaleWidth(13);
    CGFloat searchImageViewX = kScaleWidth(10);
    CGFloat searchImageViewY = (SEARCH_TEXTFIELD_HEIGHT - searchImageViewH) * 0.5;
    CGRect searchImageViewF = CGRectMake(searchImageViewX, searchImageViewY, searchImageViewW, searchImageViewH);
    UIImageView *searchImageView = [[UIImageView alloc] init];
    searchImageView.frame = searchImageViewF;
    searchImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_room_search")];

    [leftView addSubview:searchImageView];
    
    
    qyParm_searchTF.attributedPlaceholder = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kColor(0xFFFFFF)} text:@"输入用户昵称或ID"];
    
    
    UIButton *qyParm_cancelButton = [[UIButton alloc] init];
    [qyParm_cancelButton setTitle:@"取消" forState:UIControlStateNormal];
    [qyParm_cancelButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_cancelButton.titleLabel.font = kGlobelMediumFont(12);
    [qyParm_cancelButton addTarget:self action:@selector(qyFunc_cancel) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_cancelButton];
    self.qyParm_cancelButton = qyParm_cancelButton;
    
}


- (void)qyFunc_cancel {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_didTouchToPopWithAddView:)]) {
        [self.delegate qyFunc_didTouchToPopWithAddView:self];
    }
    
}

- (void)textFieldDidChange:(UITextField *)textField {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_addViewTextDidChangeWithString:)]) {
        [self.delegate qyFunc_addViewTextDidChangeWithString:textField.text];
    }
    
}


- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    
    if([string isEqualToString:@"\n"]){




        [textField resignFirstResponder];
        return NO;
    } else if ([string isEqualToString:@""]) {




        [self textFieldDidChange:textField];
        return YES;
    } else {
        return YES;
    }
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat cancelButtonW = [self.qyParm_cancelButton.titleLabel.text qyFunc_sizeWithFont:self.qyParm_cancelButton.titleLabel.font].width + kScaleWidth(30);
    CGFloat cancelButtonX = self.width - cancelButtonW;
    CGFloat cancelButtonH = SEARCH_TEXTFIELD_HEIGHT;
    CGFloat cancelButtonY = (self.height - cancelButtonH) * 0.5;
    self.qyParm_cancelButton.frame = CGRectMake(cancelButtonX, cancelButtonY, cancelButtonW, cancelButtonH);
    
    CGFloat searchTFX = kScaleWidth(15);
    CGFloat searchTFY = cancelButtonY;
    CGFloat searchTFW = self.qyParm_cancelButton.left - searchTFX;
    CGFloat searchTFH = cancelButtonH;
    self.qyParm_searchTF.frame = CGRectMake(searchTFX, searchTFY, searchTFW, searchTFH);
    [self.qyParm_searchTF qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_searchTF.height * 0.5];
    
}

@end
