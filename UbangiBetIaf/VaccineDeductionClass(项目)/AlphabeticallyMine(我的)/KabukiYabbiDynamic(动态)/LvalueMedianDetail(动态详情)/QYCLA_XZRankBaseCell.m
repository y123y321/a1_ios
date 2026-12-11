
#import "QYCLA_XZRankBaseCell.h"
#import "QYCLA_GiftListModel.h"

@interface QYCLA_XZRankBaseCell ()



@end

@implementation QYCLA_XZRankBaseCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.qyParm_crownImgView = [[UIImageView alloc] init];
    [self.contentView addSubview:self.qyParm_crownImgView];
    
    self.qyParm_avtarView = [[UIImageView alloc] init];
    [self.qyParm_crownImgView addSubview:self.qyParm_avtarView];
    
    self.qyParm_nameLabel = [[UILabel alloc] init];
    self.qyParm_nameLabel.textColor = [UIColor blackColor];
    self.qyParm_nameLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:self.qyParm_nameLabel];
    
    self.qyParm_numlabel = [[UILabel alloc] init];
    self.qyParm_numlabel.textColor = kColor(0x2b273a);
    self.qyParm_numlabel.font = kGlobelMediumFont(16);
    [self.contentView addSubview:self.qyParm_numlabel];
    
    
    self.qyParm_moenyLabel = [[UILabel alloc] init];
    self.qyParm_moenyLabel.textColor = kTitleColor666;
    self.qyParm_moenyLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:self.qyParm_moenyLabel];
    
    self.qyParm_giftImgView = [[UIImageView alloc] init];
    [self.contentView addSubview:self.qyParm_giftImgView];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat margin = kScaleWidth(12);
    CGFloat margin2 = kScaleWidth(15);
    
    CGFloat avtarH = 44;
    
    [self.qyParm_numlabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.left.offset(17);
    }];
    
    [self.qyParm_crownImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(avtarH + 10, avtarH + 10));
        make.centerY.equalTo(self.contentView);
        make.left.equalTo(self.qyParm_numlabel.mas_right).offset(margin2);
    }];
    
    [self.qyParm_avtarView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(avtarH, avtarH));
        make.center.equalTo(self.qyParm_crownImgView);
    }];
    
    [self.qyParm_avtarView qyFunc_cornerAllCornersWithCornerRadius:avtarH/2];
    
    [self.qyParm_nameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_avtarView).multipliedBy(0.75);
        make.left.equalTo(self.qyParm_avtarView.mas_right).offset(margin);
    }];
    
    [self.qyParm_moenyLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_nameLabel.mas_bottom).offset(3);
        make.left.equalTo(self.qyParm_nameLabel);
    }];
    

    [self.qyParm_giftImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.right.offset(-17);
        make.size.mas_equalTo(CGSizeMake(40, 40));
    }];
}


- (void)setQyParm_rankModel:(QYCLA_GiftListModel *)qyParm_rankModel {
    _qyParm_rankModel = qyParm_rankModel;
    [_qyParm_avtarView qyFunc_setImageWithUrl:qyParm_rankModel.user_avatar];
    _qyParm_nameLabel.text = qyParm_rankModel.user_nickname;
    _qyParm_numlabel.text = @(_index).stringValue;
    _qyParm_moenyLabel.text = [NSString stringWithFormat:@"助力值：%@",qyParm_rankModel.coin];
    _qyParm_crownImgView.image = [UIImage imageNamed:kstrForMat(kHMD("giftIndex_img_"), _qyParm_numlabel.text)];

    [_qyParm_giftImgView qyFunc_setImageWithUrl:qyParm_rankModel.gift_logo];
}

@end



@implementation XZMyGiftFoodView



- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    MJWeakSelf;
    
    self.qyParm_avtarView = [[UIImageView alloc] init];
    [self addSubview:self.qyParm_avtarView];
    
    self.qyParm_nameLabel = [[UILabel alloc] init];
    self.qyParm_nameLabel.textColor = [UIColor blackColor];
    self.qyParm_nameLabel.font = kGlobelRegularFont(12);
    [self addSubview:self.qyParm_nameLabel];
    
    self.qyParm_numlabel = [[UILabel alloc] init];
    self.qyParm_numlabel.textColor = kColor(0x2b273a);
    self.qyParm_numlabel.font = kGlobelMediumFont(16);
    [self addSubview:self.qyParm_numlabel];
    
    self.qyParm_moenyLabel = [[UILabel alloc] init];
    self.qyParm_moenyLabel.textColor = kTitleColor666;
    self.qyParm_moenyLabel.font = kGlobelRegularFont(12);
    [self addSubview:self.qyParm_moenyLabel];
    
    self.qyParm_sendeGiftBtn = [[UIButton alloc] init];
    [self.qyParm_sendeGiftBtn setImage:[UIImage imageNamed:kHMD("icon_liwu")] forState:(UIControlStateNormal)];

    [self.qyParm_sendeGiftBtn setTitle:@" 赠送" forState:(UIControlStateNormal)];
    [self.qyParm_sendeGiftBtn setBackgroundColor:kThemeColor];
    [self.qyParm_sendeGiftBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    self.qyParm_sendeGiftBtn.titleLabel.font = kGlobelRegularFont(12);
    [self.qyParm_sendeGiftBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        
        if (weakSelf.qyParm_callBack) {
            weakSelf.qyParm_callBack();
        }
        
    }];
    [self addSubview:self.qyParm_sendeGiftBtn];
    
    UIView *qyParm_lineView = [[UIView alloc] init];
    qyParm_lineView.backgroundColor = kColor(0xEDEDED);
    [self addSubview:qyParm_lineView];
    
    self.qyParm_lineview = qyParm_lineView;
    
    [qyParm_lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.equalTo(self);
        make.height.offset(1);
    }];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat margin = kScaleWidth(12);
    CGFloat margin2 = kScaleWidth(15);
    
    CGFloat avtarH = 44;
    
    [self.qyParm_numlabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self);
        make.left.offset(17);
    }];
    
    [self.qyParm_avtarView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_numlabel.mas_right).offset(margin2);
        make.size.mas_equalTo(CGSizeMake(avtarH, avtarH));
        make.centerY.equalTo(self);
    }];
    
    [self.qyParm_avtarView qyFunc_cornerAllCornersWithCornerRadius:avtarH/2];
    
    [self.qyParm_nameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_avtarView).multipliedBy(0.75);
        make.left.equalTo(self.qyParm_avtarView.mas_right).offset(margin);
    }];
    
    [self.qyParm_moenyLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_nameLabel.mas_bottom).offset(3);
        make.left.equalTo(self.qyParm_nameLabel);
    }];
    

    [self.qyParm_sendeGiftBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(80), kScaleWidth(34)));
        make.centerY.equalTo(self);
        make.right.offset(-kMargin15);
    }];
    
    [self.qyParm_sendeGiftBtn qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(17)];
}


- (void)setQyParm_rankModel:(QYCLA_GiftListModel *)qyParm_rankModel {
    _qyParm_rankModel = qyParm_rankModel;
    [_qyParm_avtarView qyFunc_setImageWithUrl:qyParm_rankModel.user_avatar];
    _qyParm_nameLabel.text = qyParm_rankModel.user_nickname;
    _qyParm_numlabel.text = !qyParm_rankModel.rank.isNotBlank ? @"未上榜" : qyParm_rankModel.rank;
    _qyParm_moenyLabel.text = [NSString stringWithFormat:@"助力值：%@",qyParm_rankModel.coin];
}

@end
