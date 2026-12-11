
#import "QYCLA_XZHeatDefaultCell.h"
#import "QYCLA_HeatRankModel.h"
#import "QYCLA_SPButton.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_XZHeatDefaultCell ()

@property (strong, nonatomic) UIImageView *qyParm_avtarView;

@property (strong, nonatomic) UIImageView *qyParm_seletedImgView;

@property (strong, nonatomic) UILabel *qyParm_nameLabel;
@property (strong, nonatomic) UILabel *qyParm_numlabel;
@property (strong, nonatomic) UILabel *qyParm_moenyLabel;


@property (strong, nonatomic) QYCLA_SPButton *qyParm_rihtLabel;

@end

@implementation QYCLA_XZHeatDefaultCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.qyParm_seletedImgView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_hour_bg")]];

    self.qyParm_seletedImgView.hidden = true;
    [self.contentView addSubview:self.qyParm_seletedImgView];
    
    self.qyParm_avtarView = [[UIImageView alloc] init];
    [self.contentView addSubview:self.qyParm_avtarView];
    
    
    
    self.qyParm_nameLabel = [[UILabel alloc] init];
    self.qyParm_nameLabel.textColor = [UIColor blackColor];
    self.qyParm_nameLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:self.qyParm_nameLabel];
    
    self.qyParm_numlabel = [[UILabel alloc] init];
    self.qyParm_numlabel.textColor = [UIColor whiteColor];
    self.qyParm_numlabel.font = kGlobelMediumFont(16);
    [self.contentView addSubview:self.qyParm_numlabel];
    
    
    self.qyParm_moenyLabel = [[UILabel alloc] init];
    self.qyParm_moenyLabel.textColor = kTitleColor666;
    self.qyParm_moenyLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:self.qyParm_moenyLabel];
    
    self.qyParm_rihtLabel = [[QYCLA_SPButton alloc] init];
    self.qyParm_rihtLabel.titleLabel.font = kGlobelRegularFont(10);
    [self.qyParm_rihtLabel setTitle:@"较上1小时 " forState:(UIControlStateNormal)];
    
    [self.contentView addSubview:self.qyParm_rihtLabel];
    
    CGFloat margin = kScaleWidth(12);
    CGFloat margin2 = kScaleWidth(15);
    CGFloat avtarH = kScaleWidth(44);
    [self.qyParm_numlabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.left.offset(17);
    }];
    
    [self.qyParm_avtarView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(avtarH + 10, avtarH + 10));
        make.centerY.equalTo(self.contentView);
        make.left.equalTo(self.qyParm_numlabel.mas_right).offset(margin2);
    }];
    [self.qyParm_avtarView qyFunc_cornerAllCornersWithCornerRadius:3];
    
    [self.qyParm_nameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_avtarView).multipliedBy(0.75);
        make.width.equalTo(self.contentView).multipliedBy(0.4);
        make.left.equalTo(self.qyParm_avtarView.mas_right).offset(margin);
    }];
    
    UIImageView *img = [UIImageView qyFunc_markImageByName:kHMD("hotrank_people")];

    [self.contentView addSubview:img];
    self.qyParm_moenyLabel.whc_TopSpaceToView(6, self.qyParm_nameLabel).whc_LeftSpaceToView(1, img);;
    img.tag = 9999;
    img.whc_CenterYToView(0, self.qyParm_moenyLabel).whc_LeftSpaceEqualView(self.qyParm_nameLabel).whc_Size(13, 13);
    
    [self.qyParm_rihtLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.right.offset(-20);
    }];
    
    [self.qyParm_seletedImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.offset(kScaleWidth(8));
        make.right.bottom.offset(-kScaleWidth(8));
    }];
}


