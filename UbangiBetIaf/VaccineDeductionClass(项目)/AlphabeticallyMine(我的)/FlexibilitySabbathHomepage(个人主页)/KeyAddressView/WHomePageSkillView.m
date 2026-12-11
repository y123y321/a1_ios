
#import "WHomePageSkillView.h"

#import "WHC_AutoLayout.h"
#import "QYCLA_HomeCategoryModel.h"


#import "QYCLA_YZESkillSharingVoiceView.h"
#import "QYCLA_CustomButton.h"


#import "QYCLA_HomePageBaseModel.h"
#import "QYCLA_YZESkillSharingUserDetailController.h"
#import "QYCLA_SkillSharingHomeModel.h"
#import "QYCLA_NewOrderVC.h"
#import "UIButton+Global.h"

#import "QYCLA_SkillNewMarketModel.h"
#import "QYCLA_SkillOnePeOrderView.h"

#import "QYCLA_WSLWaterFlowLayout.h"

@interface WHomePageSkillCell()

@property(nonatomic, weak) QYCLA_BUserImageView *roomCoverImg;

@property (nonatomic, weak) QYCLA_YZESkillSharingVoiceView *qyParm_voiceView;

@property(nonatomic, weak) UILabel *qyParm_skillNameLab;
@property(nonatomic, weak) UILabel *qyParm_countsLab;
@property(nonatomic, weak) UILabel *qyParm_coinLab;

@property(nonatomic, weak) UILabel *qyParm_contentLab;

@property(nonatomic, weak) QYCLA_CustomButton *qyParm_orderLab;


@property(nonatomic, strong) UIColor *bgColor;
@property(nonatomic, strong) UIColor *borderColor;

@property(nonatomic, strong) UIImageView *neUsImg;

@property(nonatomic, strong) YZEHomePageBaseSkillListModel *skillModel;

@end

