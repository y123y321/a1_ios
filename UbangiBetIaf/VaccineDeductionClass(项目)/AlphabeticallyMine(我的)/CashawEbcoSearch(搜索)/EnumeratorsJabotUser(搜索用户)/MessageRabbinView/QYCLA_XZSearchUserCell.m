
#import "QYCLA_XZSearchUserCell.h"
#import "QYCLA_UserRelationBaseModel.h"
#import "QYCLA_XZLevelLabelView.h"
#import "NSAttributedString+YYText.h"

@interface QYCLA_XZSearchUserCell ()

@property (strong, nonatomic) UIImageView *qyParm_userImgView;

@property (strong, nonatomic) UIImageView *qyParm_sexImgView;

@property (strong, nonatomic) UILabel *qyParm_nikeNameLabel;

@property (strong, nonatomic) YYLabel *qyParm_userNum;

@property (strong, nonatomic) QYCLA_XZLevelLabelView *qyParm_levelView;

@end

@implementation QYCLA_XZSearchUserCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self initUI];
        
    }
    return self;
}


- (void)initUI {
    self.contentView.backgroundColor = UIColor.clearColor;

    self.qyParm_userImgView = [[UIImageView alloc] init];
    self.qyParm_userImgView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:self.qyParm_userImgView];
    
    self.qyParm_sexImgView = [[UIImageView alloc] init];
    self.qyParm_sexImgView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:self.qyParm_sexImgView];
    
    self.qyParm_nikeNameLabel = [[UILabel alloc] init];
    self.qyParm_nikeNameLabel.textColor = kColor(0x2b273a);
    self.qyParm_nikeNameLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:self.qyParm_nikeNameLabel];
    
    self.qyParm_levelView = [[QYCLA_XZLevelLabelView alloc] init];
    [self.contentView addSubview:self.qyParm_levelView];
    
    self.qyParm_userNum = [[YYLabel alloc] init];
    self.qyParm_userNum.font = kGlobelRegularFont(14);
    [self.contentView addSubview:self.qyParm_userNum];
    
    
    
    
    float margin = kScaleWidth(10);
    CGSize imgSize = CGSizeMake(kScaleWidth(60), kScaleWidth(60));
    
    [self.qyParm_userImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.left.offset(margin);
        make.size.mas_equalTo(imgSize);
    }];
    
    
    [self.qyParm_levelView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_nikeNameLabel);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(70), kScaleWidth(20)));
        make.centerY.equalTo(self.qyParm_userImgView);

    }];
    
    [self.qyParm_nikeNameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_userImgView).offset(-kScaleWidth(5));
        make.left.equalTo(self.qyParm_userImgView.mas_right).offset(margin);
    }];
    
    [self.qyParm_sexImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_nikeNameLabel);
        make.left.equalTo(self.qyParm_nikeNameLabel.mas_right).offset(5);
    }];

    
    [self.qyParm_userNum mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_nikeNameLabel);
        make.bottom.equalTo(self.qyParm_userImgView).offset(kScaleWidth(5));
    }];
    
        [self.qyParm_userImgView qyFunc_cornerAllCornersWithCornerRadius:imgSize.height/2];

}

- (void)setQyParm_baseModel:(QYCLA_UserRelationBaseModel *)qyParm_baseModel {
    _qyParm_baseModel = qyParm_baseModel;
    
    _qyParm_sexImgView.image = kIMAGEMake([qyParm_baseModel.user_gender qyFunc_returnSexImageNamedWithUserGender]);

    _qyParm_nikeNameLabel.text = qyParm_baseModel.user_nickname;
    [_qyParm_levelView setLevle:qyParm_baseModel.user_rich_level qyParm_user_charm_level:qyParm_baseModel.user_charm_level];
    [_qyParm_userImgView qyFunc_setImageWithUrl:qyParm_baseModel.user_avatar];
    
    
    UIFont *numIdFont = kGlobelRegularFont(12);
    NSMutableAttributedString *numId = [[NSMutableAttributedString alloc] init];
    NSMutableAttributedString *blank = [[NSMutableAttributedString alloc] initWithString:@" "];





    if ([self.qyParm_baseModel.user_number qyFunc_isSpecialNumber]) {
        NSMutableAttributedString *attachText = [NSMutableAttributedString yy_attachmentStringWithContent:[QYCLA_Image qyFunc_imageNamed:kHMD("pretty_number_icon")] contentMode:UIViewContentModeScaleAspectFit attachmentSize:CGSizeMake(kNUMBERICONWIDTH, kNUMBERICONHEIGHT) alignToFont:numIdFont alignment:YYTextVerticalAlignmentCenter];

        [numId appendAttributedString:attachText];
        [numId appendAttributedString:blank];
    }
    
    
    YYTextContainer *yy_numId = [YYTextContainer containerWithSize:CGSizeMake(kWidth/2, MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)];
    [numId yy_appendString:kstrForMat(@"ID：", qyParm_baseModel.user_number)];


    numId.yy_color = kTitleColor666;
    numId.yy_font = numIdFont;
    
    _qyParm_userNum.textLayout = [YYTextLayout layoutWithContainer:yy_numId text:numId];
}

- (void)qyFunc_serarchStr:(NSString *)searchStr {
    if (!searchStr.isNotBlank) {
        return;
    }
    self.qyParm_nikeNameLabel.attributedText = [QYCLA_YZEGlobalTool qyFunc_stringWithHighLightSubstring:self.qyParm_nikeNameLabel.text substring:searchStr];
}

@end
