
#import "QYCLA_WHomePageBtwCell.h"
#import "WHC_AutoLayout.h"


@interface QYCLA_WHomePageBtwCell ()

@property (nonatomic, weak) UIImageView *qyParm_headImageView;

@property(nonatomic, weak) UILabel *qyParm_titleLab;
@property(nonatomic, weak) UILabel *qyParm_dayLab;
@property(nonatomic, weak) UILabel *qyParm_nameLab;

@property(nonatomic, weak) UIImageView *qyParm_contentView;
@property(nonatomic, weak) UILabel *qyParm_contentLab;


@end


@implementation QYCLA_WHomePageBtwCell



- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {

    UIView *bgContview = [UIView new];
    bgContview.tag = 999999;
    [self.contentView addSubview:bgContview];
    
    bgContview.layer.cornerRadius = kScaleWidth(6);
    bgContview.whc_Size(kScaleWidth(108), kScaleWidth(149)).whc_BottomSpace(0).whc_RightSpace(0);
    
    UIImageView *Img1 = [UIImageView new];
    [bgContview addSubview:Img1];
    self.qyParm_headImageView = Img1;
    Img1.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(20));


    UIImageView *lineImg = [UIImageView qyFunc_markImageByName:kHMD("btw_hd4")];

    [bgContview addSubview:lineImg];
    lineImg.whc_SizeEqualView(Img1).whc_CenterToView(CGPointZero, Img1);
    
    QYCLA_WHPUserIconView *iconView = [QYCLA_WHPUserIconView new];
    [bgContview addSubview:iconView];
    self.iconView = iconView;
       

    UILabel *coundLab = [UILabel new];
    coundLab.font = kGlobelMediumFont(10);
    self.qyParm_titleLab = coundLab;
    [bgContview addSubview:coundLab];

    UILabel *nameKab = [UILabel new];
    nameKab.font = kGlobelRegularFont(8);
    nameKab.textColor = kTitleColor999;
    nameKab.textAlignment = NSTextAlignmentCenter;
    nameKab.numberOfLines = 0;
    self.qyParm_dayLab = nameKab;
    [bgContview addSubview:nameKab];
    
    UILabel *coundLab3 = [UILabel newLabByColor:kTitleColor666 font:kGlobelMediumFont(10)];
    coundLab3.textAlignment = NSTextAlignmentCenter;
    self.qyParm_nameLab = coundLab3;
    [bgContview addSubview:coundLab3];
    

    UIButton *but1 = [UIButton new];
    but1.hidden = true;
    but1.tag = 9999999;
    [but1 setImage:kIMAGEMake(kHMD("delete_left")) forState:UIControlStateNormal];

    [self.contentView addSubview:but1];
    
    but1.whc_SizeWH(kScaleWidth(24)).whc_LeftSpaceEqualViewOffset(bgContview, -kScaleWidth(12)).whc_TopSpaceEqualViewOffset(bgContview, -kScaleWidth(12));
    
    [but1 addTarget:self action:@selector(touchDelete) forControlEvents:UIControlEventTouchUpInside];
    
    
    iconView.whc_SizeWH(kScaleWidth(74)).whc_TopSpaceToView(0, lineImg).whc_CenterX(0);
    coundLab.whc_CenterX(0).whc_TopSpace(0).whc_Height(kScaleWidth(20));
    coundLab3.whc_LeftSpace(3).whc_RightSpace(3).whc_TopSpaceToView(5, iconView);
    
    nameKab.whc_CenterX(0).whc_TopSpaceToView(5, coundLab3);

    

    
    UIImageView *img123 = [UIImageView qyFunc_markImageByName:kHMD("btw_plc")];

    [bgContview addSubview:img123];
    [img123 whc_AutoSize:0 top:0 right:0 bottom:0];
    img123.tag = 99999999;
}

- (void)touchDelete {
    if (self.delegate && [self.delegate respondsToSelector:@selector(cellClickDelete:)]) {
        [self.delegate cellClickDelete:self.index];
    }
}


- (void)setIsEdit:(BOOL)isEdit{
    _isEdit = isEdit;
    [self.contentView viewWithTag:9999999].hidden = !isEdit;

}

- (void)showEmptView {
    [[self.contentView viewWithTag:999999]viewWithTag:99999999].hidden = false;
}

- (void)setInfoModel:(QYCLA_WHPBtwInfoModel *)infoModel{
    _infoModel = infoModel;
    [[self.contentView viewWithTag:999999]viewWithTag:99999999].hidden = true;

    [self.iconView.qyParm_decorationImageView qyFunc_setImageWithUrl:infoModel.intimacy_category_avatar];
    
    UIColor *color1 = [UIColor colorWithHexString:infoModel.intimacy_category_text_color];
    self.qyParm_titleLab.textColor = self.qyParm_contentLab.textColor = color1;
    [self.qyParm_headImageView setImage:[kIMAGEMake(kHMD("btw_hd3")) kkkimageWithTintColor:[color1 colorWithAlphaComponent:0.15]]];


    [self.contentView viewWithTag:999999].backgroundColor = [UIColor colorWithHexString:infoModel.intimacy_category_bg_color];
    
    


    
    self.qyParm_titleLab.text = infoModel.intimacy_category_name;;
    
    [self.iconView qyFunc_setUrl:infoModel.user_avatar withTitle:kstrForMat(@"LV", infoModel.user_level)];


    self.qyParm_nameLab.text = infoModel.user_nickname;

    
    NSString *timeText = @"";
    if ([infoModel.build_hour_duration isEqualToString:@"-1"] ) {
        timeText = @"永久";
    }else{
        timeText = [NSString stringWithFormat:@"剩余%@天%@时",infoModel.build_day_duration,infoModel.build_hour_duration];
    }
    
    self.qyParm_dayLab.text = [NSString stringWithFormat:@"%@-至今\n- %@ -",[infoModel.user_intimacy_create_time qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy-MM-dd"],timeText];
}



@end