@implementation WHomePageSkillCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {

    
    QYCLA_BUserImageView *coverImg = [[QYCLA_BUserImageView alloc] init];
    self.roomCoverImg = coverImg;
    [self.contentView addSubview:coverImg];
    
    UILabel *nameKab = [UILabel new];
    nameKab.textColor = kTitleColor222;
    nameKab.font = kGlobelMediumFont(14);
    self.qyParm_skillNameLab = nameKab;
    [self.contentView addSubview:nameKab];


    
    UILabel *coundLab = [UILabel new];
    coundLab.textColor = kTitleColor999;
    coundLab.font = kGlobelRegularFont(10);
    self.qyParm_countsLab = coundLab;
    [self.contentView addSubview:coundLab];

    
    UILabel *coindl = [UILabel new];
    coindl.textAlignment = NSTextAlignmentRight;
    self.qyParm_coinLab = coindl;
    [self.contentView addSubview:coindl];

    
    UIImageView *icoimg23 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("mine_skill_top_san"))];

    [self.contentView addSubview:icoimg23];
        
    UIView *contenVie2 = [UIView new];
    [self.contentView addSubview:contenVie2];
    
    UILabel *contlab = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(12)];
    self.qyParm_contentLab = contlab;
    contlab.numberOfLines = 2;
    [contenVie2 addSubview:contlab];
    

    QYCLA_YZESkillSharingVoiceView *qyParm_voiceView = [[QYCLA_YZESkillSharingVoiceView alloc] initWithFrame:CGRectMake(kScaleWidth(12), kScaleWidth(56), kScaleWidth(63), kScaleWidth(18))];
    [contenVie2 addSubview:qyParm_voiceView];
    self.qyParm_voiceView = qyParm_voiceView;
    
    kWeakObj(self);
    qyParm_voiceView.qyParm_playHandler = ^{
        kStrongObj(self);
        [self qyFunc_playVoice];
    };

    
    
    QYCLA_CustomButton *orderBtn = [QYCLA_CustomButton new];
    [orderBtn setTitle:@"下单陪伴 " forState:UIControlStateNormal];
    [orderBtn setTitleColor:kTitleColor666 forState:UIControlStateNormal];
    [orderBtn.titleLabel setFont:kGlobelRegularFont(10)];
    [orderBtn setImage:[[QYCLA_Image qyFunc_imageNamed:@"right_new"]imageChangeColor:kTitleColor666] forState:UIControlStateNormal];

    [orderBtn setQyParm_customType:YZECustomTypeTitleLeftImageRightCenter];
    [orderBtn setEnlargeEdgeWithTop:10 right:10 bottom:10 left:10];
    self.qyParm_orderLab = orderBtn;
    MJWeakSelf
    [orderBtn addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        /// 新人下单

        if (weakself.skillModel.skill_market_accompany.isNotBlank) {
            NewMarketSkillList *modle = [NewMarketSkillList yy_modelWithJSON:[weakself.skillModel yy_modelToJSONString]];

            QYCLA_SkillOnePeOrderView *view = [QYCLA_SkillOnePeOrderView new];
            [view setInfoModel:modle];
            [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentPanModal:view];

            view.skillModel = [QYCLA_SkillNewMarketModel yy_modelWithJSON:[weakself.qyParm_userModle yy_modelToJSONString]];
        }else{
            [QYCLA_YZEGlobalTool qyFunc_gotoTaskPlaceOrderByUserid:weakSelf.qyParm_userModle.user_id WithSuccessHandler:^{
                QYCLA_NewOrderVC *orderVC = [[QYCLA_NewOrderVC alloc] init];
                orderVC.qyParm_skillModel = weakSelf.qyParm_userModle;
                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentPanModal:orderVC];
            }];
        }
        
    }];
    [self.contentView addSubview:orderBtn];

    
    UIImageView *rightNew = [UIImageView qyFunc_markImageByName:@"home_newman_ic"];
    [self.contentView addSubview:rightNew];
    self.neUsImg = rightNew;
    rightNew.hidden = true;
    
    
    UIImageView *icoimg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("mine_skill_order_text_icon"))];

    [self.contentView addSubview:icoimg];


    CGFloat space = kScaleWidth(8);
    
    coverImg.whc_Size(kScaleWidth(33), kScaleWidth(33)).whc_LeftSpace(kMargin16).whc_TopSpace(kMargin16);
    nameKab.whc_TopSpaceEqualView(coverImg).whc_LeftSpaceToView(space, coverImg).whc_RightSpace(6);

    icoimg.whc_BottomSpaceEqualViewOffset(coverImg, -3).whc_Size(kScaleWidth(12), kScaleWidth(12)).whc_LeftSpaceEqualView(nameKab);

    coundLab.whc_CenterYToView(0, icoimg).whc_LeftSpaceToView(5, icoimg);
    
    coindl.whc_BottomSpace(kScaleWidth(12)).whc_LeftSpace(kMargin16);
    orderBtn.whc_CenterYToView(0, coindl).whc_RightSpace(kMargin16);
    
    
    icoimg23.whc_TopSpaceToView(kScaleWidth(10), coverImg).whc_LeftSpace(kScaleWidth(25));
    contenVie2.whc_Height(kScaleWidth(86)).whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_TopSpaceToView(0, icoimg23);
    
    contlab.whc_TopSpace(space).whc_LeftSpace(kScaleWidth(12)).whc_RightSpace(kScaleWidth(12)).whc_BottomSpaceToView(0, qyParm_voiceView);

    rightNew.whc_RightSpace(0).whc_TopSpace(0).whc_Size(kScaleWidth(78), kScaleWidth(18));
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        
        contenVie2.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
        contenVie2.layer.cornerRadius = 6;
    });
    self.roomCoverImg.layer.cornerRadius = kScaleWidth(12);
    self.roomCoverImg.layer.masksToBounds = true;
    
    

}

