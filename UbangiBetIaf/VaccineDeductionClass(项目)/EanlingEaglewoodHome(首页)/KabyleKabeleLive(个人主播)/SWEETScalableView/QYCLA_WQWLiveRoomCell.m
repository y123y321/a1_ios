
#import "QYCLA_WQWLiveRoomCell.h"
#import "QYCLA_AmplitudeView.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_HomeCategoryModel.h"
#import "QYCLA_HomeFollowModel.h"


@interface QYCLA_WQWLiveRoomCell()
@property(nonatomic, weak) QYCLA_BUserImageView *roomCoverImg;

@property(nonatomic, weak) UILabel *roomNameLab;
@property(nonatomic, weak) UILabel *qyParm_userNameLab;
@property(nonatomic, weak) UILabel *qyParm_hotLab;
@property(nonatomic, weak) UILabel *qyParm_categoryLab;
@property(nonatomic, weak) UIImageView *qyParm_categoryImg;

@end

@implementation QYCLA_WQWLiveRoomCell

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
    
    UIImageView *qyParm_categoryView = [UIImageView new];
    [self.contentView addSubview:qyParm_categoryView];
    self.qyParm_categoryImg = qyParm_categoryView;
    QYCLA_AmplitudeView *qyParm_amplitudeView = [[QYCLA_AmplitudeView alloc] init];
    qyParm_amplitudeView.qyParm_amplitudeSize = CGSizeMake(kScaleWidth(1.5), kScaleWidth(10));
    qyParm_amplitudeView.qyParm_amplitudeColor = [UIColor whiteColor];
    qyParm_amplitudeView.qyParm_amplitudeInstanceWidth = kScaleWidth(4);
    qyParm_amplitudeView.qyParm_amplitudePosition = CGPointMake(2, kScaleWidth(14));
    [self.contentView addSubview:qyParm_amplitudeView];
    [qyParm_amplitudeView qyFunc_showAnimation];
    UILabel *qyParm_categoryLab = [UILabel new];
    qyParm_categoryLab.textColor = [UIColor whiteColor];
    qyParm_categoryLab.font = kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_categoryLab];
    self.qyParm_categoryLab = qyParm_categoryLab;
    

    
    UIImageView *bottomImg = [[UIImageView alloc] initWithImage:kIMAGEMake(kHMD("live_room_bottom_shadow"))];

    bottomImg.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:bottomImg];
    
    
    UILabel *lab1 = [UILabel new];
    lab1.textColor = [UIColor whiteColor];
    lab1.font = kGlobelRegularFont(12);
    self.qyParm_userNameLab = lab1;
    [self.contentView addSubview:lab1];

    UILabel *lab2 = [UILabel new];
    lab2.textColor = kTitleColor222;
    lab2.font = kGlobelRegularFont(14);
    self.roomNameLab = lab2;
    [self.contentView addSubview:lab2];

    
    UIImageView *rightView = [UIImageView new];
    rightView.tag = 888;
    [self.contentView addSubview:rightView];
    
    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("live_main_hot"))];

    [rightView addSubview:qyParm_img];
    
    UILabel *lab3 = [UILabel new];
    lab3.textColor = [UIColor whiteColor];
    lab3.font = [UIFont fontWithName:kHMD("Impact") size:kScaleWidth(10)];


    self.qyParm_hotLab = lab3;
    [rightView addSubview:lab3];
    lab3.whc_RightSpace(8).whc_CenterY(0);
    qyParm_img.whc_RightSpaceToView(2, lab3).whc_CenterY(0);



    
    coverImg.whc_LeftSpace(0).whc_TopSpace(0).whc_RightSpace(0).whc_HeightWidthRatio(1);
    
    
    qyParm_amplitudeView.whc_TopSpace(kScaleWidth(8)).whc_LeftSpace(kScaleWidth(16)).whc_Size(kScaleWidth(16), kScaleWidth(16));
    qyParm_categoryLab.whc_CenterYToView(0, qyParm_amplitudeView).whc_LeftSpaceToView(3, qyParm_amplitudeView);
    qyParm_categoryView.whc_LeftSpaceEqualViewOffset(qyParm_amplitudeView, -5).whc_RightSpaceEqualViewOffset(qyParm_categoryLab, -2).whc_Height(kScaleWidth(21)).whc_CenterYToView(0, qyParm_categoryLab);

    
    lab2.whc_TopSpaceToView(0, coverImg).whc_LeftSpace(6).whc_RightSpace(6).whc_Height(kScaleWidth(44));
    bottomImg.whc_TopSpaceEqualView(lab2).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(50));
    

    rightView.whc_RightSpace(0).whc_BottomSpaceEqualViewOffset(coverImg, kScaleWidth(8)).whc_LeftSpaceEqualViewOffset(qyParm_img, -8).whc_Height(kScaleWidth(20));
    lab1.whc_CenterYToView(0, rightView).whc_LeftSpace(8).whc_RightSpace(kScaleWidth(60));


    UIButton *qyParm_maskView = [UIButton new];
    [qyParm_maskView setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = kRGBColor(0x000000, 0);
        graColor.toColor =  kRGBColor(0x000000, 0.3);
        graColor.type = QQGradualChangeTypeUpToDown;
    } size:CGSizeMake(self.width,  kScaleWidth(20 + 16)) cornerRadius:QQRadiusZero] forState:UIControlStateNormal];
    [self.contentView addSubview:qyParm_maskView];
    qyParm_maskView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpaceEqualViewOffset(coverImg, 0).whc_Height(kScaleWidth(20 + 16));
    
    [self.contentView sendSubviewToBack:qyParm_maskView];
    [self.contentView sendSubviewToBack:coverImg];
    qyParm_maskView.userInteractionEnabled = false;

}

