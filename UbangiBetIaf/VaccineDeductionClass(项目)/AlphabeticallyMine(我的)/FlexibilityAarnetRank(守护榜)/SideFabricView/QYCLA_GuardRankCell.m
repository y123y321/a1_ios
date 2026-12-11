
#import "QYCLA_GuardRankCell.h"

@interface QYCLA_GuardRankCell ()

@property (nonatomic, weak) UIImageView *qyParm_rankImageView;
@property (nonatomic, weak) UILabel *qyParm_rankLabel;
@property (nonatomic, weak) UIImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@property (nonatomic, weak) UILabel *qyParm_leftTimeLabel;
@property (nonatomic, weak) UIImageView *qyParm_goldGuardImageView;
@property (nonatomic, weak) UIImageView *qyParm_silverGuardImageView;
@property (nonatomic, weak) UIImageView *qyParm_bronzeGuardImageView;
@property (nonatomic, strong) QYCLA_GuardRankLayout *layout;
@end

static NSString * const reuseId = @"QYCLA_GuardRankCell";
@implementation QYCLA_GuardRankCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_GuardRankCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_GuardRankCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.backgroundColor = kColor(0xffffff);
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
}


- (void)qyFunc_setUpCell {
 
    UIImageView *qyParm_rankImageView = [[UIImageView alloc] init];
    qyParm_rankImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:qyParm_rankImageView];
    self.qyParm_rankImageView = qyParm_rankImageView;
    
    UILabel *qyParm_rankLabel = [[UILabel alloc] init];
    qyParm_rankLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_rankLabel.font = kGlobelRegularFont(12);
    qyParm_rankLabel.textColor = kTitleColor222;
    [self.contentView addSubview:qyParm_rankLabel];
    self.qyParm_rankLabel = qyParm_rankLabel;
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_avatarImageView.userInteractionEnabled = YES;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)]] ;
    [self.contentView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
    qyParm_nicknameLabel.font = kGlobelRegularFont(14);
    qyParm_nicknameLabel.textColor = kTitleColor222;
    [self.contentView addSubview:qyParm_nicknameLabel];
    self.qyParm_nicknameLabel = qyParm_nicknameLabel;
    
    UILabel *qyParm_leftTimeLabel = [[UILabel alloc] init];
    qyParm_leftTimeLabel.font = kGlobelRegularFont(12);
    qyParm_leftTimeLabel.textColor = kTitleColor999;
    [self.contentView addSubview:qyParm_leftTimeLabel];
    self.qyParm_leftTimeLabel = qyParm_leftTimeLabel;
    
    
    UIImageView *qyParm_bronzeGuardImageView = [[UIImageView alloc] init];
    qyParm_bronzeGuardImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("medal_bronze")];

    qyParm_bronzeGuardImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:qyParm_bronzeGuardImageView];
    self.qyParm_bronzeGuardImageView = qyParm_bronzeGuardImageView;
    
    UIImageView *qyParm_silverGuardImageView = [[UIImageView alloc] init];
    qyParm_silverGuardImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("medal_silver")];

    qyParm_silverGuardImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:qyParm_silverGuardImageView];
    self.qyParm_silverGuardImageView = qyParm_silverGuardImageView;
    
    UIImageView *qyParm_goldGuardImageView = [[UIImageView alloc] init];
    qyParm_goldGuardImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("medal_gold")];

    qyParm_goldGuardImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.contentView addSubview:qyParm_goldGuardImageView];
    self.qyParm_goldGuardImageView = qyParm_goldGuardImageView;
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_GuardRankLayout *)layout indexPath:(nonnull NSIndexPath *)indexPath {
    self.layout = layout;
    
    QYCLA_GuardRankModel *model = layout.model;
    
    if (indexPath.row <= 2) {
        self.qyParm_rankImageView.hidden = NO;
        self.qyParm_rankLabel.hidden = YES;
        
        self.qyParm_rankImageView.image = [QYCLA_Image qyFunc_imageNamed:[NSString stringWithFormat:kHMD("guard_rank_top_%ld"), indexPath.row + 1]];

    } else {
        self.qyParm_rankImageView.hidden = YES;
        self.qyParm_rankLabel.hidden = NO;
        
        self.qyParm_rankLabel.text = [NSString stringWithFormat:kHMD("%ld"), indexPath.row + 1];


    }
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:model.user_avatar];
    
    self.qyParm_nicknameLabel.text = model.user_nickname;
    
    if ([model.bronze_flg isEqualToString:@"Y"]) {




        self.qyParm_leftTimeLabel.text = [NSString stringWithFormat:@"青铜守护剩余：%@", model.show_time];
        self.qyParm_bronzeGuardImageView.hidden = NO;
    } else {
        self.qyParm_bronzeGuardImageView.hidden = YES;
    }
    
    if ([model.silver_flg isEqualToString:@"Y"]) {




        self.qyParm_leftTimeLabel.text = [NSString stringWithFormat:@"白银守护剩余：%@", model.show_time];
        self.qyParm_silverGuardImageView.hidden = NO;
    } else {
        self.qyParm_silverGuardImageView.hidden = YES;
    }
    
    if ([model.gold_flg isEqualToString:@"Y"]) {




        self.qyParm_leftTimeLabel.text = [NSString stringWithFormat:@"黄金守护剩余：%@", model.show_time];
        self.qyParm_goldGuardImageView.hidden = NO;
    } else {
        self.qyParm_goldGuardImageView.hidden = YES;
    }
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
    
}




- (void)qyFunc_tapAvatar {
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:self.layout.model.user_id];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_rankLabel.frame = self.layout.qyParm_rankLabelLayout;
    self.qyParm_rankImageView.frame = self.layout.qyParm_rankImageLayout;
    self.qyParm_avatarImageView.frame = self.layout.qyParm_avatarLayout;
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_avatarImageView.height * 0.5];
    self.qyParm_nicknameLabel.frame = self.layout.qyParm_nicknameLayout;
    self.qyParm_leftTimeLabel.frame = self.layout.qyParm_leftTimeLayout;
    self.qyParm_goldGuardImageView.frame = self.layout.qyParm_goldGuardLayout;
    self.qyParm_silverGuardImageView.frame = self.layout.qyParm_silverGuardLayout;
    self.qyParm_bronzeGuardImageView.frame = self.layout.qyParm_bronzeGuardLayout;
    
}

@end
