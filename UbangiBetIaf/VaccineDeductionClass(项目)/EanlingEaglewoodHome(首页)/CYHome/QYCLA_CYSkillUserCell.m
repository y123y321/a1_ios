//
//  QYCLA_CYSkillUserCell.m
//  QYPUCT
//
//  Created by xgy on 21/10/2023.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_CYSkillUserCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SkillSharingHomeModel.h"

@interface QYCLA_CYSkillUserCell()

@property (nonatomic, strong) UIView *qyParm_bgView;


@property (nonatomic, strong) QYCLA_BUserImageView *qyParm_headImg;
@property (nonatomic, strong) UILabel *qyParm_nameLab;
@property (strong, nonatomic) UIImageView *qyParm_sexImg;
//@property (strong, nonatomic) UILabel *qyParm_sexLab;

@property (strong, nonatomic) UILabel *qyParm_onlineLab;
@property (strong, nonatomic) UIView *onlineImg;


@property (nonatomic, strong) UILabel *qyParm_bottomLab;

//@property (nonatomic, strong) UIImageView *qyParm_skillImg;
@property (strong, nonatomic) UILabel *qyParm_voicetypeLab;
@property (strong, nonatomic) UILabel *qyParm_categoryLab;

@end


@implementation QYCLA_CYSkillUserCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
        self.contentView.backgroundColor = [UIColor clearColor];
        self.backgroundColor = [UIColor clearColor];
    }
    return self;
}


- (void)setupUI {
    UIView *qyParm_bgView = [UIView new];
    qyParm_bgView.backgroundColor = kWhiteColor;
    [self.contentView addSubview:qyParm_bgView];
    self.qyParm_bgView = qyParm_bgView;
    [qyParm_bgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.offset(kScaleWidth(345));
        make.height.offset(kScaleWidth(95));
        make.centerY.centerX.offset(0);
    }];
    
    
//    UILabel *lab3 = [UILabel new];
//    lab3.font = kGlobelRegularFont(10);
//    lab3.textColor = [UIColor whiteColor];
//    self.qyParm_sexLab = lab3;

    self.qyParm_sexImg = [UIImageView new];
    self.qyParm_headImg = [[QYCLA_BUserImageView alloc]init];
    self.qyParm_headImg.contentMode = UIViewContentModeScaleAspectFill;
    UILabel *qyParm_nameLab = [[UILabel alloc]init];
    [qyParm_nameLab setFont:kGlobelMediumFont(14)];
    [qyParm_nameLab setTextColor:kColor(0x181818)];
    self.qyParm_nameLab = qyParm_nameLab;
    
    
    
    UILabel *cateLab = [UILabel new];
    [cateLab setFont:kGlobelRegularFont(10)];
    [cateLab setTextColor:kColor(0x3988FF)];
    self.qyParm_categoryLab = cateLab;
    
    UILabel *cateLab8 = [UILabel new];
    [cateLab8 setFont:kGlobelRegularFont(10)];
    [cateLab8 setTextColor:kColor(0x3988FF)];
    self.qyParm_voicetypeLab = cateLab8;

    
    UILabel *cateLab2 = [UILabel new];
    [cateLab2 setFont:kGlobelRegularFont(11)];
    [cateLab2 setTextColor:kColor(0x9294AB)];
    self.qyParm_bottomLab = cateLab2;

    
    
    UIView *onlineImg = [[UIView alloc] init];
    onlineImg.backgroundColor = kColor(0x0CE469);
    self.onlineImg = onlineImg;
    
    UILabel *qyParm_coinLab2 = [UILabel newLabByColor:kColor(0x0CE469) font:kGlobelRegularFont(11)];
    qyParm_coinLab2.text = @"     在线  ";
    self.qyParm_onlineLab = qyParm_coinLab2;
    
    

//    self.qyParm_skillImg = [UIImageView new];
//    self.qyParm_skillImg.contentMode = UIViewContentModeScaleAspectFill;
    
    [qyParm_bgView addSubview:self.qyParm_headImg];
    [qyParm_bgView addSubview:self.qyParm_nameLab];
//    [qyParm_bgView addSubview:self.qyParm_sexLab];
    [qyParm_bgView addSubview:self.qyParm_categoryLab];
    [qyParm_bgView addSubview:self.qyParm_bottomLab];
    [qyParm_bgView addSubview:self.qyParm_onlineLab];
    [qyParm_bgView addSubview:self.qyParm_voicetypeLab];


    [qyParm_bgView addSubview:self.qyParm_sexImg];
//    [self.qyParm_categoryLab addSubview:self.qyParm_skillImg];
    [qyParm_coinLab2 addSubview:onlineImg];
    
    [self.qyParm_sexImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(14));
        make.centerY.equalTo(qyParm_nameLab);
        make.left.equalTo(qyParm_nameLab.mas_right).offset(kScaleWidth(3));
    }];
    [onlineImg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.offset(0);
        make.width.height.offset(kScaleWidth(4));
        make.left.offset(kScaleWidth(4));
    }];
