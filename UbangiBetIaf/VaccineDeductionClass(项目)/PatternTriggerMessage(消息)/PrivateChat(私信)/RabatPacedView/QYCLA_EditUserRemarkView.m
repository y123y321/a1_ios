
#import "QYCLA_EditUserRemarkView.h"
#import "WHC_AutoLayout.h"

@implementation QYCLA_EditUserRemarkView


- (instancetype)init
{
    self = [super init];
    if (self) {
        self.qyParm_titleLab.text = @"设置备注";
        self.qyParm_signatureTV.placeholder = @"输入备注";
        self.qyParm_signatureTV.maxNumberOfWords = 8;
        [self.qyParm_saveBtn setTitle:@"保存" forState:UIControlStateNormal];
        
        UILabel *lab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14)];
        lab2.text = @"修改备注后，所有昵称展示为备注";
        [self addSubview:lab2];
        lab2.whc_CenterX(0).whc_TopSpaceToView(4, self.qyParm_titleLab);
        self.qyParm_signatureTV.whc_Height(kScaleWidth(118)).whc_TopSpaceToView(kMargin16, lab2);
        self.qyParm_signatureTV.textContainerInset = UIEdgeInsetsMake(16, 16, 10, 16);

    }
    return self;
}

- (void)setUser_name:(NSString *)user_name{
    _user_name = user_name;
    self.qyParm_signatureTV.placeholder = user_name;
}

- (void)touchSave {
        
    MJWeakSelf
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[kHMD("to_user_id")] = self.user_id;

    parameters[kHMD("remark")] = self.qyParm_signatureTV.text;

    [QYCLA_CommonRequestManager qyFunc_SetUserRemarkWithParameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        if (weakSelf.qyParm_clickSure) {
            weakSelf.qyParm_clickSure(weakSelf.qyParm_signatureTV.text);
        }
        [QYCLA_YZEGlobalTool qyFunc_closeLee];
        [Toast showTipsViewWithString:@"设置成功"];
    }];
}

@end
