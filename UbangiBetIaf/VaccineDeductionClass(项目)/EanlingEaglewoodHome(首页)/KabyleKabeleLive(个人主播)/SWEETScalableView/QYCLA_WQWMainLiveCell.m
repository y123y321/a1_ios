
#import "QYCLA_WQWMainLiveCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HomeCategoryModel.h"

@interface FIVEFIVECLAS_QYCLA_MainLiveCell()

@property(nonatomic, weak) YYAnimatedImageView *ttvoice_sweet_newtt_roomCoverImg;

@property(nonatomic, weak) UILabel *ttvoice_sweet_newtt_roomNameLab;
@property(nonatomic, weak) UILabel *ttvoice_sweet_newtt_userNameLab;

@property(nonatomic, weak) UIImageView *ttvoice_sexyImg;

@property(nonatomic, weak) UIImageView *ttvoice_inpkImg;

@end

@implementation FIVEFIVECLAS_QYCLA_MainLiveCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}
- (void)setupUI {
    QYCLA_GradientView *bgimg = [QYCLA_GradientView new];
    self.ttvoice_sweet_newtt_bgImg = bgimg;
    [self.contentView addSubview:bgimg];


    
    YYAnimatedImageView *coverImg = [[YYAnimatedImageView alloc] init];
    self.ttvoice_sweet_newtt_roomCoverImg = coverImg;
    [self.contentView addSubview:coverImg];
    
    UILabel *ttvoice_sweet_newtt_categoryLab = [UILabel new];
    ttvoice_sweet_newtt_categoryLab.textColor = [UIColor whiteColor];
    ttvoice_sweet_newtt_categoryLab.font = TTGlobleMediumFont(10);
    [self.contentView addSubview:ttvoice_sweet_newtt_categoryLab];
    self.ttvoice_sweet_newtt_categoryLab = ttvoice_sweet_newtt_categoryLab;



    UILabel *lab1 = [UILabel new];
    lab1.textColor = [[UIColor whiteColor] colorWithAlphaComponent:0.5];
    lab1.font = TTGlobleRegularFont(12);
    self.ttvoice_sweet_newtt_userNameLab = lab1;
    [self.contentView addSubview:lab1];

    UILabel *lab2 = [UILabel new];
    lab2.textColor = [UIColor whiteColor];
    lab2.font = TTGlobleRegularFont(14);
    self.ttvoice_sweet_newtt_roomNameLab = lab2;
    [self.contentView addSubview:lab2];
    
    UIImageView *ttvoice_sexImg = [UIImageView new];
    self.ttvoice_sexyImg = ttvoice_sexImg;
    [self.contentView addSubview:ttvoice_sexImg];

    
    [coverImg whc_AutoSize:0 top:0 right:0 bottom:0];

    
    ttvoice_sexImg.whc_BottomSpaceEqualViewOffset(coverImg, 0).whc_RightSpaceEqualViewOffset(coverImg, TT_ScaleWidth(10)).whc_Size(TT_ScaleWidth(15), TT_ScaleWidth(15));
    
    ttvoice_sweet_newtt_categoryLab.whc_LeftSpace(8).whc_TopSpace(6).whc_Height(TT_ScaleWidth(17));
    
    bgimg.whc_SizeEqualView(ttvoice_sweet_newtt_categoryLab).whc_CenterToView(CGPointZero, ttvoice_sweet_newtt_categoryLab);


    
    YYAnimatedImageView *animImg = [[YYAnimatedImageView alloc] init];
    self.ttvoice_anim = animImg;
    [self.contentView addSubview:animImg];
    animImg.whc_LeftSpaceEqualViewOffset(ttvoice_sweet_newtt_categoryLab, 7).whc_Size(TT_ScaleWidth(8), TT_ScaleWidth(9)).whc_CenterYToView(0, ttvoice_sweet_newtt_categoryLab);




    lab2.whc_BottomSpace(6).whc_LeftSpace(8).whc_RightSpace(8);
    lab1.whc_LeftSpaceEqualView(lab2).whc_BottomSpaceToView(-3, lab2).whc_RightSpaceEqualView(lab2);


    
    

    self.ttvoice_sweet_newtt_bgImg.ttvoice_sweet_newtt_gradientType = YZEGradientTypeLeftToRight;
    
    UIImageView *imgpk = [[UIImageView alloc]initWithImage:TTIMGMake(ZFJ_NSSTRING(((char []) {216, 197, 197, 199, 245, 198, 195, 220, 207, 245, 198, 195, 217, 222, 245, 195, 196, 218, 193, 0})))];

    [self.contentView addSubview:imgpk];
    self.ttvoice_inpkImg = imgpk;
    imgpk.whc_RightSpace(6).whc_TopSpace(6).whc_Size(50, 20);
    imgpk.hidden = true;
    
    CornerViewBorderRadius(coverImg, 5, 0, [UIColor clearColor]);
    CornerViewBorderRadius(ttvoice_sweet_newtt_categoryLab, TT_ScaleWidth(17/2), 0, [UIColor clearColor]);

    ttvoice_sexImg.hidden = true;
    
    
    UIButton *newtt_maskView = [UIButton new];
    [newtt_maskView setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = TTRGBColor(0x000000, 0);
        graColor.toColor =  TTRGBColor(0x000000, 0.3);
        graColor.type = QQGradualChangeTypeUpToDown;
    } size:CGSizeMake(TT_ScaleWidth(160),  TT_ScaleWidth(60)) cornerRadius:QQRadiusMake(0, 0, 5, 5)] forState:UIControlStateNormal];
    [self.contentView addSubview:newtt_maskView];
    newtt_maskView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
    [self.contentView sendSubviewToBack:newtt_maskView];
    [self.contentView sendSubviewToBack:coverImg];
}

- (void)setModel:(YZELiveRoomCategoryModel *)model{
    
    [self.ttvoice_sweet_newtt_roomCoverImg ttvoiceFc_setImageWithGiftUrl:model.room_cover];
    self.ttvoice_sweet_newtt_roomNameLab.text = model.live_room_title;
    self.ttvoice_sweet_newtt_userNameLab.text = model.user_nickname;
    self.ttvoice_sweet_newtt_categoryLab.text = [NSString stringWithFormat:@"     %@  ",model.live_room_category_name];

    if ([model.user_gender isEqualToString:ZFJ_NSSTRING(((char []) {204, 207, 199, 203, 198, 207, 0}))]) {

        self.ttvoice_sexyImg.image = [QYCLA_Image ttvoiceFc_imageNamed:SWEETMD(((char []) {205, 207, 196, 206, 207, 216, 245, 204, 207, 199, 203, 198, 207, 0}))];
    } else {
        self.ttvoice_sexyImg.image = [QYCLA_Image ttvoiceFc_imageNamed:SWEETMD(((char []) {205, 207, 196, 206, 207, 216, 245, 199, 203, 198, 207, 0}))];
    }
    
    self.ttvoice_inpkImg.hidden = ![model.in_pk_flg isEqualToString:@"Y"];



    
    [self.ttvoice_sweet_newtt_bgImg layoutIfNeeded];
}

- (void)layoutSubviews{
    [super layoutSubviews];
    [self.ttvoice_sweet_newtt_bgImg ttvoiceFc_cornerAllCornersWithCornerRadius:TT_ScaleWidth(12)];
}

@end
