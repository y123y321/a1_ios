
#import "QYCLA_MyTitlePreviewBaseView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_DecorationBaseModel.h"

@implementation QYCLA_MyTitlePreviewBaseView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    QYCLA_BUserBoxImageView *qyParm_decorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_decorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.containerView addSubview:qyParm_decorationImageView];
    self.qyParm_decorationImageView = qyParm_decorationImageView;
    
    CGFloat avatarImageViewW = kScaleWidth(110);
    qyParm_decorationImageView.whc_Center(0, 0);
    [self.qyParm_operationButton setTitle:@"立即设置" forState:UIControlStateNormal];

}

- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model {
    [super qyFunc_previewWithModel:model];
    
    [self.qyParm_decorationImageView qyFunc_setImageWithUrl:model.ornament_source];
  


}

- (void)qyFunc_operation {
    NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
    parametes[kHMD("user_title_id")] = self.model.ornament_id;

    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parametes qySucHandler:^{
        [self qyFunc_hideView];
        if (self.qyParm_oprationHandler) {
            self.qyParm_oprationHandler();
        }
    }];
}

@end
