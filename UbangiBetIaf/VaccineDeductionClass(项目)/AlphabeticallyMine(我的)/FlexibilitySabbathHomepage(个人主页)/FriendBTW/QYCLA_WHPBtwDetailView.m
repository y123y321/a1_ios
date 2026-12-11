
#import "QYCLA_WHPBtwDetailView.h"
#import <LEEAlert.h>
#import "WHC_AutoLayout.h"
#import "QYCLA_WHPUserIconView.h"


@interface QYCLA_WHPBtwDetailView ()
@property (nonatomic, weak) UIImageView *qyParm_bgImageView;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property(nonatomic, weak) UILabel *qyParm_nameLab;
@property(nonatomic, weak) UILabel *qyParm_subtLab;
@property(nonatomic, weak) UILabel *qyParm_levelLab;

@property(nonatomic, weak) UIButton *qyParm_jcBtn;
@property(nonatomic, weak) UIButton *qyParm_spaceBtn;


@property(nonatomic, weak) UILabel *qyParm_levelDetailLab;
@property(nonatomic, weak) UILabel *qyParm_contentLab;
@property(nonatomic, weak) UIView *qyParm_contentView;
@property(nonatomic, weak) UIView *qyParm_lineView;

@property(nonatomic, strong) NSArray <UILabel *>*labArray;

@end

@implementation QYCLA_WHPBtwDetailView


- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
        self.size = CGSizeMake(kScaleWidth(320), kScaleWidth(245));
    }
    return self;
}

- (void)setupUI {
    self.backgroundColor = [UIColor clearColor];
    
    UIView *topView = [UIView new];
    [self addSubview:topView];
    UIImageView *bgImg = [UIImageView new];
    self.qyParm_bgImageView = bgImg;
    [topView addSubview:bgImg];
    [bgImg whc_AutoSize:0 top:0 right:0 bottom:0];
    
    
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;

    kCornerViewBorderRadius(qyParm_avatarImageView, kScaleWidth(25), 2, kWhiteColor);
    [topView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;

    UILabel *coundLab = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(14)];
    self.qyParm_nameLab = coundLab;
    [topView addSubview:coundLab];
    
    UILabel *coundLab2 = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(10)];
    coundLab2.backgroundColor = kWhiteColor;
    coundLab2.layer.cornerRadius = kScaleWidth(8);
    coundLab2.layer.masksToBounds = true;
    self.qyParm_subtLab = coundLab2;
    [topView addSubview:coundLab2];

    UIButton *righBnt11 = [UIButton new];
    self.qyParm_jcBtn = righBnt11;
    [topView addSubview:righBnt11];
    [righBnt11 addTarget:self action:@selector(jcClick) forControlEvents:UIControlEventTouchUpInside];

    UIButton *ediBnt = [UIButton new];
    [ediBnt setImage:kIMAGEMake(kHMD("editor_white")) forState:UIControlStateNormal];

    [topView addSubview:ediBnt];
    [ediBnt addTarget:self action:@selector(editClick) forControlEvents:UIControlEventTouchUpInside];
    ediBnt.hidden = true;
    
    UIView *bodView = [UIView new];
    bodView.tag = 999;
    bodView.layer.cornerRadius = kScaleWidth(12);
    [self addSubview:bodView];
    [self sendSubviewToBack:bodView];
    NSArray *strArr = @[@"亲密等级",@"关系宣言",@"已经相伴     0     天"];
    NSMutableArray <UILabel *>*labArr1 = [NSMutableArray array];
    
    UIView *dayBg = [UIView new];
    dayBg.tag = 888;
    dayBg.layer.cornerRadius = kScaleWidth(6);
    [bodView addSubview:dayBg];

    for (NSString *str in strArr) {
        UILabel *lab1 = [UILabel new];
        lab1.font = kGlobelRegularFont(10);
        lab1.text = str;
        [labArr1 addObject:lab1];
        [bodView addSubview:lab1];
        lab1.whc_LeftSpace(kMargin16);
    }
    labArr1[0].whc_TopSpace(kScaleWidth(66+12));
    labArr1[1].whc_TopSpace(kScaleWidth(66+38));
    labArr1[2].whc_TopSpace(kScaleWidth(66+101));
    
    labArr1[2].font = kGlobelMediumFont(10);
    dayBg.whc_CenterYToView(0, labArr1[2]).whc_LeftSpaceEqualViewOffset(labArr1[2], kScaleWidth(45)).whc_RightSpaceEqualViewOffset(labArr1[2], kScaleWidth(17)).whc_Height(kScaleWidth(12));
    
    UILabel *levlab = [UILabel new];
    levlab.font = kGlobelRegularFont(10);
    [labArr1 addObject:levlab];
    [bodView addSubview:levlab];
    self.qyParm_levelLab = levlab;
    
    
    UIView *contBgView01 = [UIView new];
    contBgView01.layer.cornerRadius = kScaleWidth(4);
    [bodView addSubview:contBgView01];

    UIView *contBgView0 = [UIView new];
    contBgView0.layer.cornerRadius = kScaleWidth(4);
    self.qyParm_lineView = contBgView0;
    [contBgView01 addSubview:contBgView0];

    
    UILabel *levlab2 = [UILabel newLabByColor:kWhiteColor font:kGlobelRegularFont(8)];
    [bodView addSubview:levlab2];
    self.qyParm_levelDetailLab = levlab2;
    
    UIView *contBgView = [UIView new];
    contBgView.layer.cornerRadius = kScaleWidth(6);
    self.qyParm_contentView = contBgView;
    [bodView addSubview:contBgView];
    contBgView.userInteractionEnabled = true;
    [contBgView addGestureRecognizer:[[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(editClick)]];
        
    UILabel *levlab3 = [UILabel new];
    levlab3.font = kGlobelRegularFont(10);
    levlab3.numberOfLines = 2;
    [labArr1 addObject:levlab3];
    [contBgView addSubview:levlab3];
    self.qyParm_contentLab = levlab3;

    
    
    UIButton *righBnt = [UIButton newBtnByPram:kWhiteColor font:kGlobelRegularFont(11) title:@"亲密空间"];
    [bodView addSubview:righBnt];
    righBnt.layer.cornerRadius = kScaleWidth(6);
    self.qyParm_spaceBtn = righBnt;
    [righBnt addTarget:self action:@selector(clickSpace) forControlEvents:UIControlEventTouchUpInside];

    UIButton *but = [UIButton new];
    [but setImage:kIMAGEMake(kHMD("recharge_close")) forState:UIControlStateNormal];

    [self addSubview:but];
    [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [LEEAlert closeWithCompletionBlock:nil];
    }];
    
    
    topView.whc_Size(kScaleWidth(316), kScaleWidth(66)).whc_CenterX(0).whc_TopSpace(0);
    bodView.whc_Size(kScaleWidth(300), kScaleWidth(200)).whc_TopSpace(0).whc_CenterX(0);
    
    qyParm_avatarImageView.whc_SizeWH(kScaleWidth(50)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(20));
    coundLab.whc_TopSpaceEqualViewOffset(qyParm_avatarImageView, kScaleWidth(3)).whc_LeftSpaceToView(kScaleWidth(14), qyParm_avatarImageView);
    coundLab2.whc_Height(kScaleWidth(16)).whc_LeftSpaceEqualView(coundLab).whc_BottomSpaceEqualViewOffset(qyParm_avatarImageView, kScaleWidth(3));
    righBnt11.whc_Size(kScaleWidth(45), kScaleWidth(40)).whc_CenterY(0).whc_RightSpace(kScaleWidth(23));
    ediBnt.whc_SizeWH(kScaleWidth(12)).whc_CenterYToView(0, coundLab2).whc_LeftSpaceToView(5, coundLab2);
    righBnt.whc_Size(kScaleWidth(76), kScaleWidth(28)).whc_RightSpace(kMargin16).whc_BottomSpace(kScaleWidth(12));
    
    but.whc_SizeWH(kScaleWidth(27)).whc_CenterX(0).whc_BottomSpace(0);
    
    levlab.whc_TopSpaceEqualView(labArr1[0]).whc_LeftSpaceToView(kScaleWidth(20), labArr1[0]);
    contBgView.whc_Size(kScaleWidth(185), kScaleWidth(44)).whc_LeftSpaceEqualView(levlab).whc_TopSpaceEqualView(labArr1[1]);
    levlab3.whc_LeftSpace(kScaleWidth(8)).whc_TopSpace(kScaleWidth(8)).whc_RightSpace(kScaleWidth(8));

    contBgView01.whc_Height(kScaleWidth(8)) .whc_CenterYToView(0, levlab).whc_LeftSpaceToView(kScaleWidth(10), levlab).whc_RightSpaceEqualView(contBgView);
    contBgView0.whc_LeftSpace(0).whc_TopSpace(0).whc_BottomSpace(0);
    levlab2.whc_CenterToView(CGPointZero, contBgView01);

    
    
    self.labArray = labArr1;
}


