
#import "QYCLA_MainLiveCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_HomeFollowModel.h"



@interface QYCLA_MainLiveCell()

@property(nonatomic, weak) QYCLA_BUserImageView *roomCoverImg;

@property(nonatomic, weak) UILabel *roomNameLab;
@property(nonatomic, weak) UILabel *qyParm_userNameLab;

@property(nonatomic, weak) UIButton *qyParm_categoryLab;

@property(nonatomic, weak) UIImageView *qyParm_sexyImg;

@property(nonatomic, weak) SDAnimatedImageView *qyParm_inpkImg;

@property(nonatomic, weak) UIImageView *renzImg;
@property(nonatomic, weak) UIImageView *qyParm_hottitleImg;

@property(nonatomic, weak) UILabel *qyParm_countLab;

@end

@implementation QYCLA_MainLiveCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}
- (void)setupUI {
    
    UIView *bgView = [UIView new];

    
    QYCLA_BUserImageView *coverImg = [[QYCLA_BUserImageView alloc] init];
    coverImg.contentMode = UIViewContentModeScaleAspectFill;
    self.roomCoverImg = coverImg;
    [self.contentView addSubview:coverImg];
    [self.contentView addSubview:bgView];

    
    UIButton *qyParm_maskView = [UIButton new];
    [qyParm_maskView setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = kRGBColor(0x000000, 0);
        graColor.toColor =  kRGBColor(0x000000, 0.6);
        graColor.type = QQGradualChangeTypeUpToDown;
    } size:CGSizeMake(self.width,  kScaleWidth(48)) cornerRadius:QQRadiusMake(0, 0, 12, 12)] forState:UIControlStateNormal];
    [self.contentView addSubview:qyParm_maskView];
    qyParm_maskView.whc_LeftSpaceEqualViewOffset(coverImg, 1).whc_RightSpaceEqualViewOffset(coverImg, 1).whc_BottomSpaceEqualViewOffset(coverImg, 1).whc_Height(kScaleWidth(48));

    UIButton *qyParm_categoryLab = [UIButton new];
    [qyParm_categoryLab setTitleColor:kWhiteColor forState:UIControlStateNormal];
    qyParm_categoryLab.titleLabel.font = kGlobelMediumFont(10);
    [qyParm_categoryLab setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = kRGBColor(0xB59FF2, 1);
        graColor.toColor =  kRGBColor(0xAB7EF0, 1);
        graColor.type = QQGradualChangeTypeLeftToRight;
    } size:CGSizeMake(kScaleWidth(35.5),  kScaleWidth(18.5)) cornerRadius:QQRadiusMakeSame(kScaleWidth(18.5/2))] forState:UIControlStateNormal];
    
//    UILabel *qyParm_categoryLab = [UILabel new];
//    qyParm_categoryLab.textColor = kWhiteColor;
//    qyParm_categoryLab.font = kGlobelMediumFont(10);
    [self.contentView addSubview:qyParm_categoryLab];
    self.qyParm_categoryLab = qyParm_categoryLab;
