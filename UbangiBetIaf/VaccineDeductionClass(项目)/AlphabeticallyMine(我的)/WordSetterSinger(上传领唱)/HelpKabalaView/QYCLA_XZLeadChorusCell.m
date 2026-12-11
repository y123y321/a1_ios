
#import "QYCLA_XZLeadChorusCell.h"


@interface QYCLA_XZLeadChorusCell ()

@property (strong, nonatomic) UIImageView *qyParm_bgContentView;

@property (strong, nonatomic) UILabel *qyParm_contentLabel;

@property (strong, nonatomic) UIButton *qyParm_addBtn;


@end

@implementation QYCLA_XZLeadChorusCell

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
    self.qyParm_bgContentView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:kHMD("img_k0")]];

    self.qyParm_bgContentView.userInteractionEnabled = true;
    [self.contentView addSubview:self.qyParm_bgContentView];
    
    [self.qyParm_bgContentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kScaleWidth(6));
        make.right.offset(-kMargin16);
        make.bottom.offset(-kScaleWidth(6));
        make.left.offset(kMargin16);
    }];
    
    self.qyParm_contentLabel = [[UILabel alloc] init];
    self.qyParm_contentLabel.numberOfLines = 0;
    [self.qyParm_bgContentView addSubview:self.qyParm_contentLabel];
    
    [self.qyParm_contentLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_bgContentView).offset(kScaleWidth(13));
        make.centerX.equalTo(self.qyParm_bgContentView);
        make.bottom.offset(-kMargin15);
    }];
    
    self.qyParm_addBtn = [[UIButton alloc] init];
    [self.qyParm_addBtn setImage:[UIImage imageNamed:kHMD("icon_add")] forState:(UIControlStateNormal)];

    [self.qyParm_bgContentView addSubview:self.qyParm_addBtn];
    
    [self.qyParm_addBtn addBlockForControlEvents:(UIControlEventTouchUpInside) block:^(id  _Nonnull sender) {
        if (weakSelf.addAction) {
            weakSelf.addAction(weakSelf.qyParm_leadModel);
        }
    }];
    
    [self.qyParm_addBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_bgContentView).offset(kScaleWidth(6));
        make.right.equalTo(self.qyParm_bgContentView).offset(-kScaleWidth(13));
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [weakSelf.qyParm_addBtn setEnlargeEdgeWithTop:15 right:15 bottom:15 left:15];
    });
}


- (void)setIndex:(NSInteger)index {
    _index = index;
    self.qyParm_bgContentView.image = [UIImage imageNamed:[NSString stringWithFormat:kHMD("img_k%ld"),index%2]];

}

- (void)setQyParm_leadModel:(QYCLA_LeadModel *)qyParm_leadModel {
    _qyParm_leadModel = qyParm_leadModel;
    
    
    NSMutableAttributedString *baseString = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"《%@》",qyParm_leadModel.music_name]];
    baseString.yy_color = [UIColor whiteColor];
    baseString.yy_font = kGlobelMediumFont(14);
    
    NSMutableAttributedString *dialogue_writer = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"原唱：%@",qyParm_leadModel.music_original_singer]];
    dialogue_writer.yy_color = kRGBColor(0xFFFFFF, 0.7);
    dialogue_writer.yy_font = kGlobelRegularFont(12);
    
    NSMutableAttributedString *minilyrics = [[NSMutableAttributedString alloc] initWithString:qyParm_leadModel.music_question_lyric];
    minilyrics.yy_font = kGlobelRegularFont(12);
    minilyrics.yy_color = [UIColor whiteColor];
    
    [baseString yy_appendString:@"\n"];




    [baseString appendAttributedString:dialogue_writer];
    [baseString yy_appendString:@"\n"];



    [baseString appendAttributedString:minilyrics];
    
    baseString.yy_alignment = NSTextAlignmentCenter;
    baseString.yy_lineSpacing = kScaleWidth(5);
    
    self.qyParm_contentLabel.attributedText = baseString;
    
    
    if (qyParm_leadModel.music_lead_id > 0) {
        self.qyParm_addBtn.hidden = true;
    } else {
        self.qyParm_addBtn.hidden = false;
    }
    
}

@end
