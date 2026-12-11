
#import "QYCLA_WQWGlodUpgradeCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WQWNewGameModel.h"
#import "QYCLA_SVGPas.h"


@interface QYCLA_WQWGlodUpgradeCell()

@property(nonatomic, strong) UIButton *bgBtn;
@property(nonatomic, strong) UIButton *namebgBtn;

@property(nonatomic, strong) NSMutableArray<UILabel *> *nameLabArr;
@property(nonatomic, strong) NSMutableArray<UILabel *> *countLabArr;
@property(nonatomic, strong) NSMutableArray<QYCLA_BUserImageView *> *giftImgArr;

@end
 


@implementation QYCLA_WQWGlodUpgradeCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    self.nameLabArr = [NSMutableArray array];
    self.countLabArr = [NSMutableArray array];
    self.giftImgArr = [NSMutableArray array];
    
    UIButton *but1 = [UIButton new];
    [but1 setBackgroundImage:kIMAGEMake(kHMD("gold_upg_bg")) forState:UIControlStateNormal];

    [but1 setBackgroundImage:kIMAGEMake(kHMD("gold_upg_bg_sel")) forState:UIControlStateSelected];

    [self.contentView addSubview:but1];
    but1.whc_Size(kScaleWidth(354), kScaleWidth(210)).whc_Center(0, 0);
    but1.userInteractionEnabled = false;
    
    WHC_StackView *sta = [WHC_StackView new];
    sta.whc_Column = 2;
    sta.whc_Orientation = All;
    sta.whc_SubViewWidth = kScaleWidth(77);
    sta.whc_SubViewHeight = kScaleWidth(84);
    sta.whc_HSpace = kScaleWidth(10);
    sta.whc_VSpace = kScaleWidth(2);
    [self.contentView addSubview:sta];

    sta.whc_LeftSpaceEqualViewOffset(but1, kScaleWidth(32)).whc_TopSpaceEqualViewOffset(but1, kScaleWidth(22));

    
    
    
    
    
    for (int i = 0; i<4; i++) {
        UIView *vie1 = [UIView new];
        UIImageView *bgImg = [UIImageView qyFunc_markImageByName:kHMD("glod_gift_n")];

        [vie1 addSubview:bgImg];
        [bgImg whc_AutoSize:0 top:0 right:0 bottom:0];
        [sta addSubview:vie1];
        
        
        UILabel *topLab = [UILabel new];
        topLab.font = kGlobelRegularFont(8);
        [vie1 addSubview:topLab];
        topLab.whc_CenterX(0).whc_TopSpace(kScaleWidth(3));
        
        SVGAPlayer *img = [[SVGAPlayer alloc]init];
        img.contentMode = UIViewContentModeScaleAspectFill;
        [vie1 addSubview:img];
        [KKPSVG play:kHMD("gift_light2") completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {

            img.videoItem = videoItem;
            [img startAnimation];
        }];

        
        QYCLA_BUserImageView *gift2r = [QYCLA_BUserImageView new];
        gift2r.contentMode = UIViewContentModeScaleAspectFill;

        [vie1 addSubview:gift2r];
        gift2r.whc_Size(kScaleWidth(40), kScaleWidth(40)).whc_CenterX(0).whc_TopSpace(kScaleWidth(17.5));
        img.whc_SizeWH(kScaleWidth(50)).whc_CenterToView(CGPointZero, gift2r);
        img.tag = 9999;

        UIView *bgprcimg = [UIView new];
        bgprcimg.layer.backgroundColor = kColor(0x84472B).CGColor;
        bgprcimg.layer.shadowColor = kColor(0xB06D55).CGColor;
        bgprcimg.layer.shadowOffset = CGSizeMake(0,1);
        bgprcimg.layer.shadowOpacity = 1;
        bgprcimg.layer.shadowRadius = 0;
        bgprcimg.layer.cornerRadius = kScaleWidth(6);
        [vie1 addSubview:bgprcimg];
        bgprcimg.whc_Size(kScaleWidth(47), kScaleWidth(12)).whc_TopSpace(kScaleWidth(62)).whc_CenterX(0);
        
        UILabel *nameLa2b = [UILabel newLabByColor:kBrownColor1 font:kGlobelRegularFont(8)];
        [bgprcimg addSubview:nameLa2b];
        nameLa2b.whc_CenterY(0).whc_CenterX(0);
            
        
        [self.nameLabArr addObject:nameLa2b];
        [self.countLabArr addObject:topLab];
        [self.giftImgArr addObject:gift2r];

    }
    [sta whc_StartLayout];
    
    
    UIImageView *rig = [UIImageView qyFunc_markImageByName:kHMD("glod_gift_s")];

    [self.contentView addSubview:rig];
    
    
    QYCLA_BUserImageView *giftr = [QYCLA_BUserImageView new];
    giftr.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:giftr];
    
    UIImageView *pric = [UIImageView qyFunc_markImageByName:kHMD("gold_gift_prc")];

    [self.contentView addSubview:pric];
    UILabel *pcLab = [UILabel newLabByColor:kBrownColor1 font:kGlobelMediumFont(11)];
    pcLab.textAlignment = NSTextAlignmentRight;
    [self.contentView addSubview:pcLab];



    UIButton *namebg = [UIButton new];
    [namebg setBackgroundImage:kIMAGEMake(kHMD("glod_giftn_bg")) forState:UIControlStateSelected];

    [namebg setBackgroundImage:kIMAGEMake(kHMD("glod_giftn_bgn")) forState:UIControlStateNormal];

    [self.contentView addSubview:namebg];
    namebg.userInteractionEnabled = false;
    self.namebgBtn = namebg;
    self.bgBtn = but1;

    
    
    UILabel *nameLab = [UILabel newLabByColor:kBrownColor font:kGlobelMediumFont(11)];
    [self.contentView addSubview:nameLab];
    nameLab.textAlignment = NSTextAlignmentCenter;

    
    [self.nameLabArr addObject:nameLab];
    [self.countLabArr addObject:pcLab];
    [self.giftImgArr addObject:giftr];

    rig.whc_RightSpaceEqualViewOffset(but1, kScaleWidth(26)).whc_TopSpaceEqualViewOffset(but1, kScaleWidth(23)).whc_Size(kScaleWidth(111), kScaleWidth(140));
    giftr.whc_Size(kScaleWidth(75), kScaleWidth(75)).whc_TopSpaceEqualViewOffset(rig, kScaleWidth(28)).whc_CenterXToView(0, rig);
    pric.whc_Size(kScaleWidth(72), kScaleWidth(16)).whc_BottomSpaceEqualViewOffset(rig, kScaleWidth(3.5)).whc_RightSpaceEqualViewOffset(rig, kScaleWidth(3));
    pcLab.whc_CenterYToView(0, pric).whc_RightSpaceEqualViewOffset(pric, kScaleWidth(6)).whc_LeftSpaceEqualViewOffset(pric,kScaleWidth(6));
    namebg.whc_Size(kScaleWidth(125), kScaleWidth(22)).whc_CenterXToView(0, rig).whc_TopSpaceToView(kScaleWidth(4), rig);
    nameLab.whc_TopSpaceEqualViewOffset(namebg, kScaleWidth(5.5)).whc_RightSpaceEqualViewOffset(namebg, kScaleWidth(22)).whc_LeftSpaceEqualViewOffset(namebg,kScaleWidth(22));
    
}

