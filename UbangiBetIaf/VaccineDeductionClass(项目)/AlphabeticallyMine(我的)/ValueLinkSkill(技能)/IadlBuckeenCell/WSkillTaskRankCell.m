
#import "WSkillTaskRankCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SkillModel.h"


@interface WSkillTaskRankCell()

@property(nonatomic, strong) QYCLA_BUserImageView *qyParm_userImg;
@property(nonatomic, strong) UIImageView *qyParm_countImg;
@property(nonatomic, strong) UILabel *qyParm_countLab;
@property(nonatomic, strong) UILabel *qyParm_nameLab;
@property(nonatomic, strong) UILabel *qyParm_priceLab;

@end

@implementation WSkillTaskRankCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self initUI];
    }
    return self;
}


- (void)initUI {
    QYCLA_BUserImageView *img = [QYCLA_BUserImageView new];
    img.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:img];
    self.qyParm_userImg = img;
    
    UIImageView *qyParm_countImg  = [UIImageView new];
    [self.contentView addSubview:qyParm_countImg];
    self.qyParm_countImg = qyParm_countImg;
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor999 font:kGlobelMediumFont(12)];
    UILabel *lab12 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    UILabel *lab23232 = [UILabel newLabByColor:kTitleColor666 font:kGlobelMediumFont(14)];

    self.qyParm_countLab = lab1;
    self.qyParm_nameLab = lab12;
    self.qyParm_priceLab = lab23232;
    [self.contentView addSubview:lab1];
    [self.contentView addSubview:lab12];
    [self.contentView addSubview:lab23232];

    
    qyParm_countImg.whc_Size(kScaleWidth(24), kScaleWidth(24)).whc_LeftSpace(kMargin16).whc_CenterY(0);
    img.whc_Size(kScaleWidth(32), kScaleWidth(32)).whc_CenterY(0).whc_LeftSpaceToView(kMargin16, qyParm_countImg);
    
    lab1.whc_CenterToView(CGPointZero, qyParm_countImg);
    lab12.whc_CenterY(0).whc_LeftSpaceToView(8, img);
    lab23232.whc_RightSpace(kMargin16).whc_CenterY(0);
    
    self.qyParm_userImg.layer.masksToBounds = true;
    self.qyParm_userImg.layer.cornerRadius = kScaleWidth(16);
}

- (void)layoutSubviews {
    [super layoutSubviews];
}





- (void)setQyParm_infoModel:(XZTechnicianTaskRankModel *)qyParm_infoModel{
    _qyParm_infoModel = qyParm_infoModel;
    
    [self.qyParm_userImg qyFunc_setImageWithUrl:qyParm_infoModel.user_avatar];
    [self.qyParm_nameLab setText:qyParm_infoModel.user_nickname];
    self.qyParm_priceLab.text = qyParm_infoModel.total_dot.isNotBlank?qyParm_infoModel.total_dot:@"0";



    
    if (qyParm_infoModel.ranking.intValue < 4) {
        self.qyParm_countImg.hidden = false;
        self.qyParm_countLab.hidden = true;
        [self.qyParm_countImg setImage:kIMAGEMake(kstrForMat(kHMD("mine_skill_task_no"), qyParm_infoModel.ranking))];

    }else{
        self.qyParm_countImg.hidden = true;
        self.qyParm_countLab.hidden = false;
        [self.qyParm_countLab setText:qyParm_infoModel.ranking];
    }
    if (self.qyParm_isMy) {
        self.qyParm_nameLab.text = @"我自己的排名";
        if (qyParm_infoModel.ranking.intValue > 0) {
        }else{
            self.qyParm_countImg.hidden = true;
            self.qyParm_countLab.hidden = false;
            self.qyParm_countLab.text = @"未上榜";
        }
    }
    
}



- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end
