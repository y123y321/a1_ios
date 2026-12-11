
#import "QYCLA_XZMindCell.h"
#import "QYCLA_MindModel.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_XZMindCell ()

@property (strong, nonatomic) UILabel *qyParm_leftLabel;

@property (strong, nonatomic) UIImageView *qyParm_leftBgImg;
@property (strong, nonatomic) UIImageView *qyParm_leftImgView;
@property (strong, nonatomic) UILabel *qyParm_leftNameLabel;

@property (strong, nonatomic) UIImageView *qyParm_rightBgImg;
@property (strong, nonatomic) UIImageView *qyParm_rigthImgView;
@property (strong, nonatomic) UILabel *qyParm_rigthNameLabel;

@property (strong, nonatomic) UIButton *qyParm_heartbeatView;

@end

@implementation QYCLA_XZMindCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    
    self.qyParm_bgImg = [UIImageView new];
    [self.contentView addSubview:self.qyParm_bgImg];
    [self.qyParm_bgImg whc_AutoSize:0 top:-1 right:0 bottom:0];
    
    self.qyParm_leftLabel = [[UILabel alloc] init];
    self.qyParm_leftLabel.textColor = kColor(0xFF82B7);
    self.qyParm_leftLabel.backgroundColor = [UIColor whiteColor];
    self.qyParm_leftLabel.font = [UIFont fontWithName:@"Helvetica" size:10];

    self.qyParm_leftLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_leftLabel.layer.masksToBounds = true;
    self.qyParm_leftLabel.layer.cornerRadius = kScaleWidth(7);
    [self.contentView addSubview:self.qyParm_leftLabel];

    self.qyParm_leftBgImg = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("confession_left_user")]];

    [self.contentView addSubview:self.qyParm_leftBgImg];
    self.qyParm_rightBgImg = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("confession_left_user")]];

    [self.contentView addSubview:self.qyParm_rightBgImg];


    self.qyParm_leftImgView = [[UIImageView alloc] init];
    self.qyParm_leftImgView.userInteractionEnabled = YES;
    [self.qyParm_leftImgView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_tapAction:)]];
    [self.contentView addSubview:self.qyParm_leftImgView];
    
    self.qyParm_leftNameLabel = [[UILabel alloc] init];
    self.qyParm_leftNameLabel.textColor = kColor(0xffffff);
    self.qyParm_leftNameLabel.font = kGlobelMediumFont(12);
    self.qyParm_leftNameLabel.textAlignment = NSTextAlignmentRight;
    [self.contentView addSubview:self.qyParm_leftNameLabel];
    
    
    self.qyParm_rigthImgView = [[UIImageView alloc] init];
    self.qyParm_rigthImgView.userInteractionEnabled = YES;
    [self.qyParm_rigthImgView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyParm_tapAction:)]];
    [self.contentView addSubview:self.qyParm_rigthImgView];
    
    self.qyParm_rigthNameLabel = [[UILabel alloc] init];
    self.qyParm_rigthNameLabel.textColor = kColor(0xffffff);
    self.qyParm_rigthNameLabel.font = kGlobelMediumFont(12);
    self.qyParm_rigthNameLabel.textAlignment = NSTextAlignmentLeft;
    
    
    
    
    [self.contentView addSubview:self.qyParm_rigthNameLabel];
    
    _qyParm_heartbeatView = [[UIButton alloc] init];
    [self.qyParm_heartbeatView setImage:[UIImage imageNamed:kHMD("icon_love-1")] forState:(UIControlStateNormal)];

    [self.qyParm_heartbeatView setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("confession_center_coin")] forState:(UIControlStateNormal)];

    [self.qyParm_heartbeatView setTitle:kHMD("  0  ") forState:(UIControlStateNormal)];

    [self.qyParm_heartbeatView setTitleColor:kThemeColor2 forState:(UIControlStateNormal)];
    self.qyParm_heartbeatView.titleLabel.font = kGlobelMediumFont(12);
    [self.contentView addSubview:self.qyParm_heartbeatView];
    
    
    
    CGFloat margin = kScaleWidth(18);
    self.qyParm_leftLabel.whc_LeftSpace(margin + 20).whc_Height(kScaleWidth(14)).whc_BottomSpace(kScaleWidth(27)).whc_WidthAuto().whc_Width(kScaleWidth(14)).whc_GreaterOrEqual();

    
    self.qyParm_leftBgImg.whc_LeftSpace(margin + 20 + 30)
    .whc_Size(kScaleWidth(60), kScaleWidth(60)).whc_CenterYToView(0, self.qyParm_leftLabel);
    self.qyParm_rightBgImg.whc_LeftSpaceToView(3, self.qyParm_leftBgImg).whc_SizeEqualView(self.qyParm_leftBgImg).whc_CenterYToView(0, self.qyParm_leftBgImg);
    

    float qyParm_imgWH = kScaleWidth(44);
    self.qyParm_leftImgView.whc_CenterToView(CGPointMake(0, kScaleWidth(2)), self.qyParm_leftBgImg).whc_Size(qyParm_imgWH, qyParm_imgWH);
    self.qyParm_rigthImgView.whc_SizeEqualView(self.qyParm_leftImgView).whc_CenterToView(CGPointMake(0, kScaleWidth(1)), self.qyParm_rightBgImg);
    

    UILabel *centLab = [[UILabel alloc] init];
    centLab.textColor = kColor(0xffffff);
    centLab.font = kGlobelMediumFont(12);
    centLab.text = @"&";




    [self.contentView addSubview:centLab];
    CGFloat btnW = kWidth/2 - margin*2;
    self.qyParm_heartbeatView.whc_Size(btnW, kScaleWidth(24)).whc_RightSpace(margin*1.5).whc_BottomSpaceEqualViewOffset(self.qyParm_leftBgImg, kScaleWidth(5));
    centLab.whc_CenterXToView(0, self.qyParm_heartbeatView).whc_TopSpaceEqualView(self.qyParm_leftBgImg).whc_Height(kScaleWidth(30));
    
    self.qyParm_leftNameLabel.whc_RightSpaceToView(0, centLab) .whc_TopSpaceEqualView(self.qyParm_leftBgImg).whc_Height(kScaleWidth(30)).whc_Width(btnW/2-3).whc_LessOrEqual();
    self.qyParm_rigthNameLabel.whc_LeftSpaceToView(0, centLab) .whc_TopSpaceEqualView(self.qyParm_leftBgImg).whc_Height(kScaleWidth(30)).whc_Width(btnW/2-3).whc_LessOrEqual();

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_leftImgView qyFunc_cornerAllCornersWithCornerRadius:qyParm_imgWH/2];
        [self.qyParm_rigthImgView qyFunc_cornerAllCornersWithCornerRadius:qyParm_imgWH/2];
    });
}

- (void)setModel:(QYCLA_MindModel *)model {
    _model = model;
        

    _qyParm_leftLabel.text = [NSString stringWithFormat:@"%@",@(model.index).stringValue];

    [_qyParm_leftImgView qyFunc_setImageWithUrl:model.user_avatar];
    [_qyParm_rigthImgView qyFunc_setImageWithUrl:model.gu_user_avatar];

    _qyParm_leftNameLabel.text = model.user_nickname;
    _qyParm_rigthNameLabel.text = model.gu_user_nickname;

    
    [_qyParm_heartbeatView setTitle:kstrForMat(@" ", model.total_coin) forState:(UIControlStateNormal)];




    
}


- (void)qyParm_tapAction:(UITapGestureRecognizer *)tap {
    if (_qyParm_iconUserAction) {
        _qyParm_iconUserAction([tap.view isEqual:self.qyParm_rigthImgView] ? self.model.gu_user_id : self.model.user_id);
    }
}


@end
