
#import "WSkillMybossRkCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SkillModel.h"

@interface WSkillMybossRkCell()

@property(nonatomic, weak) QYCLA_BUserImageView *userImg;
@property(nonatomic, weak) UILabel *usernameLab;
@property(nonatomic, weak) UIImageView *sexImg;

@property(nonatomic, weak) UILabel *deta1Lab;
@property(nonatomic, weak) UILabel *deta2Lab;


@end

@implementation WSkillMybossRkCell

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

- (void)cellSetModel:(XZSkillMyBossInfoModel *)mode{
    [self.userImg qyFunc_setImageWithUrl:mode.user_avatar];
    self.usernameLab.text = mode.user_nickname;
    self.sexImg.image = kIMAGEMake([mode.user_gender qyFunc_returnSexImageNamedWithUserGender]);
    self.deta1Lab.text = [NSString stringWithFormat:@"  %@单  ",mode.order_num];
    self.deta2Lab.text = [NSString stringWithFormat:@"  %@%@  ",mode.total_coin,kCoinNameTechnician];

}

- (void)setupUI {
    UIView *contView = [UIView new];
    contView.backgroundColor = kWhiteColor;
    contView.layer.cornerRadius = kScaleWidth(12);
    [self.contentView addSubview:contView];
    
    QYCLA_BUserImageView *userAni = [QYCLA_BUserImageView new];
    userAni.contentMode = UIViewContentModeScaleAspectFill;

    userAni.layer.cornerRadius = kScaleWidth(24);
    userAni.layer.masksToBounds = true;
    [contView addSubview:userAni];
    self.userImg = userAni;
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    self.usernameLab = lab1;
    [contView addSubview:lab1];
    
    
    UILabel *lab13 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(10)];
    lab13.backgroundColor = kBackgroundColor;
    lab13.layer.cornerRadius = kScaleWidth(3);
    lab13.layer.masksToBounds = true;
    self.deta1Lab = lab13;
    [contView addSubview:lab13];
    UILabel *lab231 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(10)];
    lab231.backgroundColor = kBackgroundColor;
    lab231.layer.cornerRadius = kScaleWidth(3);
    lab231.layer.masksToBounds = true;
    self.deta2Lab = lab231;
    [contView addSubview:lab231];

    
    UIImageView *sexImg = [UIImageView new];
    [contView addSubview:sexImg];
    self.sexImg = sexImg;
    
    UIButton *rightBnt = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(11) title:@"私聊"];
    self.rightBtn = rightBnt;
    [contView addSubview:rightBnt];
    rightBnt.backgroundColor = kThemeColor;
    rightBnt.layer.cornerRadius = kScaleWidth(14);
    
    
    contView.whc_Size(kScaleWidth(343), kScaleWidth(80)).whc_Center(0, 0);
    userAni.whc_SizeWH(kScaleWidth(48)).whc_CenterY(0).whc_LeftSpace(kMargin16);
    lab1.whc_TopSpaceEqualView(userAni).whc_LeftSpaceToView(8, userAni);
    sexImg.whc_SizeWH(kScaleWidth(12)).whc_CenterYToView(0, lab1).whc_LeftSpaceToView(5, lab1);
    
    rightBnt.whc_Size(kScaleWidth(54), kScaleWidth(28)).whc_RightSpace(kMargin16).whc_CenterY(0);
    lab13.whc_BottomSpaceEqualView(userAni).whc_LeftSpaceEqualView(lab1).whc_Height(kScaleWidth(18));
    lab231.whc_BottomSpaceEqualView(userAni).whc_LeftSpaceToView(8, lab13).whc_Height(kScaleWidth(18));
}

@end