- (void)layoutSubviews{
    [super layoutSubviews];
    [self.contentView updateCornerRadius:^(QQCorner *corner) {
        corner.radius = QQRadiusMakeSame(23);
        corner.fillColor = kRGBColor(0xFF71B4, 0.16);

    }];
}


- (void)setModel:(YZEHomePageBaseSkillListModel *)model{
    self.skillModel = model;

        
    [self.roomCoverImg qyFunc_setImageWithUrl:model.skill_detail_img];
    [self.qyParm_skillNameLab setText:model.skill_name];
    [self.qyParm_contentLab setText:model.technician_intro];
    
    
    
    NSMutableAttributedString *attr1 = [QYCLA_YZEGlobalTool qyFunc_markString:model.technician_coin color:kRedColor font:kGlobelMediumFont(16)];
    [attr1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@" %@起",kCoinNameTechnician] color:kTitleColor222 font:kGlobelRegularFont(10)]];
    
    
    

    if (model.skill_market_accompany.isNotBlank) {
        attr1 = [QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"%@%@",model.technician_coin,kCoinNameTechnician] color:kRedColor font:kGlobelRegularFont(10)];
        [attr1 addAttribute:NSStrikethroughStyleAttributeName value:@(NSUnderlinePatternSolid | NSUnderlineStyleSingle) range:NSMakeRange(0, attr1.length)];

        
        NSMutableAttributedString *attr2 = [QYCLA_YZEGlobalTool qyFunc_markString:model.skill_market_coin color:kRedColor font:kGlobelMediumFont(16)];
        [attr2 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@" %@/%@ ",kCoinNameTechnician,model.skill_market_unit] color:kTitleColor222 font:kGlobelRegularFont(10)]];

        [attr1 insertAttributedString:attr2 atIndex:0];
        
        self.neUsImg.hidden = false;;

    }else
        self.neUsImg.hidden = true;;
    
        

    [self.qyParm_coinLab setAttributedText:attr1];
    
    

    [self.qyParm_countsLab setText:[NSString stringWithFormat:@"接单数：%@    好评率：%@%%",model.technician_order_number,model.praise]];
    
    [self.qyParm_voiceView qyFunc_setViewDataWithVoiceUrl:model.technician_voice_intro voiceDuration:model.technician_voice_duration isPlaying:false];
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

@end



@interface WHomePageSkillCell2:UICollectionViewCell

@property(nonatomic, weak) QYCLA_BUserImageView *roomCoverImg;

@property(nonatomic, weak) UILabel *qyParm_skillNameLab;

@end

@implementation WHomePageSkillCell2

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {

    
    QYCLA_BUserImageView *coverImg = [[QYCLA_BUserImageView alloc] init];
    coverImg.contentMode = UIViewContentModeScaleAspectFill;

    self.roomCoverImg = coverImg;
    [self.contentView addSubview:coverImg];
    
    UILabel *nameKab = [UILabel new];
    nameKab.textColor = kTitleColor222;
    nameKab.font = kGlobelRegularFont(12);
    self.qyParm_skillNameLab = nameKab;
    [self.contentView addSubview:nameKab];


    CGFloat space = kScaleWidth(8);
    
    coverImg.whc_Size(kScaleWidth(20), kScaleWidth(20)).whc_LeftSpace(space).whc_CenterY(0);
    nameKab.whc_CenterY(0).whc_LeftSpaceToView(space, coverImg).whc_WidthAuto();
    
//    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.02 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//
//        contenVie2.layer.backgroundColor = [UIColor colorWithRed:255/255.0 green:255/255.0 blue:255/255.0 alpha:1.0].CGColor;
//        contenVie2.layer.cornerRadius = 6;
//    });
    self.roomCoverImg.layer.cornerRadius = kScaleWidth(5);
    self.roomCoverImg.layer.masksToBounds = true;
    
}