//    qyParm_categoryLab.layer.cornerRadius = kScaleWidth(9);
//    qyParm_categoryLab.layer.backgroundColor = [kColor(0x000000) colorWithAlphaComponent:0.3].CGColor;


    UILabel *lab1 = [UILabel new];
    lab1.textColor = [kWhiteColor colorWithAlphaComponent:1];
    lab1.font = kGlobelMediumFont(11);
    self.qyParm_userNameLab = lab1;
    [self.contentView addSubview:lab1];

    UILabel *lab2 = [UILabel new];
    lab2.textColor = kTitleColor222;
    lab2.font = kGlobelSemiboldFont(15);
    lab2.textAlignment = NSTextAlignmentCenter;
    self.roomNameLab = lab2;
    [self.contentView addSubview:lab2];
    
    UIImageView *qyParm_sexImg = [UIImageView new];
    self.qyParm_sexyImg = qyParm_sexImg;
    [self.contentView addSubview:qyParm_sexImg];

    UIImageView *renzImg = [UIImageView qyFunc_markImageByName:kHMD("live_renzheng")];

    self.renzImg = renzImg;
    [self.contentView addSubview:renzImg];
    
    UIImageView *qyParm_hottitleImg = [UIImageView new];
    self.qyParm_hottitleImg = qyParm_hottitleImg;
    [self.contentView addSubview:qyParm_hottitleImg];

    
    SDAnimatedImageView *img = [[SDAnimatedImageView alloc]initWithImage:[UIImage imageNamed:@"home_party_hot_icon"]];//[SDAnimatedImage imageNamed:[kHMD("hot_value")qyFunc_AppendGif]]
    [self.contentView addSubview:img];
    
    
    UILabel *qyParm_onlineLab = [UILabel new];
    qyParm_onlineLab.textColor = kWhiteColor;
    qyParm_onlineLab.font = kGlobelDINABoldFont(11);
    self.qyParm_countLab = qyParm_onlineLab;
    [self.contentView addSubview:qyParm_onlineLab];

    
    coverImg.whc_Size(kScaleWidth(167), kScaleWidth(167)).whc_CenterX(0).whc_TopSpace(0);
    
    qyParm_hottitleImg.whc_LeftSpace(1).whc_TopSpace(1).whc_Size(kScaleWidth(164/2), kScaleWidth(36/2));
    
    

    qyParm_categoryLab.whc_TopSpaceEqualViewOffset(coverImg, kScaleWidth(5)).whc_RightSpaceEqualViewOffset(coverImg, kScaleWidth(8)).whc_Height(kScaleWidth(18.5)).whc_Width(kScaleWidth(35.5));
    

    

    qyParm_onlineLab.whc_RightSpaceEqualView(qyParm_categoryLab).whc_BottomSpaceEqualViewOffset(coverImg, kScaleWidth(10)).whc_Height(kScaleWidth(13.5));
    img.whc_RightSpaceToView(2, qyParm_onlineLab).whc_CenterYToView(0, qyParm_onlineLab).whc_Size(kScaleWidth(12), kScaleWidth(12));

    lab2.whc_LeftSpace(8).whc_RightSpace(8).whc_BottomSpace(0).whc_TopSpaceToView(0, self.roomCoverImg);
    
    lab1.whc_LeftSpaceEqualViewOffset(coverImg, kScaleWidth(8)).whc_CenterYToView(0, qyParm_onlineLab).whc_WidthAuto().whc_Width(kScaleWidth(80)).whc_LessOrEqual();
    qyParm_sexImg.whc_CenterYToView(0, lab1).whc_LeftSpaceToView(1, lab1);
    renzImg.whc_CenterYToView(0, qyParm_sexImg).whc_LeftSpaceToView(1, qyParm_sexImg);



    
    SDAnimatedImageView *imgpk = [[SDAnimatedImageView alloc]initWithImage:[SDAnimatedImage imageNamed:[kHMD("host_pkAnation")qyFunc_AppendGif]]];

    [self.contentView addSubview:imgpk];
    self.qyParm_inpkImg = imgpk;
    imgpk.whc_RightSpaceEqualView(qyParm_categoryLab).whc_BottomSpaceToView(-9, qyParm_onlineLab).whc_Size(20, 20);
    
    
    bgView.whc_SizeEqualView(coverImg).whc_CenterToView(CGPointZero, coverImg);
    
    bgView.layer.borderWidth = 1;
    bgView.layer.borderColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:1.0].CGColor;

    bgView.layer.cornerRadius = 12;
    bgView.layer.shadowColor = [UIColor colorWithRed:43/255.0 green:39/255.0 blue:58/255.0 alpha:0.02].CGColor;
    bgView.layer.shadowOffset = CGSizeMake(0,1);
    bgView.layer.shadowOpacity = 1;
    bgView.layer.shadowRadius = 4;
    
}


- (void)setModel:(YZELiveRoomCategoryModel *)model{
    [self.roomCoverImg qyFunc_setImagePlaceWithUrl:model.room_cover];
    self.roomNameLab.text = model.live_room_title;
    self.qyParm_userNameLab.text = model.user_nickname;
    [self.qyParm_categoryLab setTitle:[NSString stringWithFormat:@"%@",model.live_room_category_name] forState:UIControlStateNormal];
    self.qyParm_countLab.text = [self hotValueForStr:model.room_hot_value];
    self.qyParm_sexyImg.image = kIMAGEMake([model.user_gender qyFunc_returnSexImageNamedWithUserGender]);

    
    self.qyParm_inpkImg.hidden = ![model.in_pk_flg isEqualToString:@"Y"];
    self.renzImg.hidden = ![model.authenticate_user isEqualToString:@"Y"];


    if (model.room_show_tag.isNotBlank && [model.room_show_tag hasPrefix:kHMD("http")]) {

        [self.qyParm_hottitleImg qyFunc_setImageWithUrl:model.room_show_tag];
    }else{
        
        if (model.room_hot_rank.isNotBlank && model.room_hot_rank.length > 0) {
            if ([model.room_hot_rank isEqualToString:kHMD("anniversary_1")]) {

                model.room_hot_rank = @"4";

            }else if ([model.room_hot_rank isEqualToString:kHMD("anniversary_2")]) {

                model.room_hot_rank = @"5";

            }else if ([model.room_hot_rank isEqualToString:kHMD("anniversary_3")]) {

                model.room_hot_rank = @"6";

            }
            [self.qyParm_hottitleImg setImage:kIMAGEMake(kstrForMat(kHMD("live_hot_rank_"), model.room_hot_rank))];

        }else{
            [self.qyParm_hottitleImg setImage:[UIImage new]];
        }

    }


    
}


- (void)setModel2:(WQWHomeFollowRoomModel *)model{
    self.roomCoverImg.whc_Size(kScaleWidth(80), kScaleWidth(80));
    self.qyParm_categoryLab.whc_RightSpace(6);
    [self.roomCoverImg qyFunc_setImagePlaceWithUrl:model.user_avatar];
    self.roomNameLab.text = model.room_name;
    self.qyParm_userNameLab.text = model.user_nickname;
//    self.qyParm_categoryLab.text = [NSString stringWithFormat:@"   %@   ",model.category_name];
    [self.qyParm_categoryLab setTitle:[NSString stringWithFormat:@"%@",model.category_name] forState:UIControlStateNormal];
}

- (void)layoutSubviews{
    [super layoutSubviews];

    [self.roomCoverImg qyFunc_cornerAllCornersWithCornerRadius:12];
}
-(NSString *)hotValueForStr:(NSString *)hot{
    
    NSString * num =@"0";
    if (hot.floatValue >= 10000){
        num = [NSString stringWithFormat:@"%.1fw",hot.floatValue/10000];
    }else{
        num = hot;
    }
    return num;
}

@end

