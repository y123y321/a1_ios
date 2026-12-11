
#import "QYCLA_SayhiAddContentView.h"

@implementation QYCLA_SayhiAddContentView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.qyParm_titleLab.text = @"添加文字";
        self.qyParm_signatureTV.placeholder = @"请添加一段让用户感觉真实的聊天内容哦~";
        [self.qyParm_saveBtn setTitle:@"确定" forState:UIControlStateNormal];
    }
    return self;
}


@end
