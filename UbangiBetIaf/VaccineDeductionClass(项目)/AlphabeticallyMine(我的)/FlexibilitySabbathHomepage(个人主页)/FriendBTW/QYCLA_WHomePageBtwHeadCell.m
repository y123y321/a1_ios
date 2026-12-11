
#import "QYCLA_WHomePageBtwHeadCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WHPUserIconView.h"


@interface QYCLA_WHomePageBtwHeadCell ()
@property(nonatomic, weak) QYCLA_WHPUserIconView *iconView;
@property (nonatomic, weak) UIImageView *qyParm_headImageView;

@property(nonatomic, weak) UILabel *qyParm_titleLab;
@property(nonatomic, weak) UILabel *qyParm_dayLab;
@property(nonatomic, weak) UILabel *qyParm_nameLab;


@property (nonatomic, weak) UIImageView *imageView;


@end

@implementation QYCLA_WHomePageBtwHeadCell


- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {

        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    self.contentView.layer.cornerRadius = kScaleWidth(8);

    UIImageView *Img1 = [UIImageView new];
    [self.contentView addSubview:Img1];
    self.qyParm_headImageView = Img1;
    Img1.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(17));


    UIImageView *lineImg = [UIImageView qyFunc_markImageByName:kHMD("btw_hd2")];

    [self.contentView addSubview:lineImg];
    lineImg.whc_SizeEqualView(Img1).whc_CenterToView(CGPointZero, Img1);
    
    QYCLA_WHPUserIconView *iconView = [QYCLA_WHPUserIconView new];
    [self.contentView addSubview:iconView];
    self.iconView = iconView;
       

    UILabel *coundLab = [UILabel new];
    coundLab.font = kGlobelMediumFont(10);
    self.qyParm_titleLab = coundLab;
    [self.contentView addSubview:coundLab];

    UILabel *nameKab = [UILabel new];
    nameKab.font = kGlobelMediumFont(8);
    nameKab.textAlignment = NSTextAlignmentCenter;
    self.qyParm_dayLab = nameKab;
    UIImageView *img1 = [[UIImageView alloc]initWithImage:[[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kWhiteColor;
        corner.radius = QQRadiusMake(7, 7, 0, 7);
    } size:CGSizeMake(kScaleWidth(25), kScaleWidth(14))]qyFunc_defaultCapInsetsResizableImage]];
    [self.contentView addSubview:img1];
    [self.contentView addSubview:nameKab];

    
    UILabel *coundLab3 = [UILabel newLabByColor:kTitleColor666 font:kGlobelMediumFont(10)];
    coundLab3.textAlignment = NSTextAlignmentCenter;
    self.qyParm_nameLab = coundLab3;
    [self.contentView addSubview:coundLab3];
    

    
    iconView.whc_SizeWH(kScaleWidth(58)).whc_TopSpaceToView(0, lineImg).whc_CenterX(0);
    coundLab.whc_CenterX(0).whc_TopSpace(0).whc_Height(kScaleWidth(17));
    coundLab3.whc_LeftSpace(3).whc_RightSpace(3).whc_TopSpaceToView(5, iconView);
    nameKab.whc_TopSpaceEqualViewOffset(iconView, 0).whc_LeftSpaceEqualViewOffset(iconView, kScaleWidth(35)).whc_WidthAuto();
    img1.whc_CenterToView(CGPointZero, nameKab).whc_SizeEqualView(nameKab);

    
}

- (void)setInfoModel:(QYCLA_WHPBtwInfoModel *)infoModel{
    _infoModel = infoModel;
    self.iconView.user_id = infoModel.user_id;
    

    [self.iconView.qyParm_decorationImageView qyFunc_setImageWithUrl:infoModel.intimacy_category_avatar];
    UIColor *color1 = [UIColor colorWithHexString:infoModel.intimacy_category_text_color];
    self.qyParm_titleLab.textColor = self.qyParm_dayLab.textColor = color1;
    self.contentView.backgroundColor = [UIColor colorWithHexString:infoModel.intimacy_category_bg_color];
    [self.qyParm_headImageView setImage:[kIMAGEMake(kHMD("btw_hd1")) kkkimageWithTintColor:[color1 colorWithAlphaComponent:0.09]]];



    
    self.qyParm_titleLab.text = infoModel.intimacy_category_name;;
    
    NSString *timeText = @"";
    if ([infoModel.build_hour_duration isEqualToString:@"-1"] ) {
        timeText = @"永久";
    }else{
        timeText = [NSString stringWithFormat:@"剩余%@天%@时",infoModel.build_day_duration,infoModel.build_hour_duration];
    }
    
    self.qyParm_dayLab.text = [NSString stringWithFormat:@" %@  ",timeText];
    
    [self.iconView qyFunc_setUrl:infoModel.user_avatar withSTitle:kstrForMat(@"LV", infoModel.user_level)];


    self.qyParm_nameLab.text = infoModel.user_nickname;
}




@end
