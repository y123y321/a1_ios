
#import "QYCLA_RoomListBaseCell.h"


@interface QYCLA_RoomListBaseCell ()


@end

@implementation QYCLA_RoomListBaseCell


- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = kColor(0xffffff);
        [self qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(9)];
        [self qyFunc_setUpCell];
        [self qyFunc_config];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    QYCLA_BUserImageView *qyParm_coverImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_coverImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_coverImageView];
    self.qyParm_coverImageView = qyParm_coverImageView;

    
    UIButton *qyParm_maskView = [UIButton new];
    [qyParm_maskView setBackgroundImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.fromColor = kRGBColor(0x000000, 0);
        graColor.toColor =  kRGBColor(0x000000, 0.5);
        graColor.type = QQGradualChangeTypeUpToDown;
    } size:CGSizeMake(self.width,  kScaleWidth(60)) cornerRadius:QQRadiusZero] forState:UIControlStateNormal];
    [self.contentView addSubview:qyParm_maskView];
    self.qyParm_maskImageView = qyParm_maskView;

    
    UILabel *qyParm_onlineLabel = [[UILabel alloc] init];
    qyParm_onlineLabel.textColor = kColor(0xffffff);
    
    [self.contentView addSubview:qyParm_onlineLabel];
    self.qyParm_onlineLabel = qyParm_onlineLabel;
    
    UILabel *qyParm_typeLabel = [[UILabel alloc] init];
    qyParm_typeLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_typeLabel.textColor = kColor(0xffffff);
    
    [self.contentView addSubview:qyParm_typeLabel];
    self.qyParm_typeLabel = qyParm_typeLabel;
    
 
    UILabel *roomNameLabel = [[UILabel alloc] init];
    roomNameLabel.textColor = kTitleColor222;
    [self.contentView addSubview:roomNameLabel];
    self.roomNameLabel = roomNameLabel;
    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textColor = kColor(0xffffff);
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    UIImageView *qyParm_lockImageView = [[UIImageView alloc] init];
    qyParm_lockImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("voice_room_home_lock_icon")];

    [self.contentView addSubview:qyParm_lockImageView];
    self.qyParm_lockImageView = qyParm_lockImageView;
    
    self.qyParm_numLabel = [[UILabel alloc] init];
    self.qyParm_numLabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_numLabel.backgroundColor = kThemeColor;
    self.qyParm_numLabel.textColor = [UIColor whiteColor];
    self.qyParm_numLabel.font = kGlobelRegularFont(10);
    [qyParm_coverImageView addSubview:self.qyParm_numLabel];
}

- (void)qyFunc_config {
    
}



- (void)qyFunc_setCellDataWithModel:(QYCLA_HomeCategoryModel *)model{
    self.model = model;
    
    if (model.room_hot_reward_number.intValue < 4) {
        self.qyParm_numLabel.text = kstrForMat(@"最热TOP", model.room_hot_reward_number);
        self.qyParm_numLabel.hidden = false;
    } else {
        self.qyParm_numLabel.hidden = true;
    }
    
    [self.qyParm_coverImageView qyFunc_setImageWithUrl:model.room_cover];

    self.roomNameLabel.text = model.room_name;
    
    self.qyParm_typeLabel.text = model.category_type;
    
    if ([model.room_online_count integerValue] > 999) {
        self.qyParm_onlineLabel.text = kHMD("999+");

    } else {
        self.qyParm_onlineLabel.text = model.room_online_count;
    }
    
  
    self.qyParm_lockImageView.hidden = ![model.room_auth_flg isEqualToString:@"Y"];




 
    

    self.qyParm_nicknameLabel.text = model.user_nickname;
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
   CGFloat coverX = 0;
   CGFloat coverY = 0;
   CGFloat coverW = self.width;
   CGFloat coverH = coverW * 1.03;
   self.qyParm_coverImageView.frame = CGRectMake(coverX, coverY, coverW, coverH);
   [self.qyParm_coverImageView qyFunc_cornerAllCornersWithCornerRadius:0];

    self.qyParm_lockImageView.frame = self.qyParm_coverImageView.frame;
    
    CGFloat maskImageViewH = kScaleWidth(60) * self.model.proportion;
    CGFloat maskImageViewX = 0;
    CGFloat maskImageViewY = coverH - maskImageViewH;
    CGFloat maskImageViewW = coverW - maskImageViewX * 2;
    self.qyParm_maskImageView.frame = CGRectMake(maskImageViewX, maskImageViewY, maskImageViewW, maskImageViewH);
    
   CGFloat typeW = [self.qyParm_typeLabel.text qyFunc_sizeWithFont:self.qyParm_typeLabel.font].width + kScaleWidth(12) * self.model.proportion;
   CGFloat typeH = kScaleWidth(13) * self.model.proportion;
   CGFloat typeX = self.width - typeW - kScaleWidth(10) * self.model.proportion;
   CGFloat typeY = coverH - typeH - kScaleWidth(10) * self.model.proportion;
   self.qyParm_typeLabel.frame = CGRectMake(typeX, typeY, typeW, typeH);
   [self.qyParm_typeLabel qyFunc_cornerAllCornersWithCornerRadius:typeH * 0.5];
   
   CGFloat onlineImageW = kScaleWidth(10) * self.model.proportion;
   CGFloat onlineImageH = kScaleWidth(10) * self.model.proportion;
   CGFloat onlineImageX = kScaleWidth(10) * self.model.proportion;
   CGFloat onlineImageY = typeY + (typeH - onlineImageH) * 0.5;
   self.qyParm_amplitudeView.frame = CGRectMake(onlineImageX, onlineImageY, onlineImageW, onlineImageH);
    
  
    
   
   CGFloat onlineW = [self.qyParm_onlineLabel.text qyFunc_sizeWithFont:self.qyParm_onlineLabel.font].width;
   CGFloat onlineX = kScaleWidth(27) * self.model.proportion;
   CGFloat onlineH = kScaleWidth(13) * self.model.proportion;
   CGFloat onlineY = typeY + (typeH - onlineH) * 0.5;
   self.qyParm_onlineLabel.frame = CGRectMake(onlineX, onlineY, onlineW, onlineH);
   
    

    CGFloat roomNameH = kScaleWidth(16) * self.model.proportion;
    CGFloat margin = kScaleWidth(7) * self.model.proportion;
    CGFloat nicknameH = kScaleWidth(13) * self.model.proportion;

   CGFloat roomNameX = kScaleWidth(10) * self.model.proportion;
    CGFloat roomNameY = self.qyParm_coverImageView.bottom ;
   CGFloat roomNameW = self.width - roomNameX * 2;
   self.roomNameLabel.frame = CGRectMake(roomNameX, roomNameY, roomNameW, self.height - coverH);

   
   CGFloat nicknameX = roomNameX;
    CGFloat nicknameY = self.qyParm_onlineLabel.top - nicknameH - margin;
   CGFloat nicknameW = roomNameW;
   self.qyParm_nicknameLabel.frame = CGRectMake(nicknameX, nicknameY, nicknameW, nicknameH);
    
    
    
    self.qyParm_numLabel.frame = CGRectMake(0, 0, kScaleWidth(60), kScaleWidth(22));
    [self.qyParm_numLabel qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft|UIRectCornerBottomRight) cornerRadius:9];
    
}

@end
