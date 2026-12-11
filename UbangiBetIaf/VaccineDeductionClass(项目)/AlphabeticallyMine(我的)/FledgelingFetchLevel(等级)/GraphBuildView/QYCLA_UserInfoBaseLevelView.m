
#import "QYCLA_UserInfoBaseLevelView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_UserInfoBaseLevelView()

@property (nonatomic, strong) UIImageView *qyParm_jwImg;
@property (nonatomic, strong) UIImageView *qyParm_richImg;
@property (nonatomic, strong) UIImageView *qyParm_charmImg;


@property (nonatomic, strong) UIImageView *qyParm_prettyImg;

@property (strong, nonatomic) UIImageView *qyParm_guildImgae;
@property (strong, nonatomic) UILabel *qyParm_guildLab;

@property (strong, nonatomic) QYCLA_BUserBoxImageView *titleView;

@end

@implementation QYCLA_UserInfoBaseLevelView

- (instancetype)init {
    if (self = [super init]) {
        [self addSubview:self.qyParm_prettyImg];
        [self addSubview:self.qyParm_jwImg];
        [self addSubview:self.qyParm_richImg];
        [self addSubview:self.qyParm_charmImg];
        self.qyParm_guildImgae = [[UIImageView alloc]init];
        self.qyParm_guildImgae.hidden = true;
        [self addSubview:self.qyParm_guildImgae];
        UILabel *qyParm_guildLab = [UILabel new];
        qyParm_guildLab.textColor = [UIColor whiteColor];
        qyParm_guildLab.font = kGlobelRegularFont(9);
        qyParm_guildLab.hidden = true;
        qyParm_guildLab.textAlignment = NSTextAlignmentCenter;
        [self addSubview:qyParm_guildLab];
        self.qyParm_guildLab = qyParm_guildLab;
    
        [self addSubview:self.titleView];
        self.titleView.hidden = true;
        
        self.qyParm_prettyImg.whc_LeftSpace(2).whc_Size(kNUMBERICONWIDTH, kNUMBERICONHEIGHT).whc_CenterY(0);
        self.qyParm_jwImg.whc_LeftSpaceToView(4, self.qyParm_prettyImg).whc_Size(kKnighthoodICONWIDTH, kKnighthoodICONHEIGHT).whc_CenterY(0);
        self.qyParm_richImg.whc_LeftSpaceToView(1, self.qyParm_jwImg).whc_CenterY(0).whc_Size(kLEVELICONWIDTH, kLEVELICONHEIGHT);
        self.qyParm_charmImg.whc_LeftSpaceToView(4, self.qyParm_richImg).whc_SizeEqualView(self.qyParm_richImg).whc_CenterY(0);
        [self setFrame:CGRectMake(0, 0,kNUMBERICONWIDTH+4+ kScaleWidth(23)+18+2*kLEVELICONWIDTH, kScaleWidth(25))];
        
        
        self.qyParm_guildImgae.whc_LeftSpaceToView(4, self.qyParm_charmImg).whc_CenterYToView(0, self.qyParm_charmImg);
        CGFloat imgW = kScaleWidth(60);
        CGFloat qyParm_imgH = kScaleWidth(18);
        self.qyParm_guildImgae.whc_Size(imgW, qyParm_imgH);
        self.qyParm_guildImgae.image = [QYCLA_Image qyFunc_imageNamed:kHMD("user_info_guild_bg_img")];

        self.qyParm_guildLab.whc_CenterYToView(0, self.qyParm_guildImgae).whc_LeftSpaceEqualViewOffset(self.qyParm_guildImgae, kScaleWidth(18)).whc_RightSpaceEqualViewOffset(self.qyParm_guildImgae, kScaleWidth(5)).whc_HeightEqualView(self.qyParm_guildImgae);
        
        self.titleView.whc_LeftSpaceToView(4, self.qyParm_guildImgae).whc_CenterYToView(0, self.qyParm_charmImg).whc_Size(imgW, qyParm_imgH);
    }
    return self;
}

