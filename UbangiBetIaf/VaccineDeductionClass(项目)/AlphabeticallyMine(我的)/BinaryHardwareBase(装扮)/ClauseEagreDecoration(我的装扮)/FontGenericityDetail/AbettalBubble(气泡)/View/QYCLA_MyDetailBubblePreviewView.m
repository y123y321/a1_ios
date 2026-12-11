
#import "QYCLA_MyDetailBubblePreviewView.h"

@interface QYCLA_MyDetailBubblePreviewView ()

@end

@implementation QYCLA_MyDetailBubblePreviewView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
    [self.qyParm_operationButton setTitle:@"立即设置" forState:UIControlStateNormal];
    
}

- (void)qyFunc_operation {
    
    NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
    parametes[kHMD("user_bubble")] = self.model.ornament_id;

    
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parametes qySucHandler:^{
        
        [self qyFunc_hideView];
        
        if (self.qyParm_oprationHandler) {
            self.qyParm_oprationHandler();
        }
        
    }];
    
}

@end