- (void)layoutSubviews{
    [super layoutSubviews];
    [self.contentView updateCornerRadius:^(QQCorner *corner) {
        corner.radius = QQRadiusMakeSame(8);
        corner.fillColor = kRGBColor(0xf6f6f6, 1);
    }];
}


- (void)setModel:(YZEHomePageBaseSkillListModel *)model{

    [self.roomCoverImg qyFunc_setImageWithUrl:model.skill_icon];
    [self.qyParm_skillNameLab setText:model.skill_name];
}


@end





@interface WHomePageSkillView()<UICollectionViewDelegate,UICollectionViewDataSource,WSLWaterFlowLayoutDelegate>

@property(nonatomic, strong) NSArray *dataArr2;
@property (nonatomic, strong) NSIndexPath *qyParm_playIndexPath;

@end

@implementation WHomePageSkillView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
        MJWeakSelf
        [QYCLA_MGJRouter registerURLPattern:kHMD("voice_stop3") toHandler:^(NSDictionary *routerParameters) {

            [weakSelf qyFunc_pauseVoice];
        }];
        
        
        [QYCLA_MGJRouter registerURLPattern:@"reload_newman_order" toHandler:^(NSDictionary *routerParameters) {
            if (weakSelf.dataArr.count > 0) {
                for (YZEHomePageBaseSkillListModel *model in weakSelf.dataArr) {
                    model.skill_market_accompany = @"";
                }
                [weakSelf.collectionView reloadData];
            }
        }];

    }
    return self;
}

- (void)setupUI {
    UILabel *lab = [UILabel new];
    lab.textColor  = kTitleColor222;
    lab.font = kGlobelMediumFont(14);
    [self addSubview:lab];
    lab.text = @"达人技能";

    lab.whc_LeftSpace(kScaleWidth(16)).whc_TopSpace(0);

    
    QYCLA_WSLWaterFlowLayout *layout = [[QYCLA_WSLWaterFlowLayout alloc] init];
    layout.delegate = self;
    layout.qyParm_flowLayoutStyle = WSLWaterFlowVerticalEqualHeight;

//    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
//    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
//    layout.itemSize = CGSizeMake(kScaleWidth(343), kScaleWidth(195));
//    layout.minimumLineSpacing = kScaleWidth(16);
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(0, 0, kWidth , kHeight - kNavigationBarHeight) collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    collectionView.showsHorizontalScrollIndicator = NO;
//    [collectionView registerClass:[WHomePageSkillCell class] forCellWithReuseIdentifier:kHMD("WHomePageSkillCell")];
    [collectionView registerClass:[WHomePageSkillCell2 class] forCellWithReuseIdentifier:kHMD("WHomePageSkillCell")];
    
    
    collectionView.backgroundColor = [UIColor clearColor];
//    collectionView.contentInset = UIEdgeInsetsMake(0, kMargin16, 0, kMargin16);
    self.collectionView = collectionView;
    [self addSubview:collectionView];
    collectionView.whc_TopSpace(kScaleWidth(36)).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(200));

    UIButton *but = [UIButton new];
    but.backgroundColor = kLineColor;
    [self addSubview:but];
    but.tag = 888;
    [but setImage:kIMAGEMake(kHMD("icon_apply")) forState:UIControlStateNormal];

    [but.titleLabel setFont:kGlobelMediumFont(14)];
    [but setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    [but setTitle:@" 达人认证" forState:UIControlStateNormal];
    but.hidden = true;
    but.whc_Size(kScaleWidth(215), kScaleWidth(40)).whc_CenterX(0).whc_TopSpace(kMargin16);
    kCornerViewBorderRadius(but, kScaleWidth(20), 0, [UIColor clearColor]);
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        
        [QYCLA_YZEGlobalTool cofigSkillVCModel:nil];
        
    }];
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1 ;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {

//    WHomePageSkillCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WHomePageSkillCell") forIndexPath:indexPath];
    WHomePageSkillCell2 *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kHMD("WHomePageSkillCell") forIndexPath:indexPath];
    
    [cell setModel:self.dataArr[indexPath.row]];
