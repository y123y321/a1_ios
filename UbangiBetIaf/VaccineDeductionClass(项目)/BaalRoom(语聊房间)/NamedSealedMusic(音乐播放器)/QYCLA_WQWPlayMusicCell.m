
#import "QYCLA_WQWPlayMusicCell.h"
#import "WHC_AutoLayout.h"

@implementation QYCLA_WQWPlayMusicCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
    
}
- (void)qyFunc_setUpCell {
    
    UILabel *qyParm_musicNameLabel = [[UILabel alloc] init];
    qyParm_musicNameLabel.textColor = kTitleColor222;
    qyParm_musicNameLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_musicNameLabel];
    self.qyParm_musicNameLabel = qyParm_musicNameLabel;
    
    
    
    QYCLA_AmplitudeView *qyParm_amplitudeView = [[QYCLA_AmplitudeView alloc] init];
    qyParm_amplitudeView.qyParm_amplitudeSize = CGSizeMake(kScaleWidth(2), kScaleWidth(14));
    qyParm_amplitudeView.qyParm_amplitudeColor = kPinkColor;
    qyParm_amplitudeView.qyParm_amplitudeInstanceWidth = kScaleWidth(5);
    qyParm_amplitudeView.qyParm_amplitudePosition = CGPointMake(2, kScaleWidth(14));
    [self.contentView addSubview:qyParm_amplitudeView];
    self.qyParm_playView = qyParm_amplitudeView;
    qyParm_amplitudeView.hidden = true;
    

    qyParm_musicNameLabel.whc_CenterY(0).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16*2 +10);

    qyParm_amplitudeView.whc_CenterY(0).whc_RightSpace(kScaleWidth(16)).whc_Size(kScaleWidth(16), kScaleWidth(16));

    
    self.qyParm_playView.hidden = false;
    [self.qyParm_playView qyFunc_showAnimation];
}



- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end
