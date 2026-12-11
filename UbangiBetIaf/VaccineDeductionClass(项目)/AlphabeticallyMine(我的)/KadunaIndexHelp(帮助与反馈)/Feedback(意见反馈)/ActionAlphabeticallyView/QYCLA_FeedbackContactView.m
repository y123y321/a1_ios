
#import "QYCLA_FeedbackContactView.h"

@interface QYCLA_FeedbackContactView ()<UITextFieldDelegate>

@end


@implementation QYCLA_FeedbackContactView

- (instancetype)init {
    
    if (self = [super init]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    
    UITextField *qyParm_contactTF = [[UITextField alloc] init];
    qyParm_contactTF.delegate = self;
    qyParm_contactTF.textColor = kTitleColor222;
    qyParm_contactTF.font = kGlobelRegularFont(14);
    qyParm_contactTF.returnKeyType = UIReturnKeyDone;
    [self addSubview:qyParm_contactTF];
    self.qyParm_contactTF = qyParm_contactTF;
    qyParm_contactTF.attributedPlaceholder = [NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSForegroundColorAttributeName : kTitleColor999} text:@"您的联系方式（请填写QQ/手机号/邮箱）"];
    
    
    UILabel *qyParm_leftLabel = [[UILabel alloc] init];
    qyParm_leftLabel.text = @"* ";




    qyParm_leftLabel.textColor = kColor(0xFF3535);
    qyParm_leftLabel.font = kGlobelRegularFont(14);
    qyParm_leftLabel.width = [@"* " qyFunc_sizeWithFont:kGlobelMediumFont(14)].width;




    qyParm_leftLabel.height = kScaleWidth(48);
    qyParm_contactTF.leftView = qyParm_leftLabel;
    qyParm_contactTF.leftViewMode = UITextFieldViewModeAlways;
}


- (BOOL)textFieldShouldReturn:(UITextField *)textField{
    return [textField resignFirstResponder];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat contactX = kMargin15;
    CGFloat contactY = 0;
    CGFloat contactW = self.width - contactX * 2;
    CGFloat contactH = self.height - contactY * 2;
    self.qyParm_contactTF.frame = CGRectMake(contactX, contactY, contactW, contactH);
    
}

@end