- (void)setModel:(id)model {
    _model = model;
    XZHeatRoomInfo *qyParm_rankModel = model;
    self.qyParm_numlabel.text = @(_index).stringValue;
    [self.qyParm_avtarView qyFunc_setImageWithUrl:self.isLive?qyParm_rankModel.room_user_avatar:qyParm_rankModel.room_cover];
    self.qyParm_nameLabel.text = self.isLive?qyParm_rankModel.room_user_nickname:qyParm_rankModel.room_name;

    
    NSString *string = self.isLive?qyParm_rankModel.room_hot_value: qyParm_rankModel.room_hot_rank_total_value;
    if (string.intValue > 10000) {
        float qyParm_num = (float)string.floatValue/10000;
        string = [NSString stringWithFormat:@"%.2f万",qyParm_num];
    }
    self.qyParm_moenyLabel.text = [NSString stringWithFormat:@" %@   当前热度: %@",qyParm_rankModel.room_online_count,string];
    
    self.qyParm_rihtLabel.hidden = false;
    [self.qyParm_rihtLabel setImagePosition:(SPButtonImagePositionRight)];
    [self.qyParm_rihtLabel setImage:[UIImage imageNamed:qyParm_rankModel.imgName] forState:(UIControlStateNormal)];
    [self.qyParm_rihtLabel setTitleColor:qyParm_rankModel.textColor forState:(UIControlStateNormal)];
    [self.qyParm_rihtLabel setTitle:@"较上1小时" forState:(UIControlStateNormal)];
    
    if ([self.roomId isEqualToString:qyParm_rankModel.room_id]) {
        self.qyParm_seletedImgView.hidden = false;
        self.qyParm_numlabel.textColor = [UIColor whiteColor];
        qyParm_rankModel.isSelfRoom  = true;
    } else {
        self.qyParm_seletedImgView.hidden = true;
        self.qyParm_numlabel.textColor = [UIColor blackColor];
        qyParm_rankModel.isSelfRoom  = false;
    }
    
    [self.qyParm_rihtLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.right.offset(-20);
    }];
}

- (void)setQyParm_hourModel:(id)qyParm_hourModel {
    _qyParm_hourModel = qyParm_hourModel;
    [self.contentView viewWithTag:9999].whc_Width(0);
    XZHeatRoomInfo *qyParm_rankModel = qyParm_hourModel;
    self.qyParm_numlabel.text = @(_index).stringValue;
    [self.qyParm_avtarView qyFunc_setImageWithUrl:self.isLive?qyParm_rankModel.room_user_avatar:qyParm_rankModel.room_cover];
    self.qyParm_nameLabel.text = self.isLive?qyParm_rankModel.room_user_nickname:qyParm_rankModel.room_name;
    
    
    NSString *string = self.isLive?qyParm_rankModel.room_hot_value: qyParm_rankModel.room_hot_rank_total_value;
    if (string.intValue > 10000) {
        float qyParm_num = (float)string.floatValue/10000;
        string = [NSString stringWithFormat:@"%.2f万",qyParm_num];
    }
    
    self.qyParm_moenyLabel.text = [NSString stringWithFormat:@"热度: %@",string];
    [self.qyParm_rihtLabel setTitle:[NSString stringWithFormat:@"榜首  %@",qyParm_rankModel.user_nickname.isNotBlank ? [qyParm_rankModel.user_nickname qyFunc_returnMaxLengthStr:6]:@"--"] forState:(UIControlStateNormal)];
    [self.qyParm_rihtLabel setTitleColor:kTitleColor666 forState:(UIControlStateNormal)];
    [self.qyParm_rihtLabel setImage:[UIImage new] forState:UIControlStateNormal];
    
    [self.qyParm_rihtLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_moenyLabel);
        make.right.offset(-20);
    }];
    
    
    if ([self.roomId isEqualToString:qyParm_rankModel.room_id]) {
        self.qyParm_seletedImgView.hidden = false;
        self.qyParm_numlabel.textColor = [UIColor whiteColor];
        qyParm_rankModel.isSelfRoom  = true;
    } else {
        self.qyParm_seletedImgView.hidden = true;
        self.qyParm_numlabel.textColor = [UIColor blackColor];
        qyParm_rankModel.isSelfRoom  = false;
    }
}

@end
