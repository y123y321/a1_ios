
#import "QYCLA_FansTeamCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_FansteamModel.h"
#import "QYCLA_FansTeamLevelView.h"

@interface QYCLA_FansTeamCell()

@property(nonatomic, strong) QYCLA_BUserImageView *userImg;
@property(nonatomic, strong) UILabel *userLab;
@property(nonatomic, strong) QYCLA_FansTeamLevelView *levelView;
@end

@implementation QYCLA_FansTeamCell

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
    }
    return self;
}
- (void)setupUI {
    QYCLA_BUserImageView *img = [QYCLA_BUserImageView new];
    img.contentMode = UIViewContentModeScaleAspectFill;

    self.userImg = img;
    UILabel *lab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    self.userLab = lab;
    QYCLA_FansTeamLevelView *img2 = [QYCLA_FansTeamLevelView new];
    self.levelView = img2;
    
    [self.contentView addSubview:img];
    [self.contentView addSubview:lab];
    [self.contentView addSubview:img2];
    
    kCornerViewBorderRadius(img, kScaleWidth(24), 0, [UIColor clearColor]);
    img.whc_Size(kScaleWidth(48), kScaleWidth(48)).whc_CenterY(0).whc_LeftSpace(kMargin16);
    lab.whc_LeftSpaceToView(8, img).whc_CenterY(0);
    img2.whc_RightSpace(kMargin16).whc_CenterY(0);
}


- (void)setFrame:(CGRect)frame{
    if (self.isEdit) {
        [super setFrame:frame];
        return;
    }
    frame.origin.x = kScaleWidth(16);
    frame.size.width -= 2*kScaleWidth(16);

    [super setFrame:frame];
}

- (void)cellsetModel:(WQWFansListModel *)model{
    [self.userImg qyFunc_setImageWithUrl:model.user_avatar];
    self.userLab.text = model.user_nickname;
    
    self.levelView.groupName = model.group_name;
    [self.levelView userSetLevel:model.user_group_level];

}


@end
