
#import "QYCLA_VoiceCardRecordSampleView.h"
#import "QYCLA_VoiceCardRecordModel.h"
#import "QYCLA_CustomButton.h"
@interface QYCLA_VoiceCardRecordSampleView ()

@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, strong) NSMutableArray *showedArray;
@property (nonatomic, weak) YYLabel *titleLabel;
@property (nonatomic, weak) UIView *qyParm_lineView;
@property (nonatomic, weak) QYCLA_CustomButton *qyParm_changeButton;
@property (nonatomic, weak) UIScrollView *scrollView;
@property (nonatomic, weak) YYLabel *qyParm_lyricsLabel;
@end

@implementation QYCLA_VoiceCardRecordSampleView


- (instancetype)init {
    
    if (self = [super init]) {
        [self qyFunc_setUpView];
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    self.backgroundColor = kRGBColor(0xffffff, 0.8);
    
    self.layer.masksToBounds = YES;
    self.layer.cornerRadius = kScaleWidth(9);
    self.layer.borderWidth = 2;
    self.layer.borderColor = kRGBColor(0xffffff, 1.0).CGColor;
    
    
    YYLabel *titleLabel = [[YYLabel alloc] init];
    [self addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:@"这是一个语音标题😀"];
    title.yy_color = kTitleColor222;
    title.yy_font = kGlobelMediumFont(22);
 
    
    YYTextLayout *qyParm_titleLayout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(180), MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)] text:title];
    
    self.titleLabel.textLayout = qyParm_titleLayout;
    
    
    UIView *qyParm_lineView = [[UIView alloc] init];
    qyParm_lineView.backgroundColor = kThemeColor;
    [self addSubview:qyParm_lineView];
    self.qyParm_lineView = qyParm_lineView;
    
    
    QYCLA_CustomButton *qyParm_changeButton = [[QYCLA_CustomButton alloc] init];
    qyParm_changeButton.margin = kScaleWidth(8);
    qyParm_changeButton.start = 0;
    qyParm_changeButton.qyParm_customType = YZECustomTypeTitleRightImageLeftRight;
    [qyParm_changeButton setTitle:@"换一换" forState:UIControlStateNormal];
    [qyParm_changeButton setTitleColor:kTitleColor222 forState:UIControlStateNormal];
    qyParm_changeButton.titleLabel.font = kGlobelRegularFont(13);
    [qyParm_changeButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("voice_card_publish_change")] forState:UIControlStateNormal];

    [qyParm_changeButton addTarget:self action:@selector(qyFunc_change) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:qyParm_changeButton];
    self.qyParm_changeButton = qyParm_changeButton;
    
    YYLabel *qyParm_lyricsLabel = [[YYLabel alloc] init];
    [self addSubview:qyParm_lyricsLabel];
    self.qyParm_lyricsLabel = qyParm_lyricsLabel;
}

- (void)qyFunc_changeButtonShowStatus:(BOOL)status {
    
    self.qyParm_changeButton.hidden = !status;
    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_VoiceCardRecordModel *)model {
    
    [self.dataSourceArray removeAllObjects];
    
    [self.dataSourceArray addObjectsFromArray:model.voice_word];
    
    [self qyFunc_change];
}


- (void)qyFunc_change {
    
    NSInteger count = self.dataSourceArray.count;
    
    if (count <= 0) {
        
        [self.dataSourceArray addObjectsFromArray:self.showedArray];
        [self.showedArray removeAllObjects];
        
        count = self.dataSourceArray.count;
    }
    
    if (count > 0) {
        NSInteger r = arc4random_uniform((int)count);
        
        YZEVoiceCardRecordWordModel *rModel = self.dataSourceArray[r];
 
        
        NSMutableAttributedString *title = [[NSMutableAttributedString alloc] initWithString:rModel.voice_word_title];
        title.yy_color = kTitleColor222;
        title.yy_font = kGlobelMediumFont(22);
        
        
        
        YYTextLayout *qyParm_titleLayout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(kScaleWidth(180), MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)] text:title];
        
        self.titleLabel.textLayout = qyParm_titleLayout;
        
        
        NSMutableAttributedString *lyrics = [[NSMutableAttributedString alloc] initWithString:rModel.voice_word_value];
        lyrics.yy_color = kTitleColor222;
        lyrics.yy_font = kGlobelRegularFont(14);
        lyrics.yy_lineSpacing = kScaleWidth(12);
        
        
        YYTextLayout *layout = [YYTextLayout layoutWithContainer:[YYTextContainer containerWithSize:CGSizeMake(self.width - kScaleWidth(24) * 2, MAXFLOAT) insets:UIEdgeInsetsMake(1, 0, 0, 0)] text:lyrics];
        
        self.qyParm_lyricsLabel.textLayout = layout;
        
        [self.showedArray addObject:rModel];
        
        [self.dataSourceArray removeObject:rModel];
        
        
        
        [self setNeedsLayout];
        [self layoutIfNeeded];
        
        
        if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_sampleViewDidSelectVoiceWordId:)]) {
            [self.delegate qyFunc_sampleViewDidSelectVoiceWordId:rModel.voice_word_id];
        }
        
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    

    CGFloat changeButtonY = kScaleWidth(38);
    CGFloat changeButtonW = [self.qyParm_changeButton.titleLabel.text qyFunc_sizeWithFont:self.qyParm_changeButton.titleLabel.font].width + self.qyParm_changeButton.margin + self.qyParm_changeButton.imageView.width;
    CGFloat changeButtonH = kScaleWidth(13);
    CGFloat changeButtonX = self.width - changeButtonW - kScaleWidth(19);
    self.qyParm_changeButton.frame = CGRectMake(changeButtonX, changeButtonY, changeButtonW, changeButtonH);
    
    CGFloat titleLabelX = kScaleWidth(24);
    CGFloat titleLabelY = kScaleWidth(28);
    CGFloat titleLabelW = self.titleLabel.textLayout.textBoundingSize.width;
    CGFloat titleLabelH = self.titleLabel.textLayout.textBoundingSize.height;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
    
    
    CGFloat lineViewX = titleLabelX;
    CGFloat lineViewY = self.titleLabel.bottom + kScaleWidth(10);
    CGFloat lineViewW = kScaleWidth(26);
    CGFloat lineViewH = kScaleWidth(4);
    self.qyParm_lineView.frame = CGRectMake(lineViewX, lineViewY, lineViewW, lineViewH);
    [self.qyParm_lineView qyFunc_cornerAllCornersWithCornerRadius:lineViewH * 0.5];
    
    
    CGFloat lyricsLabelX = titleLabelX;
    CGFloat lyricsLabelY = self.qyParm_lineView.bottom + kScaleWidth(20);
    CGFloat lyricsLabelW = self.qyParm_lyricsLabel.textLayout.textBoundingSize.width;
    CGFloat lyricsLabelH = self.qyParm_lyricsLabel.textLayout.textBoundingSize.height;
    self.qyParm_lyricsLabel.frame = CGRectMake(lyricsLabelX, lyricsLabelY, lyricsLabelW, lyricsLabelH);
    
    
    self.height = self.qyParm_lyricsLabel.bottom + kScaleWidth(50);
    
}


- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}

- (NSMutableArray *)showedArray {
    
    if (!_showedArray) {
        _showedArray = [NSMutableArray array];
    }
    return _showedArray;
}

@end
