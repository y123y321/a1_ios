
#import "QYCLA_YZERedEnvelopesGetDetailCell.h"
#import "WHC_AutoLayout.h"

@implementation QYCLA_YZERedEnvelopesGetDetailCell

- (void)awakeFromNib {
    [super awakeFromNib];
    _qyParm_userLab.textColor = kTitleColor222;
    _qyParm_timeLab.textColor = kTitleColor999;
    _qyParm_coinLab.textColor = kTitleColor222;
    _qyParm_userLab.font = kGlobelRegularFont(14);
    _qyParm_timeLab.font = kGlobelRegularFont(12);
    _qyParm_coinLab.font = kGlobelRegularFont(16);

    [_qyParm_coinImg setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")]];


    _qyParm_coinImg.whc_RightSpace(kMargin16).whc_Size(kScaleWidth(18), kScaleWidth(18)).whc_CenterY(0);
    _qyParm_coinLab.whc_RightSpaceToView(4, _qyParm_coinImg).whc_CenterY(0);
    _qyParm_userImg.whc_LeftSpace(kMargin16).whc_CenterY(0).whc_Size(kScaleWidth(44), kScaleWidth(44));
    _qyParm_userLab.whc_LeftSpaceToView(10, _qyParm_userImg).whc_TopSpaceEqualView(_qyParm_userImg);
    _qyParm_timeLab.whc_LeftSpaceEqualView(_qyParm_userLab).whc_BottomSpaceEqualView(_qyParm_userImg);
    
    UILabel *line = [UILabel new];
    [line setBackgroundColor:kBackgroundColor];
    [self addSubview:line];
    line.whc_LeftSpace(kMargin16).whc_RightSpace(2).whc_BottomSpace(0).whc_Height(1);
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_userImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(22)];
    });
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end
