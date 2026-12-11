
#import "QYCLA_XZLeaderSearchCell.h"

@interface QYCLA_XZLeaderSearchCell ()

@property (strong, nonatomic) UILabel *qyParm_contentLabel;

@property (strong, nonatomic) UILabel *qyParm_descLabel;

@end

@implementation QYCLA_XZLeaderSearchCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = [UIColor clearColor];
        [self initUI];
    }
    return self;
}

- (void)initUI {
    MJWeakSelf;
    self.qyParm_contentLabel = [[UILabel alloc] init];
    self.qyParm_contentLabel.numberOfLines = 0;
    self.qyParm_contentLabel.textColor = [UIColor blackColor];
    self.qyParm_contentLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:self.qyParm_contentLabel];
    
    [self.qyParm_contentLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(kScaleWidth(8));
        make.left.offset(kMargin16);
    }];
    
    
    self.qyParm_descLabel = [[UILabel alloc] init];
    self.qyParm_descLabel.numberOfLines = 0;
    self.qyParm_descLabel.textColor = kTitleColor666;
    self.qyParm_descLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:self.qyParm_descLabel];
    
    [self.qyParm_descLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_contentLabel.mas_bottom).offset(kScaleWidth(4));
        make.left.equalTo(self.qyParm_contentLabel);
    }];
    
}


- (void)setQyParm_leadModel:(QYCLA_LeadModel *)qyParm_leadModel {
    _qyParm_leadModel = qyParm_leadModel;
    self.qyParm_contentLabel.text = [NSString stringWithFormat:@"《%@》",qyParm_leadModel.music_name];
    self.qyParm_descLabel.text = [NSString stringWithFormat:@"原唱：%@",qyParm_leadModel.music_original_singer];
}

- (void)qyFunc_serarchStr:(NSString *)searchStr {
    
    if (!searchStr.isNotBlank) {
        return;
    }
    
    self.qyParm_contentLabel.attributedText = [QYCLA_YZEGlobalTool qyFunc_stringWithHighLightSubstring:self.qyParm_contentLabel.text substring:searchStr];
    
    self.qyParm_descLabel.attributedText = [QYCLA_YZEGlobalTool qyFunc_stringWithHighLightSubstring:self.qyParm_descLabel.text substring:searchStr];
}


@end
