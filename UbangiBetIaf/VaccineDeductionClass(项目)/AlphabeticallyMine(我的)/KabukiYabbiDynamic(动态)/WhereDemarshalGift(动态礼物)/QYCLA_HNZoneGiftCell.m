
#import "QYCLA_HNZoneGiftCell.h"
#import "QYCLA_UserInfoBaseLevelView.h"

@interface QYCLA_HNZoneGiftCell ()
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;

@property (nonatomic, weak) UIImageView *qyParm_sexImageView;
@property (nonatomic, weak) UIImageView *qyParm_richImageView;
@property (nonatomic, weak) UIImageView *qyParm_charmImageView;

@property (nonatomic, weak) QYCLA_UserInfoBaseLevelView *qyParm_userLevelView;


@property (nonatomic, weak) UIImageView *qyParm_giftImageView;
@property (nonatomic, weak) UILabel *qyParm_contentLabel;

@property (nonatomic, strong) QYCLA_HNZoneGiftLayout *layout;
@end
static NSString *const reuseId = @"QYCLA_HNZoneGiftCell";
@implementation QYCLA_HNZoneGiftCell

+ (instancetype)qyFunc_createCellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_HNZoneGiftCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_HNZoneGiftCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    QYCLA_UserInfoBaseLevelView *qyParm_levelView = [QYCLA_UserInfoBaseLevelView new];
    [self.contentView addSubview:qyParm_levelView];
    self.qyParm_userLevelView = qyParm_levelView;
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_avatarImageView.layer.masksToBounds = YES;
    qyParm_avatarImageView.userInteractionEnabled = YES;
    qyParm_avatarImageView.layer.cornerRadius = COMMENT_AVATAR_WIDTH_HEIGHT * 0.5;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(buttonClick)]];
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textColor = kTitleColor666;
    qyParm_nicknameLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
  
    
    UIImageView *qyParm_sexImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_sexImageView];
    self.qyParm_sexImageView = qyParm_sexImageView;
    
 
    
    
    UILabel *qyParm_contentLabel = [[UILabel alloc] init];
    qyParm_contentLabel.textColor = kTitleColor222;
    qyParm_contentLabel.font =  kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
    UIImageView *qyParm_giftImageView = [[UIImageView alloc] init];
    qyParm_giftImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_giftImageView.layer.masksToBounds = YES;
    qyParm_giftImageView.layer.cornerRadius = kScaleWidth(3);
    [self.contentView addSubview:qyParm_giftImageView];
    self.qyParm_giftImageView = qyParm_giftImageView;
   
}


- (void)buttonClick {
    
    if (self.qyParm_avatarHandler) {
        self.qyParm_avatarHandler(self.layout);
    }
    
    
}

- (void)qyFunc_setCellWithLayout:(QYCLA_HNZoneGiftLayout *)layout{
    self.layout = layout;
    
    HNZoneGiftModel *qyParm_giftModel = layout.qyParm_giftModel;
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:qyParm_giftModel.user_avatar];
    
    self.qyParm_nicknameLabel.text = layout.qyParm_nicknameString;
    
    _qyParm_sexImageView.image = [QYCLA_Image qyFunc_imageNamed:[qyParm_giftModel.user_gender qyFunc_returnSexImageNamedWithUserGender]];
    
    
    [self.qyParm_userLevelView setQyParm_levelImg:qyParm_giftModel.user_rich_level qyParm_charm:qyParm_giftModel.user_charm_level jw:qyParm_giftModel.user_nobility_source];
    [self.qyParm_userLevelView setOrigin:layout.qyParm_userLevelViewLayout.origin];
    
    self.qyParm_contentLabel.text = layout.qyParm_contentString;;
    
    [self.qyParm_giftImageView qyFunc_setImageWithUrl:qyParm_giftModel.gift_logo];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_avatarImageView.frame = self.layout.qyParm_avatarImageViewLayout;
    
  
    
    self.qyParm_nicknameLabel.frame = self.layout.qyParm_nicknameLabelLayout;
    
   
    self.qyParm_sexImageView.frame = self.layout.qyParm_sexImageViewLayout;
   
    
    self.qyParm_contentLabel.frame = self.layout.qyParm_contentLabelLayout;
    
    self.qyParm_giftImageView.frame = self.layout.qyParm_giftImageViewLayout;
    
   
}


@end
