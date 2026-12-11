//
//  QYCLA_LoveRankTableCell.m
//  QYPUCT
//
//  Created by mac on 2023/9/21.
//  Copyright © 2023 xuegao. All rights reserved.
//

#import "QYCLA_LoveRankTableCell.h"
#import "QYCLA_XZLevelLabelView.h"

@interface QYCLA_LoveRankTableCell()

@property (nonatomic, weak) UIImageView *bgImgView;

@property (nonatomic, weak) UIImageView *qyParm_sendAvatarImageView;
@property (nonatomic, weak) UIImageView *qyParm_sendGender;

@property (nonatomic, weak) UIImageView *qyParm_recieveAvatarImageView;
@property (nonatomic, weak) UIImageView *qyParm_recieveGender;


@property (nonatomic, weak) UIImageView *imageNice;
@property (nonatomic, weak) UILabel *qyParm_nickNameLabel;

//@property (nonatomic, strong) QYCLA_XZLevelLabelView *qyParm_leveLabelView;




@property (nonatomic, weak) UILabel *qyParm_contentLabel;

@property (nonatomic, weak) UIImageView *qyParm_GiftImageView;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;

@end

static NSString * const reuseId = @"QYCLA_loveRankCell";

@implementation QYCLA_LoveRankTableCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_LoveRankTableCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_LoveRankTableCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    return cell;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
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

- (void)setDataModel:(QYCLA_VoiceRoomLoveRankModel *)dataModel{
    _dataModel = dataModel;
    
    [self.qyParm_sendAvatarImageView qyFunc_setImageUserWithUrl:dataModel.user.user_avatar];
    [self.qyParm_recieveAvatarImageView qyFunc_setImageUserWithUrl:dataModel.get_user.user_avatar];
    
    self.qyParm_sendGender.image = [UIImage imageNamed:[dataModel.user.user_gender qyFunc_returnSexImageNamedWithUserGender]];
    self.qyParm_recieveGender.image = [UIImage imageNamed:[dataModel.get_user.user_gender qyFunc_returnSexImageNamedWithUserGender]];

    [self.qyParm_GiftImageView qyFunc_setImageWithUrl:dataModel.gift_log_gift_logo];
    
    self.qyParm_nickNameLabel.text = dataModel.user.user_nickname;
    
    NSString *content = [NSString stringWithFormat:@"赠送 %@",dataModel.get_user.user_nickname];
    NSMutableAttributedString *att = [[NSMutableAttributedString alloc] initWithString:content];
    [att addAttribute:NSForegroundColorAttributeName value:kColor(0xEE3A9E) range:NSMakeRange(0, 3)];
    [att addAttribute:NSForegroundColorAttributeName value:kColor(0x181818) range:NSMakeRange(3, dataModel.get_user.user_nickname.length)];
    self.qyParm_contentLabel.attributedText = att;
    
    self.qyParm_timeLabel.text = [dataModel.gift_log_create_time qyFunc_returnDynamicDateFromTimeStamp];
    
//    [self.qyParm_leveLabelView setLevle:dataModel.user.user_rich_level qyParm_user_charm_level:@"" KnighthoodUrl:dataModel.user.user_nobility_source titleUrl:@""];
//    [self.qyParm_leveLabelView setLevle:dataModel.user.user_rich_level KnighthoodUrl:dataModel.user.user_nobility_source];

//    [self.qyParm_leveLabelView mas_updateConstraints:^(MASConstraintMaker *make) {
//        make.height.mas_equalTo(self.qyParm_leveLabelView.size.height);
//        make.width.mas_equalTo(self.qyParm_leveLabelView.size.width);
//    }];
}

- (void)qyFunc_setUpCell {
    self.backgroundColor = UIColor.clearColor;
    self.contentView.backgroundColor = UIColor.clearColor;
    
    UIImageView *bgImgView = [[UIImageView alloc] init];
    bgImgView.userInteractionEnabled = true;
    bgImgView.backgroundColor = kColor(0xFFF5F7);
    [self.contentView addSubview:bgImgView];
    self.bgImgView = bgImgView;
    kCornerViewBorderRadius(bgImgView, kScaleWidth(12), kScaleWidth(1), kColor(0xFFD9D9));
    
    
    UIImageView *imageNice = [[UIImageView alloc] init];
    imageNice.image = [UIImage imageNamed:@"love_nandi_bg"]; // 设置图片拉伸方式
    [bgImgView addSubview:imageNice];
    self.imageNice = imageNice;
    
    UIImageView *qyParm_sendAvatarImageView = [[UIImageView alloc] init];
    qyParm_sendAvatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_sendAvatarImageView.userInteractionEnabled = YES;
    [qyParm_sendAvatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapSendAvatar)]];
    [bgImgView addSubview:qyParm_sendAvatarImageView];
    self.qyParm_sendAvatarImageView = qyParm_sendAvatarImageView;
    kCornerViewBorderRadius(qyParm_sendAvatarImageView, kScaleWidth(26), 0, UIColor.clearColor);
    
    
    UIImageView *qyParm_recieveAvatarImageView = [[UIImageView alloc] init];
    qyParm_recieveAvatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_recieveAvatarImageView.userInteractionEnabled = YES;
    [qyParm_recieveAvatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapRecieveAvatar)]];
    [bgImgView addSubview:qyParm_recieveAvatarImageView];
    self.qyParm_recieveAvatarImageView = qyParm_recieveAvatarImageView;
    kCornerViewBorderRadius(qyParm_recieveAvatarImageView, kScaleWidth(26), 0, UIColor.clearColor);

    
    QYCLA_GradientView * giftViewBg = [[QYCLA_GradientView alloc] init];
    giftViewBg.qyParm_gradientType =YZEGradientTypeTopToBottom;
    giftViewBg.qyParm_gradientColorArrays = @[kColor(0xB75151),kColor(0x7A0000)];
    [bgImgView addSubview:giftViewBg];
    kCornerViewBorderRadius(giftViewBg, kScaleWidth(12), 0, UIColor.clearColor);
    
    UILabel *qyParm_nickNameLabel = [[UILabel alloc] init];
    qyParm_nickNameLabel.font = kGlobelRegularFont(14);
    qyParm_nickNameLabel.textColor = kColor(0x181818);
    [bgImgView addSubview:qyParm_nickNameLabel];
    self.qyParm_nickNameLabel = qyParm_nickNameLabel;
    
