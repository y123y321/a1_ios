
#import "QYCLA_MyTitleIdHeaderView.h"
#import "WHC_AutoLayout.h"

@implementation QYCLA_MyTitleIdHeaderView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    [self qyFunc_setTitle:@"我的头衔"];
    QYCLA_BUserBoxImageView *qyParm_decorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_decorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.containerView addSubview:qyParm_decorationImageView];
    self.qyParm_decorationImageView = qyParm_decorationImageView;
    
    CGFloat avatarImageViewW = kScaleWidth(65);
    qyParm_decorationImageView.whc_Center(0, 0);
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_MyDecorationBaseModel *)model{
    if (model.ornament_id.isNotBlank && ![model.ornament_id isEqualToString:@"0"]) {




        self.qyParm_decorationImageView.hidden = NO;
        [self.qyParm_decorationImageView qyFunc_setImageWithUrl:model.ornament_source];

    }  else {
        self.qyParm_decorationImageView.hidden = YES;
    }
}

@end