- (void)dealloc{
}

- (void)editClick {
    if (self.editBlock) {
        self.editBlock();
    }
}

- (void)jcClick {
    if (self.jcBlock) {
        self.jcBlock();
    }
}

- (void)clickSpace {
    NSString *usdid = self.infoModel.user_intimacy_id;
    [LEEAlert closeWithCompletionBlock:^{
        [KBtwTool pushSpace:usdid];
    }];
}




- (void)setInfoModel:(QYCLA_WHPBtwInfoModel *)infoModel{
    _infoModel = infoModel;
    

    [self.qyParm_bgImageView setImage:[UIImage imageNamed:@"btw_lovebg"]];

    


    [self.qyParm_jcBtn setImage:kIMAGEMake(kstrForMat(kHMD("btw_jc"),@(infoModel.type).stringValue)) forState:UIControlStateNormal];

    
    self.qyParm_subtLab.text = [NSString stringWithFormat:@"    %@    ",infoModel.intimacy_category_name];


    self.qyParm_nameLab.text = infoModel.user_nickname;
    self.qyParm_contentLab.text = infoModel.user_intimacy_declaration;
    [self.qyParm_avatarImageView qyFunc_setImageUserWithUrl:infoModel.user_avatar];

    
    self.qyParm_levelLab.text = kstrForMat(@"LV", infoModel.user_level);

    self.labArray[2].text = [NSString stringWithFormat:@"已经相伴     %@     天",infoModel.build_duration];

    self.qyParm_levelDetailLab.text = [NSString stringWithFormat:@"%@/%@",infoModel.user_exp,infoModel.level_exp_end];
    self.qyParm_lineView.whc_WidthEqualViewRatio(self.qyParm_lineView.superview, MAX(0.1, MIN(infoModel.user_exp.doubleValue/infoModel.level_exp_end.doubleValue, 1.0)));

    

}


@end