//    [self.qyParm_skillImg mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.width.height.offset(kScaleWidth(13));
//        make.centerY.offset(0);
//        make.left.offset(kScaleWidth(6));
//    }];


    self.qyParm_headImg.whc_LeftSpace(kScaleWidth(8)).whc_CenterY(0).whc_Size(kScaleWidth(80), kScaleWidth(80));
    
    self.qyParm_nameLab.whc_LeftSpaceToView(kScaleWidth(10), self.qyParm_headImg).whc_TopSpaceEqualViewOffset(self.qyParm_headImg, 0).whc_WidthAuto().whc_Width(kScaleWidth(120)).whc_LessOrEqual();
    
//    self.qyParm_sexLab.whc_LeftSpaceToView(8,self.qyParm_nameLab).whc_Height(15).whc_CenterYToView(0, self.qyParm_nameLab).whc_WidthAuto();
    
    self.qyParm_onlineLab.whc_RightSpace(kScaleWidth(2)).whc_CenterYToView(0, self.qyParm_bottomLab).whc_WidthAuto();
    
    self.qyParm_bottomLab.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_RightSpace(kScaleWidth(20)).whc_CenterYToView(0,self.qyParm_headImg);
        
    self.qyParm_categoryLab.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_Height(kScaleWidth(18)).whc_BottomSpaceEqualView(self.qyParm_headImg).whc_WidthAuto();

    self.qyParm_voicetypeLab.whc_LeftSpaceToView(kScaleWidth(8), self.qyParm_categoryLab).whc_Height(kScaleWidth(18)).whc_CenterYToView(0, self.qyParm_categoryLab).whc_WidthAuto();

    self.qyParm_categoryLab.backgroundColor = kColor(0xF0F7FF);
    self.qyParm_voicetypeLab.backgroundColor = kColor(0xF0F7FF);
    
    kCornerViewBorderRadius(qyParm_bgView, kScaleWidth(12), 0, UIColor.clearColor);
    kCornerViewBorderRadius(onlineImg, kScaleWidth(2), 0, UIColor.clearColor);
    kCornerViewBorderRadius(self.qyParm_headImg, kScaleWidth(8), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(self.qyParm_onlineLab, kScaleWidth(9), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(self.qyParm_categoryLab, kScaleWidth(6), kScaleWidth(1), kColor(0x3988FF));
    kCornerViewBorderRadius(self.qyParm_voicetypeLab, kScaleWidth(6), kScaleWidth(1), kColor(0x3988FF));

}

- (void)layoutSubviews{
    [super layoutSubviews];
}
- (void)refresh:(YZESkillSharingCategoryUserModel *)model {
    _qyParm_sexImg.image = kIMAGEMake([model.user_gender qyFunc_returnSexImageNamedWithUserGender]);
    
//    if ([model.user_gender isEqualToString:kMale]) {
//        self.qyParm_sexLab.textColor = [UIColor whiteColor];
//        self.qyParm_sexLab.backgroundColor = kRGBColor(0x3EC6FF, 1);
//    }else{
//        self.qyParm_sexLab.textColor = [UIColor whiteColor];
//        self.qyParm_sexLab.backgroundColor = [kPinkColor colorWithAlphaComponent:1];
//    }
//    [self.qyParm_sexLab setText:[NSString stringWithFormat:@"    %@  ",[model.user_birth qyFunc_returnAgeWithUserBirth]]];
    
    [self.qyParm_headImg qyFunc_setImagePlaceWithUrl:model.user_avatar];
    
  
    [self.qyParm_nameLab setText:model.user_nickname];
    
//    [self.qyParm_skillImg qyFunc_setImageWithUrl:model.skill_icon];
    self.qyParm_categoryLab.text = [NSString stringWithFormat:@"  %@  ",model.skill_name];
}



- (void)setDataModel2:(YZESkillSharingCategoryUserModel *)model{
    [self refresh:model];
    

    if ([model.user_online_flg isEqualToString:@"Y"]) {
        self.onlineImg.backgroundColor = kColor(0x0CE469);
        self.qyParm_onlineLab.text = @"   在线  ";
        self.qyParm_onlineLab.textColor = kColor(0x0CE469);

    }else{
        self.onlineImg.backgroundColor = kColor(0x8498C7);
        self.qyParm_onlineLab.text = @"   离线  ";
        self.qyParm_onlineLab.textColor = kColor(0x8498C7);
    }

    self.qyParm_voicetypeLab.text = [NSString stringWithFormat:@"  %@  ",model.user_sound_type];
    if (model.user_intro.isNotBlank) {
        [self.qyParm_bottomLab setText:model.user_intro];

    }else{
        [self.qyParm_bottomLab setText:@"这个人很懒，什么都没有留下~"];
    }

}



- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end

