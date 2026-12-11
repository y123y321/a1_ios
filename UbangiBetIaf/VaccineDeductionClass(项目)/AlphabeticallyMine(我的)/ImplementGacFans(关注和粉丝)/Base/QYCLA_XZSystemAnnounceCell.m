
#import "QYCLA_XZSystemAnnounceCell.h"
#import "QYCLA_SystemBaseLayout.h"
#import "QYCLA_SystemBaseModel.h"

@interface QYCLA_XZSystemAnnounceCell()

@property (strong, nonatomic) UIImageView *ttvoice_sweet_newtt_headerImgView;

@property (strong, nonatomic) UILabel *ttvoice_sweet_newtt_tiplabel;

@property (strong, nonatomic) UILabel *titleLabel;

@property (strong, nonatomic) UILabel *ttvoice_sweet_newtt_contentLabel;

@property (strong, nonatomic) UILabel *ttvoice_sweet_newtt_timeLabel;

@property (strong, nonatomic) UIView *ttvoice_sweet_newtt_bgView;

@end

@implementation QYCLA_XZSystemAnnounceCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self initUI];
        self.contentView.backgroundColor = YZEColor(0xF8F8F8);
        self.selectionStyle = UITableViewCellSelectionStyleNone;
    }
    return self;
}


- (void)initUI {
    
    float margin =  YZE_ScaleWidth(16);
    
    self.ttvoice_sweet_newtt_timeLabel = [[UILabel alloc] init];
    self.ttvoice_sweet_newtt_timeLabel.textColor = YZETabbarTitleNormalColor;
    self.ttvoice_sweet_newtt_timeLabel.font = YZEGlobleRegularFont(12);
    [self.contentView addSubview:self.ttvoice_sweet_newtt_timeLabel];
    
    self.ttvoice_sweet_newtt_bgView = [[UIView alloc] init];
    self.ttvoice_sweet_newtt_bgView.backgroundColor = [UIColor whiteColor];
    [self.contentView addSubview:self.ttvoice_sweet_newtt_bgView];
    
    self.ttvoice_sweet_newtt_headerImgView = [[UIImageView alloc] init];
    [self.ttvoice_sweet_newtt_bgView addSubview:self.ttvoice_sweet_newtt_headerImgView];
    
    self.ttvoice_sweet_newtt_tiplabel = [[UILabel alloc] init];
    self.ttvoice_sweet_newtt_tiplabel.text = @"活动";
    self.ttvoice_sweet_newtt_tiplabel.hidden = YES;
    self.ttvoice_sweet_newtt_tiplabel.textColor = YZEColor(0xF86B4A);
    self.ttvoice_sweet_newtt_tiplabel.backgroundColor = [UIColor whiteColor];
    self.ttvoice_sweet_newtt_tiplabel.textAlignment = NSTextAlignmentCenter;
    self.ttvoice_sweet_newtt_tiplabel.font = YZEGlobelBoldFont(12);
    [self.ttvoice_sweet_newtt_bgView addSubview:self.ttvoice_sweet_newtt_tiplabel];
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.textColor = YZEColor(0x222222);
    self.titleLabel.font = YZEGlobleRegularFont(16);
    [self.ttvoice_sweet_newtt_bgView addSubview:self.titleLabel];
    
    self.ttvoice_sweet_newtt_contentLabel = [[UILabel alloc] init];
    self.ttvoice_sweet_newtt_contentLabel.textColor = YZETabbarTitleNormalColor;
    self.ttvoice_sweet_newtt_contentLabel.font = YZEGlobleRegularFont(14);
    self.ttvoice_sweet_newtt_contentLabel.numberOfLines = 0;
    [self.ttvoice_sweet_newtt_bgView addSubview:self.ttvoice_sweet_newtt_contentLabel];
    
    [self.ttvoice_sweet_newtt_timeLabel mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.centerX.equalTo(self.contentView);
        make.top.offset(margin);
    }];
    
    [self.ttvoice_sweet_newtt_bgView mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.centerX.equalTo(self.contentView);
        make.width.offset(kScreenWidth - YZE_ScaleWidth(30));
        make.top.equalTo(self.ttvoice_sweet_newtt_timeLabel.mas_bottom).offset(16);
        make.height.offset(YZE_ScaleWidth(200));
    }];
    
    [self.ttvoice_sweet_newtt_headerImgView mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.ttvoice_sweet_newtt_bgView);
        make.height.offset(0);
    }];
    
    [self.ttvoice_sweet_newtt_tiplabel mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.top.left.equalTo(self.ttvoice_sweet_newtt_bgView).offset(YZE_ScaleWidth(4));
        make.size.mas_equalTo(CGSizeMake(37, 17));
    }];
    
    [self.titleLabel mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.left.offset(margin);
        make.top.equalTo(self.ttvoice_sweet_newtt_headerImgView.mas_bottom).offset(margin);
        make.right.offset(-margin);
    }];
    
    [self.ttvoice_sweet_newtt_contentLabel mas_makeConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(margin);
        make.left.right.equalTo(self.titleLabel);
        make.bottom.equalTo(self.ttvoice_sweet_newtt_bgView).offset(-YZEGlobalMargin15);
    }];
        
    CornerViewBorderRadius(self.ttvoice_sweet_newtt_bgView, YZE_ScaleWidth(9), 0, [UIColor clearColor]);
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.ttvoice_sweet_newtt_tiplabel ttvoiceFc_cornerByRoundingCorners:(UIRectCornerTopLeft | UIRectCornerBottomRight) cornerRadius:YZE_ScaleWidth(6)];
    });
}

- (void)ttvoiceFc_setCellDataWithLayout:(QYCLA_SystemBaseLayout *)layout {
    
    QYCLA_SystemBaseModel *model = layout.ttvoice_sweet_newtt_baseModel;
    
    float ttvoice_imgH = 0;
    self.ttvoice_sweet_newtt_tiplabel.hidden = YES;
    if (model.cover.isNotBlank) {
        [self.ttvoice_sweet_newtt_headerImgView ttvoiceFc_setImgageWithUrl:model.cover];
        ttvoice_imgH = YZE_ScaleWidth(125);
    }
    
    [self.ttvoice_sweet_newtt_headerImgView mas_updateConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.height.offset(ttvoice_imgH);
    }];
    
    self.ttvoice_sweet_newtt_timeLabel.text = [model.update_time ttvoiceFc_returnDateFromTimeStamp];
    self.titleLabel.text = model.title;
    self.ttvoice_sweet_newtt_contentLabel.text = model.content;
    
    float ttvoice_contentW = kScreenWidth - (YZE_ScaleWidth(16 * 4));
    
    float ttvoice_contentH = [model.content ttvoiceFc_sizeWithFont:YZEGlobleRegularFont(14) maxW:ttvoice_contentW].height;
    float ttvoice_titleH = [model.title ttvoiceFc_sizeWithFont:YZEGlobleRegularFont(16) maxW:ttvoice_contentW].height;
    float ttvoice_total = ttvoice_contentH + ttvoice_titleH + ttvoice_imgH + YZE_ScaleWidth(55);
    layout.cellNewH = ttvoice_total + YZE_ScaleWidth(55);
    
    [self.ttvoice_sweet_newtt_bgView mas_updateConstraints:^(KPLBACAS_MASConstraintMaker *make) {
        make.height.offset(ttvoice_total);
    }];
    
    
    
    if (self.ttvoice_sweet_newtt_upDateHeghit) {
        self.ttvoice_sweet_newtt_upDateHeghit(layout);
    }
}



@end
