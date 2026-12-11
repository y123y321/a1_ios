
#import "QYCLA_LiveRoomGiftCell.h"
#import "QYCLA_VoiceRoomGiftModel.h"
#import "WHC_AutoLayout.h"
@interface QYCLA_LiveRoomGiftCell ()
@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *qyParm_nameLabel;
@property (nonatomic, weak) UILabel *qyParm_timeLabel;
@property (nonatomic, weak) UILabel *detailLabel;
@property (nonatomic, weak) UILabel *qyParm_countLabel;
@property (nonatomic, weak) UILabel *qyParm_dotLabel;

@property (nonatomic, weak) UIView *qyParm_bgContenView;
@end

@implementation QYCLA_LiveRoomGiftCell

static NSString *const reuseId = @"QYCLA_LiveRoomGiftCell";
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_LiveRoomGiftCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_LiveRoomGiftCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    self.contentView.backgroundColor = [UIColor clearColor];
    self.backgroundColor = [UIColor clearColor];
    
    UIView *qyParm_contenView = [[UIView alloc] init];
    qyParm_contenView.backgroundColor = [UIColor whiteColor];
    [self.contentView addSubview:qyParm_contenView];
    self.qyParm_bgContenView = qyParm_contenView;
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    iconImageView.contentMode = UIViewContentModeScaleAspectFit;
    [qyParm_contenView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    
    UILabel *qyParm_nameLabel = [[UILabel alloc] init];
    qyParm_nameLabel.font = kGlobelRegularFont(14);
    qyParm_nameLabel.textColor = kTitleColor222;
    [qyParm_contenView addSubview:qyParm_nameLabel];
    self.qyParm_nameLabel = qyParm_nameLabel;
    
    UILabel *detailLabel = [[UILabel alloc] init];
    detailLabel.font = kGlobelRegularFont(12);
    detailLabel.textColor = kTitleColor666;
    [qyParm_contenView addSubview:detailLabel];
    self.detailLabel = detailLabel;
    
    UILabel *qyParm_countLabel = [[UILabel alloc] init];
    qyParm_countLabel.font = kGlobelRegularFont(14);
    qyParm_countLabel.textColor = kThemeColor;
    qyParm_countLabel.textAlignment = NSTextAlignmentRight;
    [qyParm_contenView addSubview:qyParm_countLabel];
    self.qyParm_countLabel = qyParm_countLabel;
    
    UILabel *qyParm_timeLabel = [[UILabel alloc] init];
    qyParm_timeLabel.textAlignment = NSTextAlignmentRight;
    qyParm_timeLabel.font = kGlobelRegularFont(12);
    qyParm_timeLabel.textColor = kTitleColor666;
    [qyParm_contenView addSubview:qyParm_timeLabel];
    self.qyParm_timeLabel = qyParm_timeLabel;
    
    CGFloat iconImageViewH = kScaleWidth(36);

    [self.qyParm_bgContenView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.offset(kMargin16);
        make.right.offset(-kMargin16);
        make.bottom.equalTo(self.contentView);
    }];
    [self.iconImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(iconImageViewH, iconImageViewH));
        make.centerY.equalTo(self.qyParm_bgContenView);
        make.left.offset(kScaleWidth(12));
    }];
    

    [self.detailLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_nameLabel);
        make.top.equalTo(self.qyParm_nameLabel.mas_bottom).offset(kScaleWidth(6));
    }];
    
    UIImageView *qyParm_leftImgView = [[UIImageView alloc] initWithImage:[QYCLA_Image qyFunc_imageNamed:kHMD("coin_icon")]];


    [qyParm_contenView addSubview:qyParm_leftImgView];
    
    qyParm_leftImgView.whc_RightSpace(kScaleWidth(12)).whc_CenterYToView(0, self.qyParm_countLabel).whc_Size(15, 15);
    self.qyParm_countLabel.whc_RightSpaceToView(5, qyParm_leftImgView).whc_CenterYToView(0, self.qyParm_nameLabel).whc_WidthAuto().whc_PriorityHigh();

    self.qyParm_nameLabel.whc_TopSpaceEqualView(self.iconImageView).whc_LeftSpaceToView(kScaleWidth(8), self.iconImageView).whc_RightSpaceToView(kScaleWidth(20), self.qyParm_countLabel);
    
    [self.qyParm_timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.detailLabel);
        make.right.equalTo(qyParm_leftImgView);
    }];
    
     
     UILabel *qyParm_dotLab = [[UILabel alloc] init];
    qyParm_dotLab.font = kGlobelRegularFont(14);
    qyParm_dotLab.textColor = kThemeColor;
    qyParm_dotLab.textAlignment = NSTextAlignmentRight;
     [qyParm_contenView addSubview:qyParm_dotLab];
     self.qyParm_dotLabel = qyParm_dotLab;

    self.qyParm_dotLabel.whc_CenterYToView(0, self.detailLabel).whc_LeftSpaceToView(10, self.detailLabel);

}

- (void)qyFunc_setCellDataWithModel:(QYCLA_VoiceRoomGiftModel *)model {
    
    [self.iconImageView qyFunc_setImageWithUrl:model.gift_logo];
    
    
    NSString *send_user_nickname = model.send_user_nickname;
    self.qyParm_nameLabel.text = [NSString stringWithFormat:@"%@ 送出",send_user_nickname];

    self.detailLabel.text = [NSString stringWithFormat:@"%@ x%@", model.gift_name,model.gift_number];
    
    self.qyParm_countLabel.text = model.gift_total_dot;
    self.qyParm_dotLabel.text = kstrForMat(model.gift_total_coin, kCoinName) ;

    self.qyParm_timeLabel.text = [model.create_time qyFunc_returnChatDateFromTimeStamp];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
     [self.qyParm_bgContenView qyFunc_cornerAllCornersWithCornerRadius:10];

    
}


@end
