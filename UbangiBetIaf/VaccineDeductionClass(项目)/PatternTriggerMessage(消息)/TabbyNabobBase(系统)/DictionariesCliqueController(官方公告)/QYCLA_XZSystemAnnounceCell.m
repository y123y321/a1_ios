
#import "QYCLA_XZSystemAnnounceCell.h"
#import "QYCLA_SystemBaseLayout.h"
#import "QYCLA_SystemBaseModel.h"

@interface QYCLA_XZSystemAnnounceCell()

@property (strong, nonatomic) UIImageView *qyParm_headerImgView;

@property (strong, nonatomic) UILabel *qyParm_tiplabel;

@property (strong, nonatomic) UILabel *titleLabel;

@property (strong, nonatomic) UILabel *qyParm_contentLabel;

@property (strong, nonatomic) UILabel *qyParm_timeLabel;

@property (strong, nonatomic) UIView *qyParm_bgView;

@end

@implementation QYCLA_XZSystemAnnounceCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self initUI];
        self.contentView.backgroundColor = kBackgroundColor;
        self.selectionStyle = UITableViewCellSelectionStyleNone;
    }
    return self;
}


- (void)initUI {
    
    float margin =  kScaleWidth(16);
    
    self.qyParm_timeLabel = [[UILabel alloc] init];
    self.qyParm_timeLabel.textColor = kTitleColor999;
    self.qyParm_timeLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:self.qyParm_timeLabel];
    
    self.qyParm_bgView = [[UIView alloc] init];
    self.qyParm_bgView.backgroundColor = [UIColor whiteColor];
    [self.contentView addSubview:self.qyParm_bgView];
    
    self.qyParm_headerImgView = [[UIImageView alloc] init];
    [self.qyParm_bgView addSubview:self.qyParm_headerImgView];
    
    self.qyParm_tiplabel = [[UILabel alloc] init];
    self.qyParm_tiplabel.text = @"活动";
    self.qyParm_tiplabel.hidden = YES;
    self.qyParm_tiplabel.textColor = kColor(0xF86B4A);
    self.qyParm_tiplabel.backgroundColor = [UIColor whiteColor];
    self.qyParm_tiplabel.textAlignment = NSTextAlignmentCenter;
    self.qyParm_tiplabel.font = kGlobelMediumFont(12);
    [self.qyParm_bgView addSubview:self.qyParm_tiplabel];
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.textColor = kColor(0x2b273a);
    self.titleLabel.font = kGlobelRegularFont(16);
    [self.qyParm_bgView addSubview:self.titleLabel];
    
    self.qyParm_contentLabel = [[UILabel alloc] init];
    self.qyParm_contentLabel.textColor = kTitleColor999;
    self.qyParm_contentLabel.font = kGlobelRegularFont(14);
    self.qyParm_contentLabel.numberOfLines = 0;
    [self.qyParm_bgView addSubview:self.qyParm_contentLabel];
    
    [self.qyParm_timeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.contentView);
        make.top.offset(margin);
    }];
    
    [self.qyParm_bgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self.contentView);
        make.width.offset(kWidth - kScaleWidth(30));
        make.top.equalTo(self.qyParm_timeLabel.mas_bottom).offset(16);
        make.height.offset(kScaleWidth(200));
    }];
    
    [self.qyParm_headerImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.qyParm_bgView);
        make.height.offset(0);
    }];
    
    [self.qyParm_tiplabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.equalTo(self.qyParm_bgView).offset(kScaleWidth(4));
        make.size.mas_equalTo(CGSizeMake(37, 17));
    }];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(margin);
        make.top.equalTo(self.qyParm_headerImgView.mas_bottom).offset(margin);
        make.right.offset(-margin);
    }];
    
    [self.qyParm_contentLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(margin);
        make.left.right.equalTo(self.titleLabel);
        make.bottom.equalTo(self.qyParm_bgView).offset(-kMargin15);
    }];
        
    kCornerViewBorderRadius(self.qyParm_bgView, kScaleWidth(9), 0, [UIColor clearColor]);
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_tiplabel qyFunc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerBottomRight) cornerRadius:kScaleWidth(6)];
    });
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_SystemBaseLayout *)layout {
    
    QYCLA_SystemBaseModel *model = layout.qyParm_baseModel;
    
    float qyParm_imgH = 0;
    self.qyParm_tiplabel.hidden = YES;
    if (model.cover.isNotBlank) {
        [self.qyParm_headerImgView qyFunc_setImageWithUrl:model.cover];
        qyParm_imgH = kScaleWidth(80);
    }
    
    [self.qyParm_headerImgView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.offset(qyParm_imgH);
    }];
    
    self.qyParm_timeLabel.text = [model.update_time qyFunc_returnDateFromTimeStamp];
    self.titleLabel.text = model.title;
    self.qyParm_contentLabel.text = model.content;
    
    float qyParm_contentW = kWidth - (kScaleWidth(16 * 4));
    
    float qyParm_contentH = [model.content qyFunc_sizeWithFont:kGlobelRegularFont(14) maxW:qyParm_contentW].height;
    if (!model.content.isNotBlank) {
        qyParm_contentH = - kScaleWidth(20);
    }
    float qyParm_titleH = [model.title qyFunc_sizeWithFont:kGlobelRegularFont(16) maxW:qyParm_contentW].height;
    float qyParm_total = qyParm_contentH + qyParm_titleH + qyParm_imgH + kScaleWidth(55);
    layout.cellNewH = qyParm_total + kScaleWidth(55);
    
    [self.qyParm_bgView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.offset(qyParm_total);
    }];
    
    
    
    if (self.qyParm_upDateHeghit) {
        self.qyParm_upDateHeghit(layout);
    }
}



@end
