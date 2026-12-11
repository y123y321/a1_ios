
#import "QYCLA_UserRoomCell.h"

#import "WHC_AutoLayout.h"

@interface QYCLA_UserRoomCell ()
@property (nonatomic, weak) QYCLA_BUserImageView *roomCoverImageView;
@property (nonatomic, weak) UILabel *roomNameLabel;
@property (nonatomic, weak) UIImageView *qyParm_userTypeLabel;
@property (nonatomic, weak) UIImageView *numberIconImageView;
@property (nonatomic, weak) UILabel *qyParm_roomNumberLabel;
@property (nonatomic, weak) UIImageView *qyParm_roomStatusImageView;
@property (nonatomic, weak) UIImageView *qyParm_roomLockImageView;
@property (nonatomic, strong) QYCLA_UserRoomLayout *layout;


@property (nonatomic, weak) UIView *qyParm_roomTypeView;
@property (nonatomic, weak) UILabel *qyParm_roomTypeLabel;
@property(nonatomic, weak) UIImageView *qyParm_categoryBtn;

@end

static NSString * const reuseId = @"QYCLA_UserRoomCell";
@implementation QYCLA_UserRoomCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_UserRoomCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    if (!cell) {
        cell = [[QYCLA_UserRoomCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

+ (instancetype)qyFunc_cellWithTableView2:(UITableView *)tableView {
    
    QYCLA_UserRoomCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    if (!cell) {
        cell = [[QYCLA_UserRoomCell alloc] initWithStyle2:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self qyFunc_setUpCell];
    }
    return self;
}

- (instancetype)initWithStyle2:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self qyFunc_setUpCell];
        [self setupLayout];
    }
    return self;
}

- (void)setupLayout {
    self.roomCoverImageView.whc_SizeWH(kScaleWidth(60)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(28));
    self.roomNameLabel.whc_LeftSpaceToView(kScaleWidth(13), self.roomCoverImageView).whc_TopSpaceEqualViewOffset(self.roomCoverImageView, 3).whc_RightSpace(kScaleWidth(20));
    self.qyParm_roomNumberLabel.whc_BottomSpaceEqualViewOffset(self.roomCoverImageView, 3).whc_LeftSpaceEqualView(self.roomNameLabel);
}

- (void)qyFunc_setUpCell {
    self.selectionStyle = UITableViewCellSelectionStyleNone;

    UIView *bgaconView = [UIView new];
    bgaconView.layer.cornerRadius = kScaleWidth(8);
    bgaconView.layer.borderWidth = 1;
    bgaconView.layer.borderColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:1.0].CGColor;
    bgaconView.layer.backgroundColor = kWhiteColor.CGColor;
    bgaconView.layer.shadowOffset = CGSizeMake(0,0);
    bgaconView.layer.shadowOpacity = 1;
    bgaconView.layer.shadowRadius = 4;
    bgaconView.layer.shadowColor = [UIColor colorWithRed:244/255.0 green:245/255.0 blue:250/255.0 alpha:0.02].CGColor;
    [self.contentView addSubview:bgaconView];
    bgaconView.whc_Size(kScaleWidth(343), kScaleWidth(84)).whc_Center(0, 0);
    
    
    QYCLA_BUserImageView *roomCoverImageView = [[QYCLA_BUserImageView alloc] init];
    roomCoverImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:roomCoverImageView];
    self.roomCoverImageView = roomCoverImageView;
    
    UILabel *roomNameLabel = [[UILabel alloc] init];
    roomNameLabel.textColor = kTitleColor222;
    roomNameLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:roomNameLabel];
    self.roomNameLabel = roomNameLabel;
    
    UIView *view = [UIView new];
    UIImageView *bgimg = [UIImageView new];
    bgimg.tag = 88;
    [view addSubview:bgimg];
    bgimg.whc_Center(0, 0);
    [self.contentView addSubview:view];
    self.qyParm_roomTypeView = view;
    
    SDAnimatedImage *image = [SDAnimatedImage imageNamed:[kHMD("discovery_white_proess")qyFunc_AppendGif]];
    SDAnimatedImageView *qyParm_amplitudeView = [[SDAnimatedImageView alloc] initWithImage:image];
    [view addSubview:qyParm_amplitudeView];
    qyParm_amplitudeView.whc_LeftSpace(4).whc_CenterY(0).whc_Size(kScaleWidth(8), kScaleWidth(8));
    
    
    UILabel *qyParm_typeLab = [UILabel new];
    qyParm_typeLab.textColor = [UIColor whiteColor];
    qyParm_typeLab.font = kGlobelRegularFont(10);
    [view addSubview:qyParm_typeLab];
    qyParm_typeLab.whc_CenterY(0).whc_LeftSpaceToView(2, qyParm_amplitudeView);
    self.qyParm_roomTypeLabel = qyParm_typeLab;
    
    UIImageView *qyParm_userTypeLabel = [[UIImageView alloc] init];
    [self.contentView  addSubview:qyParm_userTypeLabel];
    self.qyParm_userTypeLabel = qyParm_userTypeLabel;
    
    
    UIImageView *numberIconImageView = [[UIImageView alloc] init];
    numberIconImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("pretty_number_icon")];

    [self.contentView addSubview:numberIconImageView];
    self.numberIconImageView = numberIconImageView;
    
    UILabel *qyParm_roomNumberLabel = [[UILabel alloc] init];
    qyParm_roomNumberLabel.textColor = kTitleColor999;
    qyParm_roomNumberLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:qyParm_roomNumberLabel];
    self.qyParm_roomNumberLabel = qyParm_roomNumberLabel;
    
    UIImageView *but = [UIImageView new];
    self.qyParm_categoryBtn = but;
    [self.contentView addSubview:but];
    but.whc_Size(kScaleWidth(34), kScaleWidth(18)).whc_LeftSpaceEqualView(roomNameLabel).whc_CenterYToView(0, qyParm_roomNumberLabel);

    UIImageView *qyParm_roomStatusImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_roomStatusImageView];
    self.qyParm_roomStatusImageView = qyParm_roomStatusImageView;
    
    UIImageView *qyParm_roomLockImageView = [[UIImageView alloc] init];
    qyParm_roomLockImageView.image =   [QYCLA_Image qyFunc_imageNamed:kHMD("voice_room_home_lock_icon")];


    [self.contentView addSubview:qyParm_roomLockImageView];
    self.qyParm_roomLockImageView = qyParm_roomLockImageView;
    
}

