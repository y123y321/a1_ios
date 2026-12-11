
#import "QYCLA_LiveCreateMusicCell.h"
#import "WHC_AutoLayout.h"

@implementation QYCLA_LiveCreateMusicCell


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
    
    
    
    UIButton *addButton = [[UIButton alloc] init];
    [addButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_yes")]  forState:UIControlStateSelected];

    [addButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_no")]  forState:UIControlStateNormal];

    addButton.titleLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:addButton];
    self.addButton = addButton;
    
    qyParm_musicNameLabel.whc_CenterY(0).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16 + 20);

    addButton.whc_CenterY(0).whc_RightSpace(kMargin16).whc_Size(kScaleWidth(14), kScaleWidth(14));
}


@end
