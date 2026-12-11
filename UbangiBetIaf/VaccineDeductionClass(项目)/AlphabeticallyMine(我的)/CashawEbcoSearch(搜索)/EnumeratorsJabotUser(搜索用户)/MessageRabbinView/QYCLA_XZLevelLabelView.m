
#import "QYCLA_XZLevelLabelView.h"
#import "NSAttributedString+YYText.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_XZLevelLabelView ()

@property (strong, nonatomic) UIImageView *qyParm_jwImgView;

@property (strong, nonatomic) QYCLA_BUserBoxImageView *titleView;


@property (strong, nonatomic) UIImageView *qyParm_guildImgae;
@property (strong, nonatomic) UILabel *qyParm_guildLab;
@end

@implementation QYCLA_XZLevelLabelView

- (instancetype)init {
    if (self == [super init]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    self.qyParm_contentLabel = [[YYLabel alloc] init];
    [self addSubview:self.qyParm_contentLabel];
    
    [self.qyParm_contentLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self);
        make.centerY.equalTo(self);

    }];
    
    self.qyParm_jwImgView = [[UIImageView alloc] init];
    self.qyParm_jwImgView.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:self.qyParm_jwImgView];
    self.qyParm_jwImgView.size = CGSizeMake(kKnighthoodICONWIDTH, kKnighthoodICONHEIGHT);

    
    self.qyParm_guildImgae = [[UIImageView alloc]initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("user_info_guild_bg_img")]];
    self.qyParm_guildImgae.hidden = true;
    [self addSubview:self.qyParm_guildImgae];
    UILabel *qyParm_guildLab = [UILabel new];
    qyParm_guildLab.textColor = [UIColor whiteColor];
    qyParm_guildLab.font = kGlobelMediumFont(8);
    qyParm_guildLab.hidden = true;
    qyParm_guildLab.textAlignment = NSTextAlignmentCenter;
    [self addSubview:qyParm_guildLab];
    self.qyParm_guildLab = qyParm_guildLab;

    
    self.qyParm_guildImgae.whc_LeftSpaceToView(3, self.qyParm_contentLabel).whc_CenterYToView(0, self.qyParm_contentLabel);
    CGFloat imgW = kScaleWidth(54);
    CGFloat qyParm_imgH = kScaleWidth(16);
    self.qyParm_guildImgae.whc_Size(imgW, qyParm_imgH);

    
    self.qyParm_guildLab.whc_CenterYToView(0, self.qyParm_guildImgae).whc_LeftSpaceEqualViewOffset(self.qyParm_guildImgae, kScaleWidth(14)).whc_RightSpaceEqualViewOffset(self.qyParm_guildImgae, kScaleWidth(5)).whc_HeightEqualView(self.qyParm_guildImgae);

    
    self.titleView = [[QYCLA_BUserBoxImageView alloc] init];
    self.titleView.contentMode = UIViewContentModeScaleAspectFit;
    [self addSubview:self.titleView];
    
    self.titleView.whc_LeftSpaceToView(2, self.qyParm_contentLabel).whc_CenterYToView(0, self.qyParm_contentLabel).whc_Size(kScaleWidth(60), kScaleWidth(18));

    self.titleView.hidden = true;
}

- (void)setLevle:(NSString *)levle qyParm_user_charm_level:(NSString *)meili {
    
    UIFont *nicknameFont = kGlobelRegularFont(11);
    
    NSMutableAttributedString *nicknameBase = [[NSMutableAttributedString alloc] init];
    
    NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];




    
    
    
    NSMutableAttributedString *qyParm_rich = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:[levle  qyFunc_returnRichLevelImageName]] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kLEVELICONWIDTH, kLEVELICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
    [nicknameBase appendAttributedString:qyParm_rich];
    
    [nicknameBase appendAttributedString:blank];
    
    NSMutableAttributedString *qyParm_charm = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:[meili qyFunc_returnCharmLevelImageName]] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kLEVELICONWIDTH, kLEVELICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
    [nicknameBase appendAttributedString:qyParm_charm];
    
    
    YYTextContainer *nicknameContainer = [YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(260), MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)];
    
    self.qyParm_contentLabel.textLayout = [YYTextLayout layoutWithContainer:nicknameContainer text:nicknameBase];
    self.size = self.qyParm_contentLabel.textLayout.textBoundingSize;
}



