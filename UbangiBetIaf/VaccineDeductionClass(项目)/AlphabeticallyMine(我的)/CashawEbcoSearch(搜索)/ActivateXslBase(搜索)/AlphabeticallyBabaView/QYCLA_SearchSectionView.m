
#import "QYCLA_SearchSectionView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_SearchSectionView ()

@end

@implementation QYCLA_SearchSectionView

- (instancetype)init {
    
    if (self = [super init]) {
        [self yzesetUpView];
    }
    return self;
}

- (void)yzesetUpView {
    UILabel *qyParm_sectionLabel = [[UILabel alloc] init];
    qyParm_sectionLabel.font = kGlobelRegularFont(14);
    qyParm_sectionLabel.textColor = kTitleColor666;
    qyParm_sectionLabel.text = @"搜索结果";
    [self addSubview:qyParm_sectionLabel];
    self.qyParm_sectionLabel = qyParm_sectionLabel;
    qyParm_sectionLabel.whc_CenterY(0).whc_LeftSpace(kMargin16);
}



@end