- (void)setQyParm_levelImg:(NSString *)qyParm_rich qyParm_charm:(NSString *)qyParm_charm jw:(NSString *)jw{

    [self setQyParm_levelImg:qyParm_rich qyParm_charm:qyParm_charm jw:jw qyParm_num:kHMD("232212131231231231")];

}

- (void)setQyParm_levelImg:(NSString *)qyParm_rich qyParm_charm:(NSString *)qyParm_charm jw:(NSString *)jw qyParm_num:(NSString *)user_num{

    self.qyParm_richImg.image = [QYCLA_Image qyFunc_imageNamed:[qyParm_rich qyFunc_returnRichLevelImageName]];
    self.qyParm_charmImg.image = [QYCLA_Image qyFunc_imageNamed:[qyParm_charm qyFunc_returnCharmLevelImageName]];

    
    if ([user_num qyFunc_isSpecialNumber]) {
        self.qyParm_prettyImg.hidden = false;
        self.qyParm_prettyImg.whc_Width(kNUMBERICONWIDTH);
        self.qyParm_jwImg.whc_LeftSpaceToView(4, self.qyParm_prettyImg);
        if (jw && jw.isNotBlank) {

            [self.qyParm_jwImg qyFunc_setImageWithUrl:jw];
            self.qyParm_jwImg.whc_Width(kKnighthoodICONWIDTH);
            self.qyParm_richImg.whc_LeftSpaceToView(4, self.qyParm_jwImg);
        }else{
            self.qyParm_jwImg.whc_Width(0);
            self.qyParm_richImg.whc_LeftSpaceToView(4, self.qyParm_prettyImg);
        }
    }else{
        self.qyParm_prettyImg.hidden = true;
        self.qyParm_prettyImg.whc_Width(0);
        if (jw && jw.isNotBlank) {

            [self.qyParm_jwImg qyFunc_setImageWithUrl:jw];
            self.qyParm_jwImg.whc_LeftSpace(2);
            self.qyParm_jwImg.whc_Width(kKnighthoodICONWIDTH);
            self.qyParm_richImg.whc_LeftSpaceToView(4, self.qyParm_jwImg);
        }else{
            self.qyParm_jwImg.whc_Width(0);
            self.qyParm_richImg.whc_LeftSpace(2);
        }
    }

}

- (void)setGuildShow:(NSString *)name{
    if (name.isNotBlank) {
        self.qyParm_guildImgae.hidden = false;
        self.qyParm_guildLab.hidden = false;
        
        self.qyParm_guildLab.text = name;
        
    }
}
- (void)setTitleSoure:(NSString *)qyParm_user_title_source{
    if (qyParm_user_title_source.isNotBlank) {

        [self.titleView qyFunc_setImageWithUrl:qyParm_user_title_source];

        self.titleView.hidden = false;
        if (self.qyParm_guildLab.hidden) {
            self.titleView.whc_LeftSpaceToView(4, self.qyParm_charmImg);
        }
    }
}


- (UIImageView *)qyParm_prettyImg{
    if (!_qyParm_prettyImg) {
        _qyParm_prettyImg = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("pretty_number_icon")]];

    }
    return _qyParm_prettyImg;
}

- (UIImageView *)qyParm_jwImg{
    if (!_qyParm_jwImg) {
        _qyParm_jwImg = [UIImageView new];
        _qyParm_jwImg.contentMode = UIViewContentModeScaleAspectFill;
    }
    return _qyParm_jwImg;
}
- (UIImageView *)qyParm_richImg{
    if (!_qyParm_richImg) {
        _qyParm_richImg = [UIImageView new];
    }
    return _qyParm_richImg;
}
- (UIImageView *)qyParm_charmImg{
    if (!_qyParm_charmImg) {
        _qyParm_charmImg = [UIImageView new];
    }
    return _qyParm_charmImg;
}

- (QYCLA_BUserBoxImageView *)titleView{
    if (!_titleView) {
        _titleView = [[QYCLA_BUserBoxImageView alloc] init];
        _titleView.contentMode = UIViewContentModeScaleAspectFit;
    }
    return _titleView;
}

@end

