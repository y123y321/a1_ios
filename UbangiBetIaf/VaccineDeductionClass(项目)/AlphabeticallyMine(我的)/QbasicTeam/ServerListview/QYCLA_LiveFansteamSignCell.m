
#import "QYCLA_LiveFansteamSignCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_FansteamModel.h"

@interface QYCLA_LiveFansteamSignCell()

@property(nonatomic, weak) UILabel *qyParm_titleLab;
@property(nonatomic, weak) UIImageView *qyParm_giftImageView;
@property(nonatomic, weak) UIImageView *qyParm_lightImageView;
@property(nonatomic, weak) UILabel *qyParm_giftCountLab;
@property(nonatomic, weak) UIView *blackView;

@property(nonatomic, weak) UIImageView *qyParm_signedBg;

@property(nonatomic, weak) UIButton *qyParm_signedLab;


@end

@implementation QYCLA_LiveFansteamSignCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}


- (void)setupUI {
    UIImageView *img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("fansteam_sign_bg"))];

    self.qyParm_bgImageView = img;

    UIImageView *img2 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("fansteam_sign_light"))];

    self.qyParm_lightImageView = img2;

    UIImageView *img3 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("fansteam_sign_gift"))];

    self.qyParm_giftImageView = img3;

    UIImage *img213 = [UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor =  kColor(0xFF29FE);
        corner.radius = QQRadiusMake(kScaleWidth(6), 0, 0, kScaleWidth(6));
    } size:CGSizeMake(kScaleWidth(68), kScaleWidth(21))];
    
    UIEdgeInsets edgeInsets = UIEdgeInsetsMake(15, 15, 15, 15);
    img213 = [img213 resizableImageWithCapInsets:edgeInsets];
    UIImageView *singndBG = [[UIImageView alloc]initWithImage:img213];
    singndBG.contentMode = UIViewContentModeScaleToFill;
    self.qyParm_signedBg = singndBG;
    
    UIImage *img123 = [kHMD("fanst_day_bg") qyFunc_defaultCapInsetsResizableImage];

    UIImageView *img1bggf = [[UIImageView alloc]initWithImage:img123];
    img1bggf.contentMode = UIViewContentModeScaleToFill;

    
    UILabel *titLab = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(12)];
    titLab.textAlignment = NSTextAlignmentCenter;
    self.qyParm_titleLab = titLab;
    
    UILabel *gifcounlAB = [UILabel newLabByColor:kColor(0XA57CEF) font:kGlobelRegularFont(12)];
    self.qyParm_giftCountLab = gifcounlAB;
    
    UIView *bView = [UIView new];
    bView.backgroundColor = kRGBColor(0x000000, 0.3);
    self.blackView = bView;
    
    
    UIButton *signdLab = [UIButton newBtnByPram:kWhiteColor font:kGlobelMediumFont(10) title:@"补签"];
    self.qyParm_signedLab = signdLab;
    [signdLab setBackgroundImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kColor(0xFFB64A);
        corner.radius = QQRadiusMake(kScaleWidth(7), kScaleWidth(7), 0, kScaleWidth(7));
    } size:CGSizeMake(kScaleWidth(28), kScaleWidth(16))] forState:UIControlStateNormal];

    
    [self.contentView addSubview:img];
    [self.contentView addSubview:img2];
    [self.contentView addSubview:img3];
    [self.contentView addSubview:img1bggf];
    [self.contentView addSubview:singndBG];
    img1bggf.whc_SizeEqualView(singndBG).whc_CenterToView(CGPointZero, singndBG);

    [self.contentView addSubview:titLab];
    [self.contentView addSubview:gifcounlAB];
    [self.contentView addSubview:bView];
    [self.contentView addSubview:signdLab];
    
    img.whc_TopSpace(kScaleWidth(8)).whc_LeftSpace(0).whc_RightSpace(kScaleWidth(15)).whc_BottomSpace(kScaleWidth(30));
    titLab.whc_TopSpaceEqualViewOffset(img, 0).whc_LeftSpaceEqualView(img).whc_RightSpaceEqualView(img).whc_Height(kScaleWidth(21));
    singndBG.whc_SizeEqualView(titLab).whc_CenterToView(CGPointZero, titLab);
    img3.whc_Size(kScaleWidth(48), kScaleWidth(48)).whc_CenterXToView(0, img).whc_TopSpaceToView(0, titLab);
    img2.whc_CenterToView(CGPointZero, img3);
    gifcounlAB.whc_CenterXToView(0, titLab).whc_TopSpaceToView(0, img).whc_BottomSpace(0);
    bView.whc_SizeEqualView(img).whc_CenterToView(CGPointZero, img);
    signdLab.whc_Size(kScaleWidth(28), kScaleWidth(16)).whc_RightSpace(0).whc_TopSpace(0);
    
    
}

- (void)cellsetModel:(WQWFansteamSignListModel *)model :(NSString *)todayIndex{
    [self.qyParm_giftCountLab setText:[NSString stringWithFormat:@"礼物*%@",model.gift_number]];
    self.blackView.hidden = true;
    self.qyParm_signedLab.hidden = true;
    self.qyParm_lightImageView.hidden = true;
    if ([model.sign_in_flg isEqualToString:@"Y"]) {


        self.qyParm_titleLab.text = @"已签到";
        self.qyParm_titleLab.backgroundColor = [UIColor clearColor];
        self.qyParm_signedBg.hidden = true;
    }else{
        self.qyParm_signedBg.hidden = false;
        self.qyParm_titleLab.text = [NSString stringWithFormat:@"第%@天",[self backCNDay:model.sign_in_index]];
        if (model.sign_in_index.integerValue < todayIndex.integerValue) {
            self.blackView.hidden = false;
            self.qyParm_signedLab.hidden = false;
        }
        if (model.sign_in_index.integerValue == todayIndex.integerValue) {
            self.qyParm_lightImageView.hidden = false;
            
            [self.qyParm_lightImageView.layer addAnimation:[QYCLA_YZEGlobalTool qyFunc_backRoteAnimation] forKey:@""];

        }
    }
}

- (NSString *)backCNDay:(NSString *)str {
    NSArray *arr = @[@"一",@"二",@"三",@"四",@"五",@"六",@"七"];
    return arr[str.intValue-1];
}

- (void)layoutSubviews {
    [super layoutSubviews];

}

@end