//    cell.qyParm_userModle = self.dataArr2[indexPath.row];
//    MJWeakSelf
//    cell.qyParm_playVoiceHandler = ^{
//        [weakSelf qyFunc_didTouchToPlayVoiceWithIndexPath:indexPath];
//    };

    return cell;
}

- (void)setDataArr:(NSArray *)dataArr{
    _dataArr = dataArr;
    [self viewWithTag:888].hidden = dataArr.count != 0;
    self.dataArr2 = [NSArray yy_modelArrayWithClass:[YZESkillSharingCategoryUserModel class] json:[dataArr yy_modelToJSONString]];
    
    CGFloat x = kMargin16;
    NSInteger line = 1;
    for (YZEHomePageBaseSkillListModel *model in dataArr) {

        CGFloat wid = [model.skill_name qyFunc_sizeWithFont:kGlobelRegularFont(12)].width + kScaleWidth(8 +8 +8 + 20);
        model.cellWidth = wid ;
        
        x += wid + kScaleWidth(8);
        if(x + kMargin16  > kWidth){
            x = kMargin16 + wid;
            line ++ ;
        }
    }
    CGFloat heig = kScaleWidth((30+8) *line);
    self.collectionView.whc_Height(heig);
    
    self.height = kScaleWidth(36 + 30) + heig;
    
    [self.collectionView reloadData];
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    return;
    QYCLA_YZESkillSharingUserDetailController *person = [[QYCLA_YZESkillSharingUserDetailController alloc] init];
    person.model = self.dataArr2[indexPath.row];
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:person animated:YES];

}

//- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
//    if (self.dataArr.count == 1) {
//        return CGSizeMake(kScaleWidth(343), kScaleWidth(195));
//    }
//    return CGSizeMake(kScaleWidth(256), kScaleWidth(195));
//}


- (CGSize)waterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    NSString *text = @"";

    NSInteger row = kHUATI;

    YZEHomePageBaseSkillListModel *model = self.dataArr[indexPath.row];
    //    cell.model = self.qyParm_tagsData[indexPath.row];

    return CGSizeMake(model.cellWidth, kScaleWidth(30));
    
}

-(CGFloat)columnMarginInWaterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout{
    return kScaleWidth(8);
}
- (CGFloat)rowMarginInWaterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout{
    return kScaleWidth(8);
}
-(UIEdgeInsets)edgeInsetInWaterFlowLayout:(QYCLA_WSLWaterFlowLayout *)waterFlowLayout{
    return UIEdgeInsetsMake(0, kMargin16, 0, kMargin16);
}




- (void)qyFunc_didTouchToPlayVoiceWithIndexPath:(NSIndexPath *)indexPath {
    if (self.qyParm_playIndexPath == nil || self.qyParm_playIndexPath == indexPath) {
        [QYCLA_MGJRouter openURL:kHMD("voice_stop1")];

        [QYCLA_MGJRouter openURL:kHMD("voice_stop2")];

        self.qyParm_playIndexPath = indexPath;
        return;
    }
    WHomePageSkillCell *cell = (WHomePageSkillCell *)[self.collectionView cellForItemAtIndexPath:self.qyParm_playIndexPath];
    [cell qyFunc_changgeVoiceViewPlaying:false];
    self.qyParm_playIndexPath = indexPath;
}

- (void)qyFunc_pauseVoice{
    if (self.qyParm_playIndexPath != nil) {
        WHomePageSkillCell *cell = (WHomePageSkillCell *)[self.collectionView cellForItemAtIndexPath:self.qyParm_playIndexPath];
        [cell qyFunc_changgeVoiceViewPlaying:false];
    }
}


@end
