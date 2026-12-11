
#import "QYCLA_CHRankSubCell.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_CHRankSubCell()


@end

@implementation QYCLA_CHRankSubCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    UIImageView *img1 = [UIImageView qyFunc_markImageByName:kHMD("chrank_ph4")];

    [self.contentView addSubview:img1];
    img1.whc_SizeWH(kScaleWidth(25)).whc_CenterY(0).whc_LeftSpace(20);
    

    UIView *userBG = [UIView new];
    [self.contentView addSubview:userBG];
    userBG.layer.borderColor = kColor(0xEAAF7E).CGColor;
    userBG.layer.borderWidth = 1;
    userBG.layer.cornerRadius = kScaleWidth(52.7/2);

    QYCLA_BUserImageView *userImg = [[QYCLA_BUserImageView alloc]initWithImage:kUserImage];
    userImg.contentMode = UIViewContentModeScaleAspectFill;

    self.user_img = userImg;
    userImg.layer.cornerRadius = kScaleWidth(24);
    userImg.layer.masksToBounds = true;

    UILabel *lab = [UILabel newLabByColor:kColor(0xE5D2C1) font:kGlobelRegularFont(13)];
    lab.text = @"虚位以待";
    self.userLab = lab;

    UILabel *lab2 = [UILabel newLabByColor:kColor(0xF3D19A) font:kGlobelRegularFont(13)];
    lab2.text = @"-";

    self.loveLab = lab2;

    UILabel *lab3 = [UILabel newLabByColor:kColor(0xF3D19A) font:kGlobelRegularFont(12)];
    self.countLab = lab3;

    [self.contentView addSubview:userImg];
    [self.contentView addSubview:lab];
    [self.contentView addSubview:lab2];
    [self.contentView addSubview:lab3];

    userBG.whc_SizeWH(kScaleWidth(52.7)).whc_CenterToView(CGPointZero, userImg);
    userImg.whc_SizeWH(kScaleWidth(48)).whc_CenterY(0).whc_LeftSpaceToView(kScaleWidth(15), img1);
    lab.whc_CenterY(0).whc_LeftSpaceToView(16, userImg);
    lab2.whc_CenterY(0).whc_RightSpace(kScaleWidth(20));
    lab3.whc_CenterToView(CGPointZero, img1);
}


- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}



- (void)setFrame:(CGRect)frame{
    frame.origin.x = kScaleWidth(10);
    frame.size.width -= 2*kScaleWidth(10);

    [super setFrame:frame];
}

@end
