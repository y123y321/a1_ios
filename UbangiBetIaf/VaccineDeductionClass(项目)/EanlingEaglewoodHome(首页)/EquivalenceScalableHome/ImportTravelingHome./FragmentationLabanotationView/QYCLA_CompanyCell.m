
#import "QYCLA_CompanyCell.h"
#import "QYCLA_YZESkillSharingVoiceView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_SkillSharingHomeModel.h"




@implementation WQWCompanyCategoryDetailCell


- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    
    UILabel *lab = [UILabel new];
    self.qyParm_titleLab = lab;
    lab.font = kGlobelRegularFont(10);
    lab.textColor = kTitleColor666;
    [self.contentView addSubview:lab];
    lab.textAlignment = NSTextAlignmentCenter;
    [lab whc_AutoSize:0 top:0 right:0 bottom:0];
}


- (void)layoutSubviews{
    [super layoutSubviews];
    [self.contentView updateCornerRadius:^(QQCorner *corner) {
        corner.radius = QQRadiusMakeSame(kScaleWidth(3));
        corner.fillColor = kLineColor;
    }];
}


@end

@interface QYCLA_CompanyCell()<UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>
@property (nonatomic, strong) UIView *qyParm_bgView;


@property (nonatomic, strong) QYCLA_BUserImageView *qyParm_headImg;
@property (nonatomic, strong) UILabel *qyParm_nameLab;

@property (nonatomic, strong) UICollectionView *qyParm_categoryCollectionView;

@property (nonatomic, strong) UILabel *qyParm_coinLab;
@property (nonatomic, strong) UILabel *qyParm_categoryLab;
@property (nonatomic, weak) QYCLA_YZESkillSharingVoiceView *qyParm_voiceView;
@property (nonatomic, strong) UILabel *qyParm_bottomLab;

@property (nonatomic, strong) UIButton *qyParm_subtitleBtn;


@property (strong, nonatomic) UIImageView *qyParm_sexImg;
@property (strong, nonatomic) UILabel *qyParm_sexLab;

@property (strong, nonatomic) UILabel *qyParm_onlineLab;
@property (nonatomic, strong) UIImageView *qyParm_onlineImg;


@property(nonatomic, strong) NSArray *qyParm_titleArr;


@property (nonatomic, strong) UIImageView *qyParm_categoryImg;
@property(nonatomic, strong) UIView *qyParm_roomBgView;
@property(nonatomic, strong) UILabel *qyParm_roomTypeLab;
@property(nonatomic, strong) UILabel *qyParm_fiveLab;


@end

@implementation QYCLA_CompanyCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
    }
    return self;
}



