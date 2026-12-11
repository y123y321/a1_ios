
#import "QYCLA_CharmSonRankTopThreeView.h"

@interface QYCLA_CharmSonRankTopThreeView ()
@property (nonatomic, strong) QYCLA_CharmSonRankTopThreeLayout *qyParm_charmLayout;
@end

@implementation QYCLA_CharmSonRankTopThreeView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.qyParm_typeImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("rank_charm")];

    
}

- (void)qyFunc_setViewDataWithLayout:(QYCLA_SonRankTopThreeLayout *)layout {
    
    self.qyParm_charmLayout = (QYCLA_CharmSonRankTopThreeLayout *)layout;
    
    [super qyFunc_setViewDataWithLayout:layout];
    
    self.qyParm_rankLabel.text = self.qyParm_charmLayout.qyParm_charm;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
}

@end
