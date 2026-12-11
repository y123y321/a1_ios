
#import "QYCLA_HNZoneLikedCell.h"
#import "QYCLA_UserInfoBaseLevelView.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_HNZoneLikedCell ()
@property (nonatomic, weak) QYCLA_UserInfoBaseLevelView *qyParm_userLevelView;

@property (nonatomic, weak) UIImageView *qyParm_sexImageView;

@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;

@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UIImageView *qyParm_vipImageView;
@property (nonatomic, strong) HNZoneLikedModel *model;
@property (nonatomic, strong) HNZoneLikedModel *qyParm_likedModel;
@end
static NSString *const reuseId = @"QYCLA_HNZoneLikedCell";
@implementation QYCLA_HNZoneLikedCell

+ (instancetype)qyFunc_createCellWithTableView:(UITableView *)tableView {
    
    QYCLA_HNZoneLikedCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_HNZoneLikedCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self ttz_createCell];
        
    }
    return self;
}


- (void)ttz_createCell {
    
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_avatarImageView.layer.masksToBounds = YES;
    qyParm_avatarImageView.layer.cornerRadius = kScaleWidth(20);
    qyParm_avatarImageView.userInteractionEnabled = YES;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(buttonClick)]];
    
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    

    
      QYCLA_UserInfoBaseLevelView *qyParm_levelView = [QYCLA_UserInfoBaseLevelView new];
      [self.contentView addSubview:qyParm_levelView];
      self.qyParm_userLevelView = qyParm_levelView;
        
      UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
      qyParm_nicknameLabel.textColor = kTitleColor666;
      qyParm_nicknameLabel.font = kGlobelRegularFont(14);
      [self.contentView addSubview:qyParm_nicknameLabel];
      self.qyParm_nicknameLabel = qyParm_nicknameLabel;
      
    
      
      UIImageView *qyParm_sexImageView = [[UIImageView alloc] init];
      [self.contentView addSubview:qyParm_sexImageView];
      self.qyParm_sexImageView = qyParm_sexImageView;
    
    
    
    self.qyParm_avatarImageView.whc_LeftSpace(kMargin15).whc_Size(kScaleWidth(40), kScaleWidth(40)).whc_CenterY(0);
    
    self.qyParm_nicknameLabel.whc_LeftSpaceToView(kScaleWidth(8), self.qyParm_avatarImageView).whc_TopSpace(kMargin16);
    self.qyParm_sexImageView.whc_LeftSpaceToView(kScaleWidth(8), self.qyParm_nicknameLabel).whc_CenterYToView(0, self.qyParm_nicknameLabel).whc_Size(kSEXICONWIDTH, kSEXICONHEIGHT);
    self.qyParm_userLevelView.whc_TopSpaceToView(kScaleWidth(13), self.qyParm_nicknameLabel).whc_LeftSpaceToView(kScaleWidth(8), self.qyParm_avatarImageView);
}


- (void)buttonClick {
    
    if (self.qyParm_avatarHandler) {
        self.qyParm_avatarHandler(self.qyParm_likedModel);
    }
    
    
}

- (void)qyFunc_setCellWithData:(HNZoneLikedModel *)qyParm_likedModel {
    self.qyParm_likedModel = qyParm_likedModel;
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:qyParm_likedModel.user_avatar];
    
    self.qyParm_nicknameLabel.text = qyParm_likedModel.user_nickname;
    

        self.qyParm_vipImageView.hidden = YES;
    self.qyParm_sexImageView.image = [QYCLA_Image qyFunc_imageNamed:[qyParm_likedModel.user_gender qyFunc_returnSexImageNamedWithUserGender]];
    [self.qyParm_userLevelView setQyParm_levelImg:qyParm_likedModel.user_rich_level qyParm_charm:qyParm_likedModel.user_charm_level jw:qyParm_likedModel.user_nobility_source];
}

- (void)layoutSubviews {
    [super layoutSubviews];

}

@end