- (void)touchRight {
    self.qyParm_yueBlock();
}
- (void)setupUI {
    __block UIView *qyParm_bgView = [UIView new];
    [self.contentView addSubview:qyParm_bgView];
    self.qyParm_bgView = qyParm_bgView;
    
    UILabel *lab3 = [UILabel new];
    lab3.font = kGlobelRegularFont(10);
    lab3.textColor = [UIColor whiteColor];
    self.qyParm_sexLab = lab3;

    self.qyParm_sexImg = [UIImageView new];
    [qyParm_bgView addSubview:self.qyParm_sexImg];
    [qyParm_bgView addSubview:lab3];

    self.qyParm_headImg = [[QYCLA_BUserImageView alloc]init];
    self.qyParm_headImg.contentMode = UIViewContentModeScaleAspectFill;
    UILabel *qyParm_nameLab = [[UILabel alloc]init];
    [qyParm_nameLab setFont:kGlobelMediumFont(14)];
    [qyParm_nameLab setTextColor:kTitleColor222];
    self.qyParm_nameLab = qyParm_nameLab;
    
    
    UIImageView *onlineImg = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.fillColor = kGreenColor;
        corner.radius = QQRadiusMakeSame(4);
        corner.borderColor = kWhiteColor;
        corner.borderWidth = 0.5;
    } size:CGSizeMake(8, 8)]];
    
    self.qyParm_onlineImg = onlineImg;
    
    UILabel *cateLab = [UILabel new];
    [cateLab setFont:kGlobelRegularFont(10)];
    [cateLab setTextColor:kTitleColor666];
    self.qyParm_categoryLab = cateLab;
    
    UILabel *cateLab2 = [UILabel new];
    [cateLab2 setFont:kGlobelRegularFont(10)];
    [cateLab2 setTextColor:kTitleColor666];
    self.qyParm_bottomLab = cateLab2;

    UILabel *cateLab5 = [UILabel new];
    [cateLab5 setFont:kGlobelRegularFont(7)];
    [cateLab5 setTextColor:kWhiteColor];
    cateLab5.backgroundColor = kPinkColor;
    cateLab5.text = @"  5分钟响应  ";
    self.qyParm_fiveLab = cateLab5;

    
    UILabel *qyParm_coinLab = [UILabel new];
    self.qyParm_coinLab = qyParm_coinLab;
    UILabel *qyParm_coinLab2 = [UILabel new];
    
    
    self.qyParm_onlineLab = qyParm_coinLab2;
    
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(kScaleWidth(44), kScaleWidth(18));
    layout.minimumInteritemSpacing = kScaleWidth(8);
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
    collectionView.backgroundColor = kWhiteColor;
    [collectionView registerClass:[WQWCompanyCategoryDetailCell class] forCellWithReuseIdentifier:kHMD("WQWCompanyCategoryDetailCell")];

    [qyParm_bgView addSubview:collectionView];
    self.qyParm_categoryCollectionView = collectionView;


    self.qyParm_categoryImg = [UIImageView new];
    self.qyParm_categoryImg.contentMode = UIViewContentModeScaleAspectFill;
    [qyParm_bgView addSubview:self.qyParm_headImg];
    [qyParm_bgView addSubview:self.qyParm_categoryImg];
    [qyParm_bgView addSubview:self.qyParm_nameLab];
    [qyParm_bgView addSubview:self.qyParm_coinLab];
    [qyParm_bgView addSubview:self.qyParm_categoryLab];
    [qyParm_bgView addSubview:self.qyParm_bottomLab];
    [qyParm_bgView addSubview:self.qyParm_onlineLab];
    [qyParm_bgView addSubview:cateLab5];
    [qyParm_bgView addSubview:onlineImg];

    

    QYCLA_YZESkillSharingVoiceView *qyParm_voiceView = [[QYCLA_YZESkillSharingVoiceView alloc] initWithFrame:CGRectMake(kScaleWidth(88-63)/2+ kScaleWidth(16), kScaleWidth(84), kScaleWidth(63), kScaleWidth(18))];
    [qyParm_bgView addSubview:qyParm_voiceView];
    self.qyParm_voiceView = qyParm_voiceView;
    
    


    MJWeakSelf
    qyParm_voiceView.qyParm_playHandler = ^{
        [weakSelf qyFunc_playVoice];
    };

    
    
    self.qyParm_headImg.whc_LeftSpace(kScaleWidth(8)).whc_CenterY(0).whc_Size(kScaleWidth(100), kScaleWidth(100));
    
    onlineImg.whc_RightSpaceEqualViewOffset(self.qyParm_headImg, 5).whc_TopSpaceEqualViewOffset(self.qyParm_headImg, 5);
    
    self.qyParm_nameLab.whc_LeftSpaceToView(kScaleWidth(8), self.qyParm_headImg).whc_TopSpaceEqualViewOffset(self.qyParm_headImg, 5).whc_WidthAuto().whc_Width(kScaleWidth(120)).whc_LessOrEqual();
    
    self.qyParm_sexImg.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_Size(kScaleWidth(13), kScaleWidth(13)).whc_TopSpaceToView(kScaleWidth(8), self.qyParm_nameLab);
    lab3.whc_LeftSpaceToView(2, self.qyParm_sexImg).whc_CenterYToView(0, self.qyParm_sexImg);
    
    self.qyParm_onlineLab.whc_CenterYToView(0, lab3).whc_LeftSpaceToView(kScaleWidth(8), lab3);

    
    [qyParm_bgView addSubview:self.qyParm_categoryImg];
    self.qyParm_categoryImg.whc_LeftSpaceToView(8, self.qyParm_nameLab).whc_Size(kScaleWidth(50), kScaleWidth(12)).whc_CenterYToView(0, self.qyParm_nameLab);
    
    cateLab5.whc_LeftSpaceToView(6, self.qyParm_categoryImg).whc_CenterYToView(0, self.qyParm_categoryImg).whc_Height(kScaleWidth(14));
    
    
    UIView *roomview = [UIView new];
    [qyParm_bgView addSubview:roomview];

    UIImageView *imbgggg = [UIImageView new];
    
    imbgggg.image = [UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor =kColor(0xFF97C4);
        graColor.toColor = kColor(0xCC8FFF);
        graColor.type = QQGradualChangeTypeLeftToRight;
    } size:CGSizeMake(kScaleWidth(52), kScaleWidth(14)) cornerRadius:QQRadiusMakeSame(kScaleWidth(7))];
    [roomview addSubview:imbgggg];
    imbgggg.whc_Center(0, 0);
    
    roomview.whc_LeftSpaceToView(6, self.qyParm_nameLab).whc_CenterYToView(0, self.qyParm_categoryImg).whc_Size(kScaleWidth(52), kScaleWidth(14));
    
    SDAnimatedImageView *bgimgg = [SDAnimatedImageView new];
    [bgimgg setImage:[SDAnimatedImage imageNamed:[kHMD("home_roomtype_bg")qyFunc_AppendGif]]];

    [roomview addSubview:bgimgg];
    
    UILabel *cateLab232322 = [UILabel new];
    [cateLab232322 setFont:kGlobelMediumFont(8)];
    [cateLab232322 setTextColor:kWhiteColor];
    cateLab232322.textAlignment = NSTextAlignmentCenter;
    self.qyParm_roomTypeLab = cateLab232322;
    [roomview addSubview:cateLab232322];

    bgimgg.whc_Size(kScaleWidth(10), kScaleWidth(6)).whc_RightSpace(5).whc_CenterY(0);
    cateLab232322.whc_LeftSpace(2).whc_RightSpaceToView(0, bgimgg).whc_CenterY(0);
    
    roomview.hidden = true;
    self.qyParm_roomBgView  = roomview;
    
    
    
    collectionView.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_TopSpaceToView(8, lab3).whc_RightSpace(3).whc_Height(kScaleWidth(18));
    self.qyParm_bottomLab.whc_LeftSpaceEqualView(self.qyParm_nameLab).whc_TopSpaceToView(8, collectionView).whc_RightSpace(3);
    
    
        
    
    [qyParm_bgView whc_AutoSize:kScaleWidth(16) top:kScaleWidth(8) right:kScaleWidth(16) bottom:kScaleWidth(8)];
    
        
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.01 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        qyParm_bgView.layer.borderWidth = 1;
        qyParm_bgView.layer.borderColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:1.0].CGColor;
        qyParm_bgView.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
        qyParm_bgView.layer.cornerRadius = 9;
        qyParm_bgView.layer.shadowColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:0.02].CGColor;
        qyParm_bgView.layer.shadowOffset = CGSizeMake(0,0);
        qyParm_bgView.layer.shadowOpacity = 1;
        qyParm_bgView.layer.shadowRadius = 4;
    });
    [self.qyParm_headImg qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    [cateLab5 qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(7)];

}