//    self.qyParm_leveLabelView = [[QYCLA_XZLevelLabelView alloc] init];
//    [bgImgView addSubview:self.qyParm_leveLabelView];
    
  
    UILabel *qyParm_contentLabel = [[UILabel alloc] init];
    qyParm_contentLabel.font = kGlobelRegularFont(14);
    qyParm_contentLabel.textColor = kColor(0x181818);
    [bgImgView addSubview:qyParm_contentLabel];
    self.qyParm_contentLabel = qyParm_contentLabel;
    
    UIImageView *qyParm_sendGender = [[UIImageView alloc] init];
    qyParm_sendGender.contentMode = UIViewContentModeScaleAspectFill;
    [bgImgView addSubview:qyParm_sendGender];
    self.qyParm_sendGender = qyParm_sendGender;
    
    UIImageView *qyParm_recieveGender = [[UIImageView alloc] init];
    qyParm_recieveGender.contentMode = UIViewContentModeScaleAspectFill;
    [bgImgView addSubview:qyParm_recieveGender];
    self.qyParm_recieveGender = qyParm_recieveGender;
    
    
    
    UIImageView *qyParm_GiftImageView = [[UIImageView alloc] init];
    qyParm_GiftImageView.contentMode = UIViewContentModeScaleAspectFill;
    [bgImgView addSubview:qyParm_GiftImageView];
    self.qyParm_GiftImageView = qyParm_GiftImageView;
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.font = kGlobelRegularFont(13);
    qyParm_timeLabel.textColor = kColor(0xA37DF5);
    [bgImgView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    [bgImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.right.offset(-kScaleWidth(16));
        make.top.offset(kScaleWidth(5));
        make.bottom.offset(-kScaleWidth(5));
    }];
    
   
    
    [qyParm_sendAvatarImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.top.offset(kScaleWidth(16));
        make.width.height.mas_equalTo(kScaleWidth(52));
    }];
    
    [qyParm_recieveAvatarImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(16));
        make.top.offset(kScaleWidth(16));
        make.width.height.mas_equalTo(kScaleWidth(52));
    }];
    
    [imageNice mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(44));
        make.right.offset(-kScaleWidth(44));
        make.centerY.equalTo(qyParm_sendAvatarImageView);
        make.height.offset(kScaleWidth(40));
    }];
    
    [giftViewBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(imageNice);
        make.width.height.offset(kScaleWidth(52));
    }];
    
    [qyParm_GiftImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(giftViewBg);
        make.height.width.offset(kScaleWidth(42));
    }];
    
    [qyParm_nickNameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_sendAvatarImageView);
        make.top.equalTo(qyParm_sendAvatarImageView.mas_bottom).offset(kScaleWidth(14));
        make.height.offset(kScaleWidth(21));
        make.width.mas_lessThanOrEqualTo(kScaleWidth(74));
    }];
    [qyParm_sendGender mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(14));
        make.left.equalTo(qyParm_nickNameLabel.mas_right).offset(kScaleWidth(3));
        make.centerY.equalTo(qyParm_nickNameLabel);
    }];
    
  
//    [self.qyParm_leveLabelView mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.equalTo(qyParm_nickNameLabel.mas_right).offset(kScaleWidth(2));
//        make.centerY.equalTo(qyParm_nickNameLabel);
//        make.height.offset(kScaleWidth(17));
//        make.width.offset(kScaleWidth(45));
//    }];
    
    [qyParm_contentLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(qyParm_sendGender.mas_right).offset(kScaleWidth(2));
        make.centerY.equalTo(qyParm_nickNameLabel);
        make.height.offset(kScaleWidth(21));
        make.width.mas_lessThanOrEqualTo(kScaleWidth(100));
    }];

    [qyParm_recieveGender mas_makeConstraints:^(MASConstraintMaker *make) {
        make.width.height.offset(kScaleWidth(14));
        make.left.equalTo(qyParm_contentLabel.mas_right).offset(kScaleWidth(3));
        make.centerY.equalTo(qyParm_contentLabel);
    }];
    
    [qyParm_timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(qyParm_recieveAvatarImageView);
        make.centerY.equalTo(qyParm_nickNameLabel);
        make.height.offset(kScaleWidth(14));
    }];
}

@end
