
#import "QYCLA_WQWFollowPartyCell.h"
#import "WHC_AutoLayout.h"

#import "QYCLA_HomeFollowModel.h"


@interface QYCLA_WQWFollowPartyCell()
@property(nonatomic, weak) QYCLA_BUserImageView *roomCoverImg;

@property(nonatomic, weak) UILabel *roomNameLab;
@property(nonatomic, weak) UILabel *qyParm_detailLab;
@property(nonatomic, weak) UIButton *qyParm_categoryLab;

@end

@implementation QYCLA_WQWFollowPartyCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    UIImageView *qyParm_img = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("icon_follow_party_shadow"))];

    [self.contentView addSubview:qyParm_img];
    [qyParm_img whc_AutoSize:0 top:0 right:0 bottom:0];
    
    QYCLA_BUserImageView *roomCoverImg = [QYCLA_BUserImageView new];
    
    roomCoverImg.contentMode = UIViewContentModeScaleAspectFill;

    [self.contentView addSubview:roomCoverImg];
    self.roomCoverImg = roomCoverImg;
    UILabel *roomNameLab = [UILabel new];
    roomNameLab.font = kGlobelMediumFont(14);
    roomNameLab.textColor = kTitleColor222;
    [self.contentView addSubview:roomNameLab];
    self.roomNameLab = roomNameLab;
    UILabel *roomNameLab2 = [UILabel new];
    roomNameLab2.font = kGlobelRegularFont(12);
    roomNameLab2.textColor = kTitleColor999;
    [self.contentView addSubview:roomNameLab2];
    self.qyParm_detailLab = roomNameLab2;
    
    UIButton *lab = [UIButton new];
    [lab.titleLabel setFont:kGlobelRegularFont(10)];
    [lab setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [self.contentView addSubview:lab];
    self.qyParm_categoryLab = lab;
    
    

    
    roomCoverImg.whc_Size(kScaleWidth(54), kScaleWidth(54)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(18));
    lab.whc_LeftSpaceToView(8, roomCoverImg).whc_TopSpaceEqualViewOffset(roomCoverImg, 4).whc_Height(kScaleWidth(15)).whc_Width(kScaleWidth(32));
    roomNameLab.whc_CenterYToView(0, lab).whc_LeftSpaceToView(7, lab).whc_RightSpace(kMargin15);
    roomNameLab2.whc_BottomSpaceEqualViewOffset(roomCoverImg, 4).whc_LeftSpaceEqualView(lab).whc_RightSpace(kMargin15);
    kCornerViewBorderRadius(roomCoverImg, 8, 1, kColor(0xFF7575));
    
}

- (void)setModel:(WQWHomeFollowRoomModel *)model{
    [self.roomCoverImg qyFunc_setImageWithUrl:model.room_cover];
    self.roomNameLab.text = model.room_name;
    self.qyParm_detailLab.text = model.room_welcome_word;
    
    [self.qyParm_categoryLab setTitle:model.category_name  forState:UIControlStateNormal];
    NSArray *colorArr = [model.room_category qyFunc_returnColorArrayWithCategoryType];
    [self.qyParm_categoryLab setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = colorArr[0];
        graColor.toColor = colorArr[1];
        graColor.type = QQGradualChangeTypeLeftToRight;
    } size:CGSizeMake(kScaleWidth(32), kScaleWidth(15)) cornerRadius:QQRadiusMakeSame(kScaleWidth(7.5))] forState:UIControlStateNormal];
}

@end
