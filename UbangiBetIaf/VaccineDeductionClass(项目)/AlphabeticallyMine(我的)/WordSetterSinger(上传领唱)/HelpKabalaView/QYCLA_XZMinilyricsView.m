
#import "QYCLA_XZMinilyricsView.h"

@interface QYCLA_XZMinilyricsView ()

@property (strong, nonatomic) UILabel *minilyricsLabel;

@property (strong, nonatomic) UIButton *qyParm_changeBtn;

@property (strong, nonatomic) UILabel *qyParm_typeLabel;

@end

@implementation QYCLA_XZMinilyricsView

- (instancetype)init {
    if (self == [super init]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.minilyricsLabel = [[UILabel alloc] init];
    self.minilyricsLabel.numberOfLines = 0;
    [self addSubview:self.minilyricsLabel];
    
    [self.minilyricsLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(kMargin20);
        make.centerX.equalTo(self);
    }];
    
    
    self.qyParm_typeLabel = [[UILabel alloc] init];
    self.qyParm_typeLabel.font = kGlobelRegularFont(14);
    self.qyParm_typeLabel.textColor = kRGBColor(0xFFFFFF, 0.7);
    self.qyParm_typeLabel.numberOfLines = 0;
    [self addSubview:self.qyParm_typeLabel];
    
    [self.qyParm_typeLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(self);
        make.top.equalTo(self.minilyricsLabel.mas_bottom).offset(kScaleWidth(28));
    }];
    
    
    
}

- (void)setQyParm_leadModel:(QYCLA_LeadModel *)qyParm_leadModel {
    _qyParm_leadModel = qyParm_leadModel;

    NSMutableAttributedString *baseString = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"《%@》",qyParm_leadModel.music_name]];
    baseString.yy_color = [UIColor whiteColor];
    baseString.yy_font = kGlobelMediumFont(17);
    
    NSMutableAttributedString *dialogue_writer = [[NSMutableAttributedString alloc] initWithString:[NSString stringWithFormat:@"原唱：%@",qyParm_leadModel.music_original_singer]];
    dialogue_writer.yy_color = kRGBColor(0xFFFFFF, 0.7);
    dialogue_writer.yy_font = kGlobelRegularFont(14);
    
    NSMutableAttributedString *minilyrics = [[NSMutableAttributedString alloc] initWithString:qyParm_leadModel.music_question_lyric];
    minilyrics.yy_font = kGlobelRegularFont(16);
    minilyrics.yy_color = [UIColor whiteColor];
    
    [baseString yy_appendString:@"\n"];




    [baseString appendAttributedString:dialogue_writer];
    [baseString yy_appendString:@"\n"];




    [baseString appendAttributedString:minilyrics];

    [baseString yy_setLineSpacing:kMargin15 range:dialogue_writer.yy_rangeOfAll];
    [baseString yy_setLineSpacing:kMargin15 range:minilyrics.yy_rangeOfAll];
    
    baseString.yy_alignment = NSTextAlignmentCenter;
    self.minilyricsLabel.attributedText = baseString;
    
    if (qyParm_leadModel.leader_status == XZLeadStatusLeader_check) {
        self.qyParm_typeLabel.text = @"歌曲审核中";
    } else if (qyParm_leadModel.leader_status == XZLeadStatusLeader_success) {
        self.qyParm_typeLabel.text = @"领唱/挑战成功";
    } else if (qyParm_leadModel.leader_status == XZLeadStatusChallenge_success) {
        self.qyParm_typeLabel.text = @"挑战成功";
    } else if (qyParm_leadModel.leader_status == XZLeadStatusChallenge_failed) {
        self.qyParm_typeLabel.text = @"挑战失败";
    } else if (qyParm_leadModel.leader_status == XZLeadStatusLeader_failed) {
        self.qyParm_typeLabel.text = @"领唱失败";
    } else if (qyParm_leadModel.leader_status == XZLeadStatusLeader_over) {
        self.qyParm_typeLabel.text = [NSString stringWithFormat:@"已被【派对歌手：%@】挑战成功 该片段",qyParm_leadModel.leader_user_nickname];
    } else {
        self.qyParm_typeLabel.text = @"";




    }
}


@end