- (void)layoutSubviews{
    [super layoutSubviews];
}
- (void)refresh:(YZESkillSharingCategoryUserModel *)model {
    _qyParm_sexImg.image = kIMAGEMake([model.user_gender qyFunc_returnSexImageNamedWithUserGender]);

    if ([model.user_gender isEqualToString:kMale]) {


        self.qyParm_sexLab.textColor = kColor(0x3EC6FF);
    }else{
        self.qyParm_sexLab.textColor = kPinkColor;
    }

    [self.qyParm_sexLab setText:[model.user_birth qyFunc_returnAgeWithUserBirth]];

    [self.qyParm_headImg qyFunc_setImageUserWithUrl:model.user_avatar];
    [self.qyParm_nameLab setText:model.user_nickname];
    
    [self.qyParm_categoryImg setImage:kIMAGEMake([model.technician_level qyFunc_returnSkillLevelImageName2:model.user_gender])];
    
    
    self.qyParm_fiveLab.hidden = ![model.technician_user_five_response isEqualToString:@"Y"];


    if (kISTechnician) {
        self.qyParm_fiveLab.hidden = true;
    }

}

- (void)setDataModel:(YZESkillSharingCategoryUserModel *)model :(BOOL)needPrice{
    [self refresh:model];
    

    
    
    
    
    
    NSMutableAttributedString *attr2  = [NSMutableAttributedString new];
    
    
    if ([model.user_online_flg isEqualToString:@"Y"]) {


        self.qyParm_onlineImg.hidden = false;
    }else{
        self.qyParm_onlineImg.hidden = true;
    }

    UIColor *geColor = kPinkColor;
    if ([model.user_gender isEqualToString:kMale]) {

        geColor = kColor(0x3EC6FF);
    }
    if (model.user_sound_type.isNotBlank) {
        attr2 = [QYCLA_YZEGlobalTool qyFunc_markString:kHMD("|   ") color:kLineColor font:kGlobelRegularFont(10)];


        [attr2 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"%@   ",model.user_sound_type] color:geColor font:kGlobelRegularFont(10)]];
    }


    if (!needPrice && !kISTechnician) {
        [attr2 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kHMD("|   ") color:kLineColor font:kGlobelRegularFont(10)]];


        [attr2 appendAttributedString:[NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelMediumFont(12),NSForegroundColorAttributeName:kRedColor} text:model.min_price.isNotBlank?model.min_price:@"0"]];

        [attr2 appendAttributedString:[NSMutableAttributedString qyFunc_setAttributesWithDictionry:@{NSFontAttributeName:kGlobelRegularFont(10),NSForegroundColorAttributeName:kTitleColor222} text:[NSString stringWithFormat:@" %@起",kCoinNameTechnician]]];
    }

    self.qyParm_onlineLab.attributedText = attr2;

    
    

    [self.qyParm_bottomLab setText:model.technician_intro];



    [self.qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:model.technician_voice_intro voiceDuration:model.technician_voice_duration isPlaying:false];
    
    
    if (model.technician_skill_tags.isNotBlank) {
        self.qyParm_titleArr = [model.technician_skill_tags componentsSeparatedByString:@","];



    }else{
        self.qyParm_titleArr = @[];
    }
    [self.qyParm_categoryCollectionView reloadData];
}




