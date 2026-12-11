//
//  QYCLA_GuardRankTableCell.m
//  QYPUCT
//
//  Created by mac on 2023/9/21.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_GuardRankTableCell.h"
#import "QYCLA_XZLevelLabelView.h"

@interface QYCLA_GuardRankTableCell()
@property (nonatomic, weak) UIButton *qyParm_rankButton;

@property (nonatomic, weak) UIImageView *qyParm_sendAvatarImageView;
@property (nonatomic, weak) UIImageView *qyParm_recieveAvatarImageView;

@property (nonatomic, weak) UILabel *qyParm_nickNameLabel;
//@property (nonatomic, weak) UIImageView *qyParm_titleOfNobilityImageView;
//@property (nonatomic, weak) UIImageView *qyParm_levelImageView;
@property (nonatomic, strong) QYCLA_XZLevelLabelView *qyParm_leveLabelView;

@property (nonatomic, weak) UILabel *qyParm_contentLabel;

@property (nonatomic, weak) UILabel *qyParm_numLabel;

@end

static NSString * const reuseId = @"QYCLA_GuardRankTableCell";

@implementation QYCLA_GuardRankTableCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_GuardRankTableCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_GuardRankTableCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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

- (void)qyFunc_tapRecieveAvatar{
    if ([self.dataModel.get_user.user_rank_show_flg isEqualToString:@"N"]) {
        return;
    }
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:self.dataModel.get_user.user_id];
}

- (void)qyFunc_tapSendAvatar{
    if ([self.dataModel.user.user_rank_show_flg isEqualToString:@"N"]) {
        return;
    }
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:self.dataModel.user.user_id];
}

- (void)setDataModel:(QYCLA_VoiceRoomGuardRankModel *)dataModel{
    _dataModel = dataModel;
    
    [self.qyParm_rankButton setTitle:@"" forState:UIControlStateNormal];
    [self.qyParm_rankButton setImage:[UIImage imageNamed:@""] forState:UIControlStateNormal];
  
    
    if(dataModel.rankIndex == 1){
        [self.qyParm_rankButton setImage:[UIImage imageNamed:@"voiceRoom_guard_rank_first"] forState:UIControlStateNormal];
        self.qyParm_numLabel.textColor = kColor(0xFAFF6E);
        self.qyParm_numLabel.font = kGlobelSemiboldFont(14);
    }else if (dataModel.rankIndex == 2){
        [self.qyParm_rankButton setImage:[UIImage imageNamed:@"voiceRoom_guard_rank_second"] forState:UIControlStateNormal];
        self.qyParm_numLabel.textColor = kColor(0x5B56FF);
        self.qyParm_numLabel.font = kGlobelSemiboldFont(14);
    }else if (dataModel.rankIndex == 3){
        [self.qyParm_rankButton setImage:[UIImage imageNamed:@"voiceRoom_guard_rank_third"] forState:UIControlStateNormal];
        self.qyParm_numLabel.textColor = kColor(0xD1701F);
        self.qyParm_numLabel.font = kGlobelSemiboldFont(14);
    }else {
        [self.qyParm_rankButton setTitle:[NSString stringWithFormat:@"%ld",dataModel.rankIndex] forState:UIControlStateNormal];
        self.qyParm_numLabel.textColor = kColor(0x333333);
        self.qyParm_numLabel.font = kGlobelRegularFont(14);
    }
    
    [self.qyParm_sendAvatarImageView qyFunc_setImageUserWithUrl:dataModel.user.user_avatar];
    [self.qyParm_recieveAvatarImageView qyFunc_setImageUserWithUrl:dataModel.get_user.user_avatar];
    
    self.qyParm_nickNameLabel.text = dataModel.user.user_nickname;
    self.qyParm_contentLabel.text = dataModel.get_user.user_nickname;
    
    self.qyParm_numLabel.text = [NSString stringWithFormat:@"%.1f",[dataModel.rank_score floatValue]];
    
    
    [self.qyParm_leveLabelView setLevle:dataModel.user.user_rich_level KnighthoodUrl:dataModel.user.user_nobility_source];

    [self.qyParm_leveLabelView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(self.qyParm_leveLabelView.size.height);
        make.width.mas_equalTo(self.qyParm_leveLabelView.size.width);
    }];
}

