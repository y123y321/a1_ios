
#import "QYCLA_SonRankCell.h"

@interface QYCLA_SonRankCell ()
@property (nonatomic, strong) QYCLA_SonRankModel *qyParm_rankModel;
@property (nonatomic, strong) UIView *containerView;
@property (nonatomic, weak) UILabel *qyParm_differenceLabel;
@end

static NSString * const reuseId = @"QYCLA_SonRankCell";
@implementation QYCLA_SonRankCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_SonRankCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_SonRankCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];
    }
    return self;
}



- (void)qyFunc_setUpCell {
    self.backgroundColor = UIColor.clearColor;
    self.contentView.backgroundColor = UIColor.clearColor;
    
    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = UIColor.clearColor;
    self.containerView = containerView;
    [self.contentView addSubview:self.containerView];
    
    
    UIImageView *qyParm_bgImageView = [[UIImageView alloc] init];
    qyParm_bgImageView.contentMode = UIViewContentModeScaleToFill;
    [self.containerView addSubview:qyParm_bgImageView];
    self.qyParm_bgImageView = qyParm_bgImageView;
    [qyParm_bgImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(containerView);
    }];
    
    

    UILabel *qyParm_indexLabel = [[UILabel alloc] init];
    qyParm_indexLabel.textColor = kColor(0x181818);
    qyParm_indexLabel.font = kGlobelMediumFont(16);
    qyParm_indexLabel.textAlignment = NSTextAlignmentCenter;
    [self.containerView addSubview:qyParm_indexLabel];
    self.qyParm_indexLabel = qyParm_indexLabel;
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_avatarImageView.userInteractionEnabled = YES;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)]];
    [self.containerView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    
    UILabel *qyParm_nickNameLabel = [[UILabel alloc] init];
    qyParm_nickNameLabel.font = kGlobelRegularFont(14);
    qyParm_nickNameLabel.textColor = kColor(0x181818);
    [self.containerView addSubview:qyParm_nickNameLabel];
    self.qyParm_nickNameLabel = qyParm_nickNameLabel;
    
    UIImageView *qyParm_typeImageView = [[UIImageView alloc] init];
    [self.containerView addSubview:qyParm_typeImageView];
    self.qyParm_typeImageView = qyParm_typeImageView;
    
    [self.qyParm_typeImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_nickNameLabel);
        make.bottom.equalTo(self.qyParm_avatarImageView);
        make.width.height.offset(kScaleWidth(12));
    }];
    
    UILabel *qyParm_rankLabel = [[UILabel alloc] init];
    qyParm_rankLabel.textColor = [UIColor ls_colorWithHexString:@"#181818"];
    qyParm_rankLabel.font = kGlobelRegularFont(13);
    [self.containerView addSubview:qyParm_rankLabel];
    self.qyParm_rankLabel = qyParm_rankLabel;
    [qyParm_rankLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_typeImageView.mas_right).offset(kScaleWidth(4));
        make.centerY.equalTo(qyParm_typeImageView);
    }];
    
    
    UILabel *qyParm_differenceLabel = [[UILabel alloc] init];
    qyParm_differenceLabel.textAlignment = NSTextAlignmentRight;
    qyParm_differenceLabel.text = @"距前1名";
    qyParm_differenceLabel.textColor = [UIColor ls_colorWithHexString:@"#181818"];;
    qyParm_differenceLabel.font = kGlobelRegularFont(13);
    [self.containerView addSubview:qyParm_differenceLabel];
    self.qyParm_differenceLabel = qyParm_differenceLabel;
    
   
    self.qyParm_leveLabelView = [[QYCLA_XZLevelLabelView alloc] init];
    [self.containerView addSubview:self.qyParm_leveLabelView];
    [self.qyParm_leveLabelView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_nickNameLabel);
        make.bottom.equalTo(self.qyParm_avatarImageView);
        make.height.mas_equalTo(kScaleWidth(17));
        make.width.mas_equalTo(kScaleWidth(45));
    }];
    
    [self.qyParm_differenceLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(15));
        make.centerY.equalTo(self.qyParm_avatarImageView);
    }];
}


- (void)qyFunc_setCellDataWithModel:(QYCLA_SonRankModel *)qyParm_rankModel {
    self.qyParm_rankModel = qyParm_rankModel;
    self.qyParm_indexLabel.text = [NSString stringWithFormat:kHMD("%ld"), qyParm_rankModel.rankIndex];
    
    [self.qyParm_avatarImageView qyFunc_setImageUserWithUrl:qyParm_rankModel.user_avatar];
    
    self.qyParm_nickNameLabel.text = qyParm_rankModel.user_nickname;
    
    if (qyParm_rankModel.room_id.isNotBlank) {
        self.qyParm_rankLabel.text = qyParm_rankModel.rank_score;
        self.qyParm_typeImageView.hidden = false;
        self.qyParm_leveLabelView.hidden = true;
    }else{
        self.qyParm_rankLabel.text = @"";
        self.qyParm_typeImageView.hidden = true;
        self.qyParm_leveLabelView.hidden = false;
    }
    
    self.qyParm_differenceLabel.text = [NSString stringWithFormat:@"距前1名%ld", qyParm_rankModel.last_rank_score - [qyParm_rankModel.rank_score integerValue]];

    [self.qyParm_leveLabelView setLevle:qyParm_rankModel.user_rich_level qyParm_user_charm_level:qyParm_rankModel.user_charm_level];

    [self.qyParm_leveLabelView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(self.qyParm_leveLabelView.size.height);
        make.width.mas_equalTo(self.qyParm_leveLabelView.size.width);
    }];
    
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)qyFunc_tapAvatar {
    if ([self.qyParm_rankModel.user_rank_show_flg isEqualToString:@"N"]) {
        return;
    }
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:self.qyParm_rankModel.user_id];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGRect contentRect = self.contentView.bounds;
    contentRect.size.height -= kScaleWidth(5);
    self.containerView.frame = contentRect;
    
    CGFloat containerViewH = CGRectGetHeight(self.containerView.bounds);

    CGFloat indexLabelX = 0;
    CGFloat indexLabelY = 0;
    CGFloat indexLabelW = kScaleWidth(23)+kMargin16;
    CGFloat indexLabelH = containerViewH;
    self.qyParm_indexLabel.frame = CGRectMake(indexLabelX, indexLabelY, indexLabelW, indexLabelH);
    
    
    CGFloat avatarImageViewW = kScaleWidth(40);
    CGFloat avatarImageViewH = kScaleWidth(40);
    CGFloat avatarImageViewX = self.qyParm_indexLabel.right;
    CGFloat avatarImageViewY = (containerViewH - avatarImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    
    CGFloat nickNameLabelX = self.qyParm_avatarImageView.right + kScaleWidth(13);
    CGFloat nickNameLabelY =  avatarImageViewY;
    CGFloat nickNameLabelW = kScaleWidth(150);
    CGFloat nickNameLabelH = kScaleWidth(20);
    self.qyParm_nickNameLabel.frame = CGRectMake(nickNameLabelX, nickNameLabelY, nickNameLabelW, nickNameLabelH);
    
  

    
}


@end