- (void)setModel:(YZELiveRoomCategoryModel *)model{
    [self.roomCoverImg qyFunc_setImageWithUrl:model.room_cover];
    self.roomNameLab.text = model.live_room_title;
    self.qyParm_userNameLab.text = model.user_nickname;
    self.qyParm_hotLab.text = model.room_online_count;
    self.qyParm_categoryLab.text = model.live_room_category_name;
    CGFloat w= [model.live_room_category_name widthForFont:kGlobelRegularFont(12)];
    self.qyParm_categoryLab.whc_Width(w + 7);
    [self.qyParm_categoryImg sd_setImageWithURL:[NSURL URLWithString:model.live_room_category_bg_image]];

    [self layoutIfNeeded];
}
- (void)setModel2:(WQWHomeFollowRoomModel *)model{
    [self.qyParm_categoryImg qyFunc_setImageWithUrl:model.live_room_category_bg_image];
    [self.roomCoverImg qyFunc_setImageWithUrl:model.room_cover.isNotBlank?model.room_cover:model.user_avatar];
    self.roomNameLab.text = model.room_name;
    self.qyParm_userNameLab.text = model.user_nickname;
    self.qyParm_hotLab.text = model.score;
    self.qyParm_categoryLab.text = model.category_name;
    CGFloat w= [model.category_name widthForFont:kGlobelRegularFont(12)];
    self.qyParm_categoryLab.whc_Width(w + 7);
    [self.qyParm_categoryImg sd_setImageWithURL:[NSURL URLWithString:model.live_room_category_bg_image]];
    [self layoutIfNeeded];
}

- (void)layoutSubviews{
    [super layoutSubviews];
    [self qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    UIImageView *but = [self.contentView viewWithTag:888];
    [but setImage:[UIImage imageWithColor:kRGBColor(0x000000, 0.3) size:CGSizeMake(but.width, but.height) cornerRadius:QQRadiusMake(kScaleWidth(10), 0, kScaleWidth(10), 0)]];
    

}

@end