- (void)setLevle:(NSString *)levle qyParm_user_charm_level:(NSString *)meili KnighthoodUrl:(nonnull NSString *)knighthoodurl qyParm_userNum:(NSString *)qyParm_userNum role:(NSString *)role medal:(NSString *)meidal qyParm_isNew:(NSString *)qyParm_isNew{
    [self.qyParm_contentLabel mas_updateConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];

    [self setLevle:levle qyParm_user_charm_level:meili KnighthoodUrl:knighthoodurl qyParm_userNum:qyParm_userNum role:role medal:meidal qyParm_isNew:qyParm_isNew titleUrl:@""];




}
- (void)setLevle:(NSString *)levle qyParm_user_charm_level:(NSString *)meili KnighthoodUrl:(nonnull NSString *)knighthoodurl qyParm_userNum:(NSString *)qyParm_userNum role:(NSString *)role medal:(NSString *)meidal qyParm_isNew:(NSString *)qyParm_isNew titleUrl:(NSString *)titleUrl{

    UIFont *nicknameFont = kGlobelRegularFont(11);
    
    NSMutableAttributedString *nicknameBase = [[NSMutableAttributedString alloc] init];
    
    NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];




    
    CGFloat left = 0;
    
    if (meidal.isNotBlank) {
        UIImage *qyParm_img;
        if ([meidal isEqualToString:kHMD("gold")]) {

            qyParm_img = [QYCLA_Image qyFunc_imageNamed:kHMD("medal_gold")];

        } else if ([meidal isEqualToString:kHMD("silver")]) {

            qyParm_img = [QYCLA_Image qyFunc_imageNamed:kHMD("medal_silver")];

        } else if ([meidal isEqualToString:kHMD("bronze")]) {

            qyParm_img = [QYCLA_Image qyFunc_imageNamed:kHMD("medal_bronze")];

        }
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:qyParm_img contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kScaleWidth(24), kScaleWidth(24)) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nicknameBase appendAttributedString:attachText];
        [nicknameBase appendAttributedString:blank];
        left += kScaleWidth(24) + kScaleWidth(3);
    }
    
    if ([role qyFunc_returnUserRoleIcon].isNotBlank) {
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:[role qyFunc_returnUserRoleIcon]] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kUSERROLEICONWIDTH, kUSERROLEICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nicknameBase appendAttributedString:attachText];
        [nicknameBase appendAttributedString:blank];
        left += kUSERROLEICONWIDTH + kScaleWidth(3);
    }
    
    if ([qyParm_isNew isEqualToString:@"Y"]) {




        CGFloat newIconH = kNEWUSERICONHEIGHT;
        CGFloat newIconW = kNEWUSERICONWIDTH;
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[NSString qyFunc_backMenxinImg:self.qyParm_user_agent_category] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(newIconW, newIconH) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];

        [nicknameBase appendAttributedString:attachText];
        [nicknameBase appendAttributedString:blank];
        left += kNEWUSERICONWIDTH + kScaleWidth(3);
    }
    
    if ([qyParm_userNum qyFunc_isSpecialNumber]) {
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:kHMD("pretty_number_icon")] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kNUMBERICONWIDTH, kNUMBERICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];

        [nicknameBase appendAttributedString:attachText];
        [nicknameBase appendAttributedString:blank];
        left += kNUMBERICONWIDTH + kScaleWidth(3);
    }
    
    self.qyParm_jwImgView.hidden = YES;
    if (knighthoodurl.isNotBlank) {
        self.qyParm_jwImgView.hidden = NO;
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:self.qyParm_jwImgView contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kKnighthoodICONWIDTH, kKnighthoodICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nicknameBase appendAttributedString:attachText];
        [nicknameBase appendAttributedString:blank];
        [self.qyParm_jwImgView qyFunc_setImageWithUrl:knighthoodurl];
    }else{
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[UIImage new] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(1, kKnighthoodICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nicknameBase appendAttributedString:attachText];
    }
    
    NSMutableAttributedString *qyParm_rich = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:[levle  qyFunc_returnRichLevelImageName]] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kLEVELICONWIDTH, kLEVELICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
    [nicknameBase appendAttributedString:qyParm_rich];
    
    [nicknameBase appendAttributedString:blank];
    
    NSMutableAttributedString *qyParm_charm = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:[meili qyFunc_returnCharmLevelImageName]] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kLEVELICONWIDTH, kLEVELICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
    [nicknameBase appendAttributedString:qyParm_charm];
    
    
    if (titleUrl.isNotBlank) {
        [self.titleView qyFunc_setImageWithUrl:titleUrl];
        self.titleView.hidden = false;
    }else{
        self.titleView.hidden = true;
    }
    
    YYTextContainer *nicknameContainer = [YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(300), MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)];
    
    self.qyParm_contentLabel.textLayout = [YYTextLayout layoutWithContainer:nicknameContainer text:nicknameBase];
    
    self.size = CGSizeMake(self.qyParm_contentLabel.textLayout.textBoundingSize.width + (self.titleView.hidden?0:kScaleWidth(60)+2), self.qyParm_contentLabel.textLayout.textBoundingSize.height);
}