- (void)setDataModel2:(YZESkillSharingCategoryUserModel *)model{
    [self refresh:model];
    
    NSMutableAttributedString *attr2  = [NSMutableAttributedString new];

    if ([model.user_online_flg isEqualToString:@"Y"]) {


        self.qyParm_onlineImg.hidden = false;
    }else{
        self.qyParm_onlineImg.hidden = true;
    }

    UIColor *geColor = kPinkColor;
    if ([model.user_gender isEqualToString:kMale]) {

        geColor = kColor(0x3EC6FF);
    }
    if (model.user_sound_type.isNotBlank) {
        attr2 = [QYCLA_YZEGlobalTool qyFunc_markString:kHMD("|   ") color:kLineColor font:kGlobelRegularFont(10)];

        [attr2 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"%@   ",model.user_sound_type] color:geColor font:kGlobelRegularFont(10)]];
    }


    
    if ([model.show_flg isEqualToString:kHMD("technician")]) {

        self.qyParm_voiceView.hidden = false;
        [self.qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:model.technician_voice_intro voiceDuration:model.technician_voice_duration isPlaying:false];
        [self.qyParm_bottomLab setText:model.technician_intro];

        if ([model.user_online_flg isEqualToString:@"Y"]) {



            self.qyParm_onlineLab.attributedText = attr2;
        }
        
        if (model.technician_skill_tags.isNotBlank) {
            self.qyParm_titleArr = [model.technician_skill_tags componentsSeparatedByString:@","];



        }else{
            self.qyParm_titleArr = @[];
        }
        [self.qyParm_categoryCollectionView reloadData];

        
        self.qyParm_roomBgView.hidden = true;
        self.qyParm_categoryImg.hidden = false;
    }else{
        self.qyParm_roomBgView.hidden = false;
        self.qyParm_categoryImg.hidden = true;
        if ([model.show_flg isEqualToString:kHMD("room")]) {


            self.qyParm_roomTypeLab.text = @"多人派对";
        }else{
            self.qyParm_roomTypeLab.text = @"直播中";
        }
        
        [self.qyParm_bottomLab setText:model.user_intro.isNotBlank?model.user_intro:@"这个人很懒，什么都没有留下~"];
        self.qyParm_voiceView.hidden = true;
        self.qyParm_onlineLab.attributedText = attr2;
        
        if (model.light_show_name.isNotBlank) {
            self.qyParm_titleArr = [model.light_show_name componentsSeparatedByString:@","];



        }else{
            self.qyParm_titleArr = @[];
        }
        [self.qyParm_categoryCollectionView reloadData];
    }
    

}



- (void)qyFunc_changgeVoiceViewPlaying:(BOOL)isPlaying{
    [self.qyParm_voiceView qyFunc_pauseVoice];
}






- (void)qyFunc_playVoice {
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }
    
    if (self.qyParm_playVoiceHandler) {
        self.qyParm_playVoiceHandler();
    }
}



- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1 ;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.qyParm_titleArr.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    WQWCompanyCategoryDetailCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WQWCompanyCategoryDetailCell") forIndexPath:indexPath];

    [cell.qyParm_titleLab setText:self.qyParm_titleArr[indexPath.row]];
    
    return cell;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    CGFloat w = [self.qyParm_titleArr[indexPath.row] widthForFont:kGlobelRegularFont(10)];
    return CGSizeMake(w + kScaleWidth(10), kScaleWidth(18));
}


- (NSArray *)qyParm_titleArr{
    if (!_qyParm_titleArr) {
        _qyParm_titleArr = @[];
    }
    return _qyParm_titleArr;
}

- (void)awakeFromNib {
    [super awakeFromNib];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

}



@end
