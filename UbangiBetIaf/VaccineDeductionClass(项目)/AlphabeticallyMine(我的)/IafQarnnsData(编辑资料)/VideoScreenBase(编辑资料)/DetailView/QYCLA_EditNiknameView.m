
#import "QYCLA_EditNiknameView.h"
#import <LEEAlert.h>

@implementation QYCLA_EditNiknameView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.qyParm_titleLab.text = @"昵称";
        self.qyParm_signatureTV.placeholder = @"取一个响亮的名字吧～";
        self.qyParm_signatureTV.maxNumberOfWords = 8;
        [self.qyParm_saveBtn setTitle:@"保存" forState:UIControlStateNormal];
        self.qyParm_signatureTV.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_nickname;
    }
    return self;
}

- (void)touchSave {
//    [self.qyParm_signatureTV resignFirstResponder];
    
    
    if (self.qyParm_signatureTV.text.length <= 0 || [self.qyParm_signatureTV.text isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_nickname]) {
    } else {
        if (self.qyParm_clickSure) {
            self.qyParm_clickSure(self.qyParm_signatureTV.text);
        }
        [LEEAlert closeWithCompletionBlock:nil];

    }
}

@end