- (void)setLevle:(NSString *)levle qyParm_user_charm_level:(NSString *)meili KnighthoodUrl:(nonnull NSString *)knighthoodurl{
    [self setLevle:levle qyParm_user_charm_level:meili KnighthoodUrl:knighthoodurl titleUrl:@""];




}

- (void)setLevle:(NSString *)levle KnighthoodUrl:(NSString *)knighthoodurl{
        
    
    UIFont *nicknameFont = kGlobelRegularFont(20);
    
    NSMutableAttributedString *nicknameBase = [[NSMutableAttributedString alloc] init];
    
    NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];




    
    self.qyParm_jwImgView.hidden = YES;
    if (knighthoodurl.isNotBlank) {
        self.qyParm_jwImgView.hidden = NO;
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:self.qyParm_jwImgView contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kKnighthoodICONWIDTH, kKnighthoodICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nicknameBase appendAttributedString:attachText];
        [nicknameBase appendAttributedString:blank];
        [self.qyParm_jwImgView qyFunc_setImageWithUrl:knighthoodurl];
    }else{
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[UIImage new] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(1, kKnighthoodICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nicknameBase appendAttributedString:attachText];
    }

    
    
    NSMutableAttributedString *qyParm_rich = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:[levle  qyFunc_returnRichLevelImageName]] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kLEVELICONWIDTH, kLEVELICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
    [nicknameBase appendAttributedString:qyParm_rich];
    
    [nicknameBase appendAttributedString:blank];
    
