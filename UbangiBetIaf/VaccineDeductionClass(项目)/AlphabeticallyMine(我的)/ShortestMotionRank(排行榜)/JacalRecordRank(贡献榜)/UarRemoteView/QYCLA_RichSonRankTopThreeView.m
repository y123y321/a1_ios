
#import "QYCLA_RichSonRankTopThreeView.h"

@interface QYCLA_RichSonRankTopThreeView ()
@property (nonatomic, strong) QYCLA_RichSonRankTopThreeLayout *qyParm_richLayout;
@end

@implementation QYCLA_RichSonRankTopThreeView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    self.qyParm_typeImageView.image = kLitCoinImage;
    
}

- (void)qyFunc_setViewDataWithLayout:(QYCLA_SonRankTopThreeLayout *)layout {
    self.qyParm_richLayout = (QYCLA_RichSonRankTopThreeLayout *)layout;
    [super qyFunc_setViewDataWithLayout:layout];
    self.qyParm_rankLabel.text = self.qyParm_richLayout.qyParm_rich;
}

- (void)layoutSubviews {
    [super layoutSubviews];
}


@end
