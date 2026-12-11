
#import "QYCLA_WSelectSkillCell.h"
#import "WHC_AutoLayout.h"
#import "WSkillHomeModel.h"

@interface QYCLA_WSelectSkillCell()

@property(nonatomic, strong) UILabel *qyParm_titleLab;
@property(nonatomic, strong) UILabel *qyParm_subTitleLab;

@property(nonatomic, strong) UIImageView *qyParm_bgImg;
@property(nonatomic, strong) UIColor *qyParm_bgColor;

@property(nonatomic, strong) UIView *botView;

@property(nonatomic, strong) UIImageView *selImg;
@end


@implementation QYCLA_WSelectSkillCell



- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    UIView *view1 = [UIView new];
    [self.contentView addSubview:view1];
    [view1 whc_AutoSize:0 top:0 right:0 bottom:0];
    
    UIImageView *img = [UIImageView new];
    img.contentMode = UIViewContentModeScaleAspectFill;
    img.clipsToBounds = true;
    [view1 addSubview:img];
    [img whc_AutoSize:2 top:2 right:2 bottom:2];
    self.qyParm_bgImg = img;
    
    UILabel *lab = [UILabel new];
    self.qyParm_titleLab = lab;
    lab.font = kGlobelSemiboldFont(11);
    [view1 addSubview:lab];
    
    UILabel *lab2 = [UILabel new];
    self.qyParm_subTitleLab = lab2;
    lab2.font = kGlobelRegularFont(6);
    [view1 addSubview:lab2];
    lab2.numberOfLines = 0;
    lab.whc_LeftSpace(kScaleWidth(6) + 2).whc_TopSpace(kScaleWidth(6) +2);
    
    lab2.whc_LeftSpaceEqualView(lab).whc_TopSpaceToView(4, lab);
    
    UIImageView *imgSelc = [UIImageView qyFunc_markImageByName:kHMD("sum_skill_sel")];

    [self.contentView addSubview:imgSelc];
    self.selImg = imgSelc;
    imgSelc.whc_Size(kScaleWidth(20), kScaleWidth(14)).whc_RightSpace(0).whc_TopSpace(0);

    img.layer.cornerRadius = kScaleWidth(9);
    view1.layer.cornerRadius = kScaleWidth(9);
    view1.layer.borderWidth = 1;
    
    imgSelc.hidden = true;

    
    [self.qyParm_titleLab setTextColor:kWhiteColor];
    [self.qyParm_subTitleLab setTextColor:kWhiteColor];
}


- (void)setModel2:(WSkillCallSkillModel *)model{
    [self.qyParm_bgImg qyFunc_setImageWithUrl:model.skill_icon_v3];
    [self.qyParm_titleLab setText:model.skill_name];
    [self.qyParm_subTitleLab setText:[model.skill_slogan stringByReplacingOccurrencesOfString:@"**" withString:@"\n"]];


    if (model.isSelect) {
        self.selImg.hidden = false;
        self.contentView.subviews.firstObject.layer.borderColor = kThemeColor.CGColor;
    }else{
        self.selImg.hidden = true;
        self.contentView.subviews.firstObject.layer.borderColor = [UIColor clearColor].CGColor;
    }
    

    

    
}


@end