- (void)roomSetDatamodel:(NSString *)room_cover :(NSString *)roomName :(NSString *)roomNum {
    [self.roomCoverImageView qyFunc_setImageWithUrl:room_cover];
    self.roomNameLabel.text = roomName;
    self.qyParm_roomNumberLabel.text = kstrForMat(kHMD("ID:"), roomNum);

}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_UserRoomLayout *)layout {
    self.layout = layout;
    UIImageView *qyParm_img = [self.qyParm_roomTypeView viewWithTag:88];
    
    if ([layout.model.room_category isEqualToString:qyParm_MCORoomTagLive]) {
        self.qyParm_roomTypeLabel.text = @"直播间";
        [qyParm_img setImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
            graColor.fromColor = kColor(0x9F7FFF);
            graColor.toColor = kColor(0xB53EFF);
            graColor.type = QQGradualChangeTypeLeftToRight;
        } size:CGSizeMake(kScaleWidth(48), kScaleWidth(15)) cornerRadius:QQRadiusMakeSame(kScaleWidth(3))]];
    }else{
        self.qyParm_roomTypeLabel.text = @"派对房间";
        [qyParm_img setImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
            graColor.fromColor = kColor(0xFF7FC1);
            graColor.toColor = kColor(0xF43EFF);
            graColor.type = QQGradualChangeTypeLeftToRight;
        } size:CGSizeMake(kScaleWidth(58), kScaleWidth(15)) cornerRadius:QQRadiusMakeSame(kScaleWidth(3))]];
    }

    
    
    [self.roomCoverImageView qyFunc_setImageWithUrl:layout.model.room_cover];
    self.roomNameLabel.text = layout.roomName;
    self.qyParm_roomNumberLabel.text = layout.qyParm_roomNumber;
    
    self.qyParm_userTypeLabel.image = [QYCLA_Image qyFunc_imageNamed:[layout.model.user_role_flg qyFunc_returnUserRoleIcon]];

    self.qyParm_roomLockImageView.hidden = ![layout.model.room_auth_flg isEqualToString:@"Y"];

    self.numberIconImageView.hidden = ![layout.model.room_number qyFunc_isSpecialNumber];
    
    if (layout.model.category_bg.isNotBlank) {
        [self.qyParm_categoryBtn qyFunc_setImageWithUrl:layout.model.category_bg];
    }else{
        [self.qyParm_categoryBtn setImage:[UIImage new]];
    }
    
    
    self.qyParm_roomTypeView.frame = self.layout.qyParm_roomTypeViewLayout;
    
    self.roomCoverImageView.frame = self.layout.roomCoverLayout;
    
    self.roomNameLabel.frame = self.layout.roomNameLayout;
    
    self.qyParm_userTypeLabel.frame = self.layout.qyParm_userTypeLayout;
    
    self.qyParm_roomNumberLabel.frame = self.layout.qyParm_roomNumberLayout;
    self.numberIconImageView.frame = self.layout.numberIconLayout;
    
    self.qyParm_roomStatusImageView.frame = self.layout.qyParm_roomStatusLayout;
    
    self.qyParm_roomLockImageView.frame = self.layout.qyParm_roomLockLayout;
}

- (void)qyFunc_tapAvatar {
    
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self.roomCoverImageView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];

    
}


- (void)qyFunc_serarchStr:(NSString *)searchStr {
    
    if (!searchStr.isNotBlank) {
        return;
    }
    
    self.roomNameLabel.attributedText = [QYCLA_YZEGlobalTool qyFunc_stringWithHighLightSubstring:self.roomNameLabel.text substring:searchStr];
}

    

@end
