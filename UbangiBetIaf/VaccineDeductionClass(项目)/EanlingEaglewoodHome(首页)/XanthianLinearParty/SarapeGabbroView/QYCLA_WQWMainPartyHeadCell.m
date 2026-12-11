
#import "QYCLA_WQWMainPartyHeadCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HomeCategoryModel.h"

@interface QYCLA_WQWMainPartyHeadCell()

@property(nonatomic, weak) UIView *qyParm_bgView;

@property(nonatomic, weak) QYCLA_BUserImageView *roomCoverImg;
@property(nonatomic, weak) UIImageView *qyParm_lockImageView;

@property(nonatomic, weak) UILabel *qyParm_nameLab;
@property(nonatomic, weak) UIImageView *qyParm_categoryBtn;
@property(nonatomic, weak) UILabel *qyParm_countLab;
@property(nonatomic, strong) UIImageView *qyParm_pkTitle_ImgView;

@property(nonatomic, strong) SDAnimatedImageView *qyParm_pk_ImgView;
@property(nonatomic, strong) SDAnimatedImageView *qyParm_fireIconImg;



@end


@implementation QYCLA_WQWMainPartyHeadCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
        self.backgroundColor = [UIColor clearColor];
        self.contentView.backgroundColor = [UIColor clearColor];
    }
    return self;
}

- (void)setupUI {
    UIView *qyParm_bgView = [UIView new];
    self.qyParm_bgView = qyParm_bgView;
    [self addSubview:qyParm_bgView];
    qyParm_bgView.whc_Size(kScaleWidth(98), kScaleWidth(130)).whc_Center(0, 0);
    
    QYCLA_BUserImageView *qyParm_userImg = [[QYCLA_BUserImageView alloc] init];
    qyParm_userImg.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_userImg.layer.masksToBounds = YES;
    qyParm_userImg.layer.cornerRadius = kScaleWidth(12);
    [qyParm_bgView addSubview:qyParm_userImg];
    self.roomCoverImg = qyParm_userImg;

    UIButton *qyParm_maskView = [UIButton new];
    [qyParm_maskView setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = kRGBColor(0x000000, 0);
        graColor.toColor =  kRGBColor(0x000000, 0);
        graColor.type = QQGradualChangeTypeUpToDown;
    } size:CGSizeMake(self.width,  kScaleWidth(33)) cornerRadius:QQRadiusZero] forState:UIControlStateNormal];
    [qyParm_bgView addSubview:qyParm_maskView];
    
    qyParm_maskView.whc_LeftSpaceEqualView(qyParm_userImg).whc_RightSpaceEqualView(qyParm_userImg).whc_BottomSpaceEqualView(qyParm_userImg).whc_Height(kScaleWidth(33));
    qyParm_userImg.whc_Size(kScaleWidth(98), kScaleWidth(98)).whc_TopSpace(0).whc_CenterX(0);
    
    SDAnimatedImageView *qyParm_pk_ImgView = [[SDAnimatedImageView alloc]initWithImage:[SDAnimatedImage imageNamed:[kHMD("host_pkAnation")qyFunc_AppendGif]]];
    qyParm_pk_ImgView.contentMode = UIViewContentModeScaleAspectFill;

    [qyParm_bgView addSubview:qyParm_pk_ImgView];
    self.qyParm_pk_ImgView = qyParm_pk_ImgView;
    qyParm_pk_ImgView.hidden = true;

    
    UILabel *qyParm_nameLab = [UILabel new];
    qyParm_nameLab.textColor = kColor(0x1F1F1F);
    qyParm_nameLab.font = kGlobelMediumFont(14);
    qyParm_nameLab.textAlignment = NSTextAlignmentCenter;
    self.qyParm_nameLab = qyParm_nameLab;
    [qyParm_bgView addSubview:qyParm_nameLab];

    
    UIImageView *but = [UIImageView new];
    but.contentMode = UIViewContentModeScaleAspectFill;
    self.qyParm_categoryBtn = but;
    [qyParm_bgView addSubview:but];
        
    UIImageView *titleImg = [UIImageView new];
    titleImg.contentMode = UIViewContentModeScaleAspectFill;
    [qyParm_bgView addSubview:titleImg];
    self.qyParm_pkTitle_ImgView = titleImg;
    

    UIView *hotValueView = [[UIView alloc] init];
    hotValueView.backgroundColor = [UIColor clearColor];
    [qyParm_bgView addSubview:hotValueView];
    [hotValueView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(qyParm_userImg).offset(-kScaleWidth(2));
        make.height.offset(kScaleWidth(14));
        make.bottom.equalTo(qyParm_userImg).offset(-kScaleWidth(6));
    }];
    
    SDAnimatedImageView *img = [[SDAnimatedImageView alloc]initWithImage:[UIImage imageNamed:@"home_party_hot_icon"]];
    [hotValueView addSubview:img];
    self.qyParm_fireIconImg = img;
    [img mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(4));
        make.centerY.equalTo(hotValueView);
        make.height.offset(kScaleWidth(12));
        make.width.offset(kScaleWidth(12));
    }];
    
    UILabel *qyParm_onlineLab = [UILabel new];
    qyParm_onlineLab.textColor = kWhiteColor;
    qyParm_onlineLab.font = kGlobelDINABoldFont(10);
    self.qyParm_countLab = qyParm_onlineLab;
    [hotValueView addSubview:qyParm_onlineLab];
    [qyParm_onlineLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.equalTo(hotValueView);
        make.left.equalTo(img.mas_right).offset(kScaleWidth(4));
        make.right.offset(kScaleWidth(-7));
    }];
    
 
    UIImageView *qyParm_lockImageView = [[UIImageView alloc] init];
    qyParm_lockImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_room_home_lock_icon")];

    [qyParm_bgView addSubview:qyParm_lockImageView];
    self.qyParm_lockImageView = qyParm_lockImageView;
    qyParm_lockImageView.whc_SizeEqualView(qyParm_userImg).whc_CenterToView(CGPointZero, qyParm_userImg);

    
    titleImg.whc_RightSpace(0).whc_TopSpace(0).whc_Size(0, kScaleWidth(18));

    qyParm_nameLab.whc_LeftSpace(2).whc_RightSpace(2).whc_TopSpaceToView(0, qyParm_userImg).whc_BottomSpace(0);

    qyParm_pk_ImgView.whc_RightSpace(4).whc_CenterYToView(0, hotValueView).whc_Size(kScaleWidth(19) ,kScaleWidth(19));
    
    but.whc_Size(kScaleWidth(43), kScaleWidth(14)).whc_LeftSpaceEqualViewOffset(qyParm_userImg, kScaleWidth(4)).whc_TopSpaceEqualViewOffset(qyParm_userImg, kScaleWidth(4));
}


- (void)setDataModel:(QYCLA_HomeCategoryModel *)model{
    
    self.qyParm_nameLab.text = model.room_name;
    
    //交友的图标
    if (model.party_tag_bg.isNotBlank) {
        [self.qyParm_categoryBtn qyFunc_setImageWithUrl:model.party_tag_bg];
    }else{
        [self.qyParm_categoryBtn setImage:kIMAGEMake(kHMD("party_cat_tag"))];
    }

    self.qyParm_countLab.text = [self hotValueForStr:model.room_hot_value];

    self.qyParm_lockImageView.hidden = ![model.room_auth_flg isEqualToString:@"Y"];

    self.qyParm_pk_ImgView.hidden = ![model.in_pk_flg isEqualToString:@"Y"];

    [self.roomCoverImg qyFunc_setImagePlaceWithUrl:model.room_cover];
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

