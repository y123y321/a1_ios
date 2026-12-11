
#import "QYCLA_YZEHomePartyCollectionCell.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_HomeCategoryModel.h"

#import "QYCLA_VoiceRoomBaseModel.h"
#import "QYCLA_HomeFollowModel.h"

@interface QYCLA_YZEHomePartyCollectionCell()
@property (weak, nonatomic) IBOutlet UIImageView *qyParm_roomImg;
@property (weak, nonatomic) IBOutlet UILabel *qyParm_hotLab;
@property (weak, nonatomic) IBOutlet UILabel *qyParm_typeLab;
@property (weak, nonatomic) IBOutlet UIImageView *bottomImg;
@property (weak, nonatomic) IBOutlet UILabel *qyParm_nameLab;

@property(nonatomic, strong) UIImageView *pkTitle_ImgView;
@end

@implementation QYCLA_YZEHomePartyCollectionCell

- (void)awakeFromNib {
    [super awakeFromNib];
    [_bottomImg setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("yze_home_img_projection")]];

    _bottomImg.contentMode = UIViewContentModeScaleAspectFill;
    _qyParm_hotLab.textColor =[UIColor whiteColor];
    _qyParm_typeLab.textColor =[UIColor whiteColor];
    _qyParm_nameLab.textColor =kTitleColor222;
    _qyParm_hotLab.font = kGlobelRegularFont(12);
    _qyParm_typeLab.font = kGlobelRegularFont(10);
    _qyParm_nameLab.font = kGlobelRegularFont(12);
    _qyParm_roomImg.contentMode = UIViewContentModeScaleToFill;
    _qyParm_roomImg.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_HeightWidthRatio(1);
    
    CGFloat margh = kScaleWidth(7);
    
    SDAnimatedImage *image = [SDAnimatedImage imageNamed:[kHMD("discovery_white_proess")qyFunc_AppendGif]];


    SDAnimatedImageView *qyParm_amplitudeView = [[SDAnimatedImageView alloc] initWithImage:image];
    [self.contentView addSubview:qyParm_amplitudeView];
    qyParm_amplitudeView.whc_Size(kScaleWidth(10), kScaleWidth(10)).whc_LeftSpaceEqualViewOffset(_qyParm_roomImg, margh).whc_BottomSpaceEqualViewOffset(_qyParm_roomImg, 5);

    _qyParm_typeLab.whc_RightSpaceEqualViewOffset(_qyParm_roomImg, margh).whc_CenterYToView(0, qyParm_amplitudeView);
    _qyParm_hotLab.whc_LeftSpaceToView(5, qyParm_amplitudeView).whc_CenterYToView(0, qyParm_amplitudeView);
    
    _bottomImg.whc_TopSpaceToView(0, _qyParm_roomImg).whc_Height(kScaleWidth(38)).whc_LeftSpace(0).whc_RightSpace(0);
    _qyParm_nameLab.whc_Height(kScaleWidth(29)).whc_TopSpaceEqualView(_bottomImg).whc_LeftSpace(margh).whc_RightSpace(margh);
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    });
    
    UIButton *qyParm_maskView = [UIButton new];
    [qyParm_maskView setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = kRGBColor(0x000000, 0);
        graColor.toColor =  kRGBColor(0x000000, 0.3);
        graColor.type = QQGradualChangeTypeUpToDown;
    } size:CGSizeMake(self.width,  kScaleWidth(10)+10) cornerRadius:QQRadiusZero] forState:UIControlStateNormal];
    [self.contentView addSubview:qyParm_maskView];
    qyParm_maskView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpaceEqualViewOffset(_qyParm_roomImg, 0).whc_Height(kScaleWidth(10)+10);
    [self.contentView sendSubviewToBack:qyParm_maskView];
    [self.contentView sendSubviewToBack:self.qyParm_roomImg];

    
    
    UIImageView *titleImg = [UIImageView new];
    [self.contentView addSubview:titleImg];
    titleImg.whc_Size(kScaleWidth(58), kScaleWidth(20)).whc_TopSpace(3).whc_LeftSpace(3);
    self.pkTitle_ImgView = titleImg;
    titleImg.hidden = true;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_HomeCategoryModel *)model{
    [self.qyParm_roomImg qyFunc_setImagePlaceWithUrl:model.room_cover];
    self.qyParm_nameLab.text = model.room_name;
    self.qyParm_typeLab.text = model.category_type;
    if ([model.room_online_count integerValue] > 999) {
        self.qyParm_hotLab.text = kHMD("999+");

    } else {
        self.qyParm_hotLab.text = model.room_online_count;
    }
    
        self.pkTitle_ImgView.hidden = true;
}

- (void)qyFunc_setCellDataWithModel2:(YZELiveRecommendModel *)model{
        [self.qyParm_roomImg qyFunc_setImagePlaceWithUrl:model.cover];
        self.qyParm_nameLab.text = model.title;
        self.qyParm_typeLab.text = model.category_show;
            self.qyParm_hotLab.hidden = true;

}

- (void)qyFunc_setCellDataWithModel3:(WQWHomeFollowRoomModel *)model{
    [self.qyParm_roomImg qyFunc_setImagePlaceWithUrl:model.room_cover];
    self.qyParm_nameLab.text = model.room_name;
    self.qyParm_typeLab.text = model.category_name;
    
    if ([model.score integerValue] > 999) {
        self.qyParm_hotLab.text = kHMD("999+");

    } else {
        self.qyParm_hotLab.text = model.score;
    }
    self.qyParm_nameLab.font = kGlobelRegularFont(14);
    self.qyParm_nameLab.whc_ClearLayoutAttr();
    self.bottomImg.whc_ClearLayoutAttr();
    
    [self.bottomImg setImage:kIMAGEMake(kHMD("live_room_bottom_shadow"))];


    self.qyParm_nameLab.whc_TopSpaceToView(0, self.qyParm_roomImg).whc_LeftSpace(6).whc_RightSpace(6).whc_Height(kScaleWidth(44));
    self.bottomImg.whc_TopSpaceEqualView( self.qyParm_nameLab).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(50));
}

@end
