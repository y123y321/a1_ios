
#import "QYCLA_XZMyUserPreView.h"
#import "QYCLA_MyDecorationDetailModel.h"
@implementation QYCLA_XZMyUserPreView


- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model withCategory:(NSString *)category {
    [super qyFunc_previewWithModel:model withCategory:category];
    
    self.model = model;
    [self.qyParm_operationButton setTitle:@"立即设置" forState:UIControlStateNormal];
    [self.qyParm_operationButton setImage:[UIImage new] forState:(UIControlStateNormal)];
    
}

- (void)qyFunc_operation {
    NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
    parametes[kHMD("user_profile_effects")] = self.model.ornament_id;

    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parametes qySucHandler:^{
        [self qyFunc_hideView];
        if (self.qyParm_oprationHandler) {
            self.qyParm_oprationHandler();
        }
    }];
}


@end