- (void)qyFunc_setModel:(WAlchemyItems *)mode{
    self.bgBtn.selected = mode.selected;
    self.namebgBtn.selected = mode.selected;
    
    if (mode.isNull) {
        return;
    }
    
    self.nameLabArr[4].text = mode.alchemy_gift_setting_gift.gift_name;
    [self.giftImgArr[4] qyFunc_setImageWithUrl:mode.alchemy_gift_setting_gift.gift_logo];

    NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:mode.alchemy_gift_setting_gift.gift_coin color:kBrownColor1 font:kGlobelMediumFont(9)];
    [att1 yy_appendString:@" "];

    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:kCoinName color:kBrownColor1 font:kGlobelRegularFont(7)]];
    self.countLabArr[4].attributedText = att1;

    
    
    
    for (int i = 0; i<4; i++) {
        self.nameLabArr[i].superview.hidden = true;
        self.countLabArr[i].text = @"";

        self.giftImgArr[i].image = [UIImage new];
        [self.giftImgArr[i].superview viewWithTag:9999].hidden = true;
    }
    [mode.alchemy_gift_setting_content enumerateObjectsUsingBlock:^(WNewGameGiftModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        self.nameLabArr[idx].superview.hidden = false;

        
        self.nameLabArr[idx].text = obj.gift_name;
        [self.giftImgArr[idx] qyFunc_setImageWithUrl:obj.gift_logo];
        NSMutableAttributedString *att12 = [QYCLA_YZEGlobalTool qyFunc_markString:obj.need_numbers color:kBrownColor1 font:kGlobelRegularFont(8)];
        NSMutableAttributedString *att21 = [QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(obj.own_material, @"/") color:kBrownColor1 font:kGlobelRegularFont(8)];

        self.giftImgArr[idx].alpha = 1;
        if (obj.own_material.integerValue < obj.need_numbers.integerValue) {
            att21.yy_color = kColor(0xAC7562);
            self.giftImgArr[idx].alpha = 0.5;
        }else{
            [self.giftImgArr[idx].superview viewWithTag:9999].hidden = false;

        }
        [att12 insertAttributedString:att21 atIndex:0];
        self.countLabArr[idx].attributedText = att12;
    }];
}


@end