- (void)qyFunc_setUpCell {
    self.backgroundColor = UIColor.clearColor;
    self.contentView.backgroundColor = UIColor.clearColor;
    

    
    UIButton *qyParm_rankButton = [UIButton buttonWithType:UIButtonTypeCustom];
    [qyParm_rankButton setTitleColor:kColor(0x2B273A) forState:UIControlStateNormal];
    qyParm_rankButton.titleLabel.font = kGlobelSemiboldFont(15);
    [self.contentView addSubview:qyParm_rankButton];
    self.qyParm_rankButton = qyParm_rankButton;
    
    UIImageView *qyParm_recieveAvatarImageView = [[UIImageView alloc] init];
    qyParm_recieveAvatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_recieveAvatarImageView.userInteractionEnabled = YES;
    [qyParm_recieveAvatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapRecieveAvatar)]];
    
    qyParm_recieveAvatarImageView.layer.masksToBounds = YES;
    qyParm_recieveAvatarImageView.layer.cornerRadius = kScaleWidth(20);
    qyParm_recieveAvatarImageView.layer.borderColor = kColor(0xffffff).CGColor;
    qyParm_recieveAvatarImageView.layer.borderWidth = 1;
    
    [self.contentView addSubview:qyParm_recieveAvatarImageView];
    self.qyParm_recieveAvatarImageView = qyParm_recieveAvatarImageView;
    
    
    UIImageView *qyParm_sendAvatarImageView = [[UIImageView alloc] init];
    qyParm_sendAvatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_sendAvatarImageView.userInteractionEnabled = YES;
    [qyParm_sendAvatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapSendAvatar)]];
    qyParm_sendAvatarImageView.layer.masksToBounds = YES;
    qyParm_sendAvatarImageView.layer.cornerRadius = kScaleWidth(20);
    qyParm_sendAvatarImageView.layer.borderColor = kColor(0xffffff).CGColor;
    qyParm_sendAvatarImageView.layer.borderWidth = 1;
    
    [self.contentView insertSubview:qyParm_sendAvatarImageView belowSubview:qyParm_recieveAvatarImageView];
    self.qyParm_sendAvatarImageView = qyParm_sendAvatarImageView;
    
    
    UILabel *qyParm_nickNameLabel = [[UILabel alloc] init];
    qyParm_nickNameLabel.font = kGlobelMediumFont(14);
    qyParm_nickNameLabel.textColor = kColor(0x181818);
    [self.contentView addSubview:qyParm_nickNameLabel];
    self.qyParm_nickNameLabel = qyParm_nickNameLabel;
    
    
    self.qyParm_leveLabelView = [[QYCLA_XZLevelLabelView alloc] init];
    [self.contentView addSubview:self.qyParm_leveLabelView];
    
    
  

    UILabel *qyParm_contentLabel = [[UILabel alloc] init];
    qyParm_contentLabel.font = kGlobelMediumFont(14);
    qyParm_contentLabel.textColor = kColor(0x181818);
    [self.contentView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
    
    UILabel *qyParm_numLabel = [[UILabel alloc] init];
    qyParm_numLabel.font = kGlobelRegularFont(12);
    qyParm_numLabel.textColor = kColor(0x2B273A);
    [self.contentView addSubview:qyParm_numLabel];
    self.qyParm_numLabel = qyParm_numLabel;
    
    
    
    [qyParm_rankButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.centerY.equalTo(self.contentView);
        make.width.height.offset(kScaleWidth(30));
    }];
    
    [qyParm_sendAvatarImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_rankButton.mas_right).offset(kScaleWidth(24));
        make.centerY.equalTo(self.contentView);
        make.width.height.offset(kScaleWidth(40));
    }];
    
    [qyParm_recieveAvatarImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_rankButton.mas_right).offset(kScaleWidth(48));
        make.centerY.equalTo(self.contentView);
        make.width.height.offset(kScaleWidth(40));
    }];
    
    
    [qyParm_nickNameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_recieveAvatarImageView.mas_right).offset(kScaleWidth(10));
        make.top.equalTo(self.qyParm_recieveAvatarImageView);
        make.height.mas_equalTo(kScaleWidth(21));
        make.width.mas_lessThanOrEqualTo(kScaleWidth(100));
    }];

    
    [self.qyParm_leveLabelView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_nickNameLabel.mas_right).offset(kScaleWidth(5));
        make.centerY.equalTo(self.qyParm_nickNameLabel);
        make.height.mas_equalTo(kScaleWidth(17));
        make.width.mas_equalTo(kScaleWidth(45));
    }];
    

    
    [qyParm_contentLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_recieveAvatarImageView.mas_right).offset(kScaleWidth(10));
        make.top.equalTo(self.qyParm_nickNameLabel.mas_bottom).offset(kScaleWidth(3));
        make.height.mas_equalTo(kScaleWidth(21));
        make.width.mas_lessThanOrEqualTo(kScaleWidth(100));
    }];
    
   

    
    [qyParm_numLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(16));
        make.centerY.equalTo(self.contentView);
        make.height.mas_equalTo(kScaleWidth(20));
    }];
}

@end
