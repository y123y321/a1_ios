
#import "QYCLA_EditSayHiCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SayHiModel.h"


@interface QYCLA_EditSayHiCell()

@property(nonatomic, strong) QYCLA_BUserImageView *userImgView;
@property(nonatomic, strong) UIImageView *contentBG;

@property(nonatomic, strong) UIButton *leftBtn;
@property(nonatomic, strong) UILabel *contentLab;

@property(nonatomic, assign) BOOL haveData;


@property(nonatomic, strong) UILabel *botmLab;

@end


@implementation QYCLA_EditSayHiCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupView];
    }
    return self;
}


- (void)setupView {
    QYCLA_BUserImageView *userImg = [QYCLA_BUserImageView new];
    userImg.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:userImg];
    self.userImgView = userImg;
    userImg.layer.cornerRadius = kScaleWidth(24);
    userImg.layer.masksToBounds = true;
    
    userImg.whc_Size(kScaleWidth(48), kScaleWidth(48)).whc_RightSpace(kScaleWidth(20+16)).whc_TopSpace(kScaleWidth(8));
    MJWeakSelf

    UIImageView *centImg = [UIImageView new];
    self.contentBG = centImg;
    [self.contentView addSubview:centImg];
    centImg.userInteractionEnabled = true;
    [centImg addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithActionBlock:^(id  _Nonnull sender) {
        if (weakSelf.centerBlock) {
            weakSelf.centerBlock();
        }
    }]];
    
    
    UILabel *lab = [UILabel new];
    lab.numberOfLines = 0;
    lab.font = kGlobelRegularFont(14);
    self.contentLab = lab;
    [self.contentView addSubview:lab];
    
    UILabel *labbbb = [UILabel new];
    labbbb.font = kGlobelRegularFont(14);
    self.botmLab = labbbb;
    [self.contentView addSubview:labbbb];
    

    
    UIButton *lefBnt = [UIButton new];
    [lefBnt.titleLabel setFont:kGlobelRegularFont(10)];
    [lefBnt addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        if (weakSelf.leftBlock) {
            weakSelf.leftBlock();
        }
    }];
    self.leftBtn = lefBnt;
    [self.contentView addSubview:lefBnt];
    lefBnt.layer.cornerRadius = 8;
    lefBnt.layer.masksToBounds = true;

    
    YYAnimatedImageView *qyParm_voiceImageView = [[YYAnimatedImageView alloc] init];
    qyParm_voiceImageView.contentMode = UIViewContentModeScaleAspectFit;
    qyParm_voiceImageView.autoPlayAnimatedImage = NO;
    
    UIImage *image = [[YYFrameImage alloc] initWithImageDataArray:@[UIImagePNGRepresentation(kIMAGEMake(kHMD("sayhi_voice_1"))),UIImagePNGRepresentation(kIMAGEMake(kHMD("sayhi_voice_3"))),UIImagePNGRepresentation(kIMAGEMake(kHMD("sayhi_voice_2")))] oneFrameDuration:0.5 loopCount:10000];

    qyParm_voiceImageView.image = image;
    qyParm_voiceImageView.currentAnimatedImageIndex = 0;
    self.voiceImg = qyParm_voiceImageView;
    [self.contentView addSubview:qyParm_voiceImageView];
    
    labbbb.whc_Center(0, 0);
    
    lab.whc_RightSpaceToView(kScaleWidth(16), userImg).whc_WidthAuto().whc_Width(kScaleWidth(180)).whc_LessOrEqual().whc_CenterYToView(0, userImg).whc_HeightAuto();
    
    centImg.whc_LeftSpaceEqualViewOffset(lab, -kMargin16).whc_RightSpaceEqualViewOffset(lab, -kMargin16).whc_TopSpaceEqualViewOffset(lab, -kScaleWidth(10)).whc_BottomSpaceEqualViewOffset(lab, -kScaleWidth(10));
    
    lefBnt.whc_LeftSpace(kMargin16*2).whc_CenterYToView(0, userImg).whc_Size(45, 18);
    
    qyParm_voiceImageView.whc_Size(kScaleWidth(24), kScaleWidth(24)).whc_RightSpaceEqualViewOffset(centImg, kScaleWidth(12)).whc_CenterYToView(0, lab);

    UILabel *line = [UILabel new];
    line.backgroundColor = kLineColor;
    [self.contentView addSubview:line];
    line.whc_CenterX(0).whc_Size(kScaleWidth(311), 0.7).whc_TopSpaceToView(kScaleWidth(8), userImg);

    [userImg qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
    
    
//    UIView *linewview = [UIView new];
//    linewview.backgroundColor = kLineColor;
//    [view.contentView addSubview:linewview];
//    linewview.whc_CenterX(0).whc_Size(kScaleWidth(311), 0.5).whc_BottomSpace(0);

    
}


- (void)layoutSubviews {
    [super layoutSubviews];
}

- (void)fnsetdataModel:(QYCLA_SayHiModel *)model{
    self.voiceImg.hidden = true;
    self.contentLab.whc_RightSpaceToView(kScaleWidth(16), self.userImgView).whc_WidthAuto().whc_Width(kScaleWidth(190)).whc_LessOrEqual().whc_HeightAuto();
    self.userImgView.hidden = false;
    self.botmLab.text = @"";

    if (model == nil) {
        if (!self.isLast) {
            self.botmLab.textColor = kColor(0x389CFF);
            self.botmLab.text = @"点击添加 + ";
        }else{
            self.botmLab.textColor = kTitleColor999;
            self.botmLab.text = @"最多只可以添加五条内容哦~";
        }
        
        self.userImgView.hidden = true;
        
        self.haveData = false;
        self.leftBtn.hidden = true;
        
        
        
        self.contentLab.text = @"                                      ";

        
    }else{
        self.contentLab.textColor = kTitleColor222;
        if ([model.category isEqualToString:@"0"]) {

            self.contentLab.text = model.content;
        }else{
            self.voiceImg.hidden = false;
            self.contentLab.text = [NSString stringWithFormat:@"%@″",model.voice_duration];
            self.contentLab.whc_RightSpaceToView(kScaleWidth(24+8), self.userImgView).whc_Width(kScaleWidth(95)).whc_HeightAuto();
        }
        
        self.haveData = true;
        self.leftBtn.hidden = false;
        if ([model.status isEqualToString:@"0"]) {

            [self.leftBtn setTitle:@"审核中" forState:UIControlStateNormal];
            [self.leftBtn setTitleColor:kWhiteColor forState:UIControlStateNormal];
            [self.leftBtn setBackgroundColor:kColor(0x9E9AAD)];
        }else{
            [self.leftBtn setTitle:@"删除" forState:UIControlStateNormal];
            [self.leftBtn setTitleColor:kRed2Color forState:UIControlStateNormal];
            [self.leftBtn setBackgroundColor:[kRed2Color colorWithAlphaComponent:0.1]];
        }
    }
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
    self.contentBG.image = [UIImage new];

    if (model != nil) {
        if ([model.category isEqualToString:@"0"]) {
        }else{
            [self.contentBG setImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
                corner.radius = QQRadiusMake(kScaleWidth(20), 0, kScaleWidth(20), kScaleWidth(20));
                corner.fillColor = self.haveData?kBackgroundColor:kThemeColor;
            } size:self.contentBG.size]];
        }
    }
}


- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}

@end

