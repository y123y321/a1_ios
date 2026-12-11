
#import "QYCLA_UserRelationBaseCell.h"

@interface QYCLA_UserRelationBaseCell ()

@property (nonatomic, weak) UIImageView *qyParm_userTypeLabel;
@property (nonatomic, weak) UIImageView *qyParm_sexImageView;
@property (nonatomic, weak) UIImageView *qyParm_richImageView;
@property (nonatomic, weak) UIImageView *qyParm_charmImageView;
@property (nonatomic, weak) UIImageView *qyParm_liangImgView;

@property (nonatomic, weak) UIButton *qyParm_moreButton;
@property (nonatomic, strong) QYCLA_UserRelationBaseLayout *layout;
@end
static NSString *const reuseId = @"QYCLA_UserRelationBaseCell";
@implementation QYCLA_UserRelationBaseCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_UserRelationBaseCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_UserRelationBaseCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle =UITableViewCellSelectionStyleNone;
        self.backgroundColor = [UIColor clearColor];
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.textColor = kColor(0xffffff);
    qyParm_nicknameLabel.font = kGlobelRegularFont(14);
    [self.contentView  addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    
    QYCLA_XZLevelLabelView *view = [[QYCLA_XZLevelLabelView alloc] init];
    [self.contentView addSubview:view];
    self.qyParm_levelView = view;
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_UserRelationBaseLayout *)layout {
 
    self.layout = layout;

    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:self.layout.qyParm_baseModel.user_avatar];
    
    self.qyParm_nicknameLabel.text = self.layout.nickname;
    
        
    [self.qyParm_levelView setLevle:layout.qyParm_baseModel.user_rich_level qyParm_user_charm_level:layout.qyParm_baseModel.user_charm_level KnighthoodUrl:layout.qyParm_baseModel.user_nobility_source qyParm_userNum:layout.qyParm_baseModel.user_number role:layout.qyParm_baseModel.user_role_flg medal:@"" qyParm_isNew:@"" titleUrl:self.layout.qyParm_baseModel.user_title_source];




    

    [self setNeedsLayout];
    [self layoutIfNeeded];
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_nicknameLabel.frame = self.layout.qyParm_nicknameLayout;
    
    self.qyParm_avatarImageView.frame = self.layout.qyParm_avatarLayout;
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_avatarImageView.height * 0.5];
    
    self.qyParm_userTypeLabel.frame = self.layout.qyParm_userTypeLayout;
    [self.qyParm_userTypeLabel qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_userTypeLabel.height * 0.5];

    self.qyParm_sexImageView.frame = self.layout.qyParm_sexLayout;

        
    self.qyParm_levelView.frame = CGRectMake(self.qyParm_nicknameLabel.left, self.qyParm_nicknameLabel.bottom + kScaleWidth(13), self.qyParm_levelView.width, self.qyParm_levelView.height);
}

@end
