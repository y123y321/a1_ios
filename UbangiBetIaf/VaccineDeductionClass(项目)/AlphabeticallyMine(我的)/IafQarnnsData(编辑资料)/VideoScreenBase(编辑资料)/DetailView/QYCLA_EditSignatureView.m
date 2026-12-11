
#import "QYCLA_EditSignatureView.h"
#import <LEEAlert.h>

@implementation QYCLA_EditSignatureView


- (instancetype)init
{
    self = [super init];
    if (self) {
        self.qyParm_titleLab.text = @"签名";
        self.qyParm_signatureTV.placeholder = @"介绍一下自己吧~";
        self.qyParm_signatureTV.maxNumberOfWords = 50;
        [self.qyParm_saveBtn setTitle:@"保存" forState:UIControlStateNormal];
        self.qyParm_signatureTV.text = [QYCLA_UserDefaults qyFunc_getUserDetailModel].user_intro;
    }
    return self;
}

- (void)touchSave {
    if (self.qyParm_clickSure) {
        self.qyParm_clickSure(self.qyParm_signatureTV.text);
    }
    [LEEAlert closeWithCompletionBlock:nil];


}

@end