//    NSMutableAttributedString *qyParm_charm = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:@""] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kLEVELICONWIDTH, kLEVELICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
//    [nicknameBase appendAttributedString:qyParm_charm];
    
    
    self.titleView.hidden = true;
    
    
    YYTextContainer *nicknameContainer = [YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(300), MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)];
    YYTextLayout *latout = [YYTextLayout layoutWithContainer:nicknameContainer text:nicknameBase];
    self.qyParm_contentLabel.textLayout = latout;
    
    self.size = CGSizeMake(self.qyParm_contentLabel.textLayout.textBoundingSize.width + (self.titleView.hidden?0:kScaleWidth(60)+2), self.qyParm_contentLabel.textLayout.textBoundingSize.height);
}

    
- (void)setLevle:(NSString *)levle qyParm_user_charm_level:(NSString *)meili KnighthoodUrl:(NSString *)knighthoodurl titleUrl:(NSString *)titleUrl{
        
    
    UIFont *nicknameFont = kGlobelRegularFont(20);
    
    NSMutableAttributedString *nicknameBase = [[NSMutableAttributedString alloc] init];
    
    NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];

    self.qyParm_jwImgView.hidden = YES;
    if (knighthoodurl.isNotBlank) {
        self.qyParm_jwImgView.hidden = NO;
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:self.qyParm_jwImgView contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(kKnighthoodICONWIDTH, kKnighthoodICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nicknameBase appendAttributedString:attachText];
        [nicknameBase appendAttributedString:blank];
        [self.qyParm_jwImgView qyFunc_setImageWithUrl:knighthoodurl];
    }else{
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[UIImage new] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(1, kKnighthoodICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nicknameBase appendAttributedString:attachText];
    }

    if (levle.isNotBlank){
        NSMutableAttributedString *qyParm_rich = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:[levle  qyFunc_returnRichLevelImageName]] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kLEVELICONWIDTH, kLEVELICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nicknameBase appendAttributedString:qyParm_rich];
        [nicknameBase appendAttributedString:blank];

    }else{
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[UIImage new] contentMode:UIViewContentModeScaleAspectFill attachmentSize:CGSizeMake(1, kKnighthoodICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
        [nicknameBase appendAttributedString:attachText];
    }
    
   
    
    
    NSMutableAttributedString *qyParm_charm = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:[meili qyFunc_returnCharmLevelImageName]] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kLEVELICONWIDTH, kLEVELICONHEIGHT) alignToFont:nicknameFont alignment:YYTextVerticalAlignmentCenter];
    [nicknameBase appendAttributedString:qyParm_charm];
    
    
    if (titleUrl.isNotBlank) {
        [self.titleView qyFunc_setImageWithUrl:titleUrl];
        self.titleView.hidden = false;
    }else{
        self.titleView.hidden = true;
    }
    
    
    YYTextContainer *nicknameContainer = [YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(300), MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)];
    YYTextLayout *latout = [YYTextLayout layoutWithContainer:nicknameContainer text:nicknameBase];
    self.qyParm_contentLabel.textLayout = latout;
    
    self.size = CGSizeMake(self.qyParm_contentLabel.textLayout.textBoundingSize.width + (self.titleView.hidden?0:kScaleWidth(60)+2), self.qyParm_contentLabel.textLayout.textBoundingSize.height);
}

- (void)setGuildShow:(NSString *)name withImg:(NSString *)url{
    if (!name.isNotBlank) {
        return;
    }

    self.qyParm_guildImgae.hidden = false;
    self.qyParm_guildLab.hidden = false;
    self.qyParm_guildLab.text = name;
    self.titleView.whc_LeftSpaceToView(3, self.qyParm_guildImgae);
    self.size = CGSizeMake(self.size.width+kScaleWidth(60)+4, self.size.height);
    if (url.isNotBlank) {
        [self.qyParm_guildImgae qyFunc_setImageWithUrl:url];
    }

}

- (UIImage*)imageWithColor:(UIColor*)color{
    
    CGRect rect = CGRectMake(0.0f, 0.0f, 1.0f, 1.0f);
    UIGraphicsBeginImageContext(rect.size);
    
    [color set];
    UIRectFill(CGRectMake(0, 0, rect.size.width, rect.size.height));
    
    UIImage* image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    return image;
}


- (NSString *)qyParm_user_agent_category{
    if (!_qyParm_user_agent_category) {
        _qyParm_user_agent_category = @"";

    }
    return _qyParm_user_agent_category;
}


@end
