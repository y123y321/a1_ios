
#import "QYCLA_WQWMusicListCell.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_WQWMusicListCell ()
@property (nonatomic, weak) UILabel *qyParm_musicNameLabel;
@property (nonatomic, weak) UILabel *qyParm_musicAuthorLabel;

@property (nonatomic, weak) UIButton *qyParm_musicDownButton;

@property (nonatomic, weak) SDAnimatedImageView *qyParm_inDownAni;

@end

@implementation QYCLA_WQWMusicListCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self qyFunc_setUpCell];

    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UILabel *qyParm_musicNameLabel = [[UILabel alloc] init];
    qyParm_musicNameLabel.textColor = kTitleColor222;
    qyParm_musicNameLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_musicNameLabel];
    self.qyParm_musicNameLabel = qyParm_musicNameLabel;
    
    UILabel *botLab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
    [self.contentView addSubview:botLab];
    self.qyParm_musicAuthorLabel = botLab;

    UIButton *rightBnt1 = [UIButton new];
    [self.contentView addSubview:rightBnt1];
    self.qyParm_musicDownButton = rightBnt1;
    UIButton *rightBnt12 = [UIButton new];
    [self.contentView addSubview:rightBnt12];
    self.qyParm_musicReportButton = rightBnt12;

    
    QYCLA_AmplitudeView *qyParm_amplitudeView = [[QYCLA_AmplitudeView alloc] init];
    qyParm_amplitudeView.qyParm_amplitudeSize = CGSizeMake(kScaleWidth(2), kScaleWidth(14));
    qyParm_amplitudeView.qyParm_amplitudeColor = kGreenColor;
    qyParm_amplitudeView.qyParm_amplitudeInstanceWidth = kScaleWidth(5);
    qyParm_amplitudeView.qyParm_amplitudePosition = CGPointMake(2, kScaleWidth(14));
    [self.contentView addSubview:qyParm_amplitudeView];
    self.qyParm_playView = qyParm_amplitudeView;
    
    
    [self.qyParm_playView qyFunc_showAnimation];
    
    SDAnimatedImageView *sdcenAmni = [SDAnimatedImageView new];
    sdcenAmni.image = [SDAnimatedImage imageNamed:kHMD("download.gif")];

    [self.contentView addSubview:sdcenAmni];
    self.qyParm_inDownAni = sdcenAmni;
    sdcenAmni.hidden = true;
    
    qyParm_musicNameLabel.whc_TopSpace(kScaleWidth(8)).whc_LeftSpace(kMargin16).whc_WidthAuto().whc_Width(kScaleWidth(210)).whc_LessOrEqual();
    botLab.whc_LeftSpace(kMargin16).whc_BottomSpace(kScaleWidth(8));
    
    qyParm_amplitudeView.whc_CenterYToView(0, qyParm_musicNameLabel).whc_LeftSpaceToView(8, qyParm_musicNameLabel).whc_Size(kScaleWidth(16), kScaleWidth(16));

    rightBnt12.whc_SizeWH(kScaleWidth(24)).whc_RightSpace(kMargin16).whc_CenterY(0);
    rightBnt1.whc_SizeWH(kScaleWidth(24)).whc_RightSpaceToView(12, rightBnt12).whc_CenterY(0);
    
    sdcenAmni.whc_SizeEqualView(rightBnt1).whc_CenterToView(CGPointZero, rightBnt1);
    
    [rightBnt1 addTarget:self action:@selector(touchLeft) forControlEvents:UIControlEventTouchUpInside];
    [rightBnt12 addTarget:self action:@selector(touchRight) forControlEvents:UIControlEventTouchUpInside];

    [self.qyParm_musicReportButton setImage:kIMAGEMake(kHMD("icon_creport")) forState:UIControlStateSelected];

    [self.qyParm_musicDownButton setImage:kIMAGEMake(kHMD("icon_cadd")) forState:UIControlStateSelected];

    
    [self.qyParm_musicReportButton setImage:kIMAGEMake(kHMD("icon_cmore")) forState:UIControlStateNormal];

    [self.qyParm_musicDownButton setImage:kIMAGEMake(kHMD("icon_cdown")) forState:UIControlStateNormal];


}

- (void)touchLeft {
    if (self.delegate) {
        [self.delegate qyFunc_musicClickLeft:self.index];
    }
}
- (void)touchRight {
    if (self.delegate) {
        [self.delegate qyFunc_musicClickRight:self.index];
    }
}

- (void)qyFunc_setModelData:(QYCLA_ServerMusicModel *)model{
    self.qyParm_musicReportButton.selected = self.qyParm_musicDownButton.selected = true;
    
    self.qyParm_musicNameLabel.text = model.music_source_title;
    self.qyParm_musicAuthorLabel.text = [NSString stringWithFormat:@"上传者：%@   大小：%@",model.upload_user_name,model.music_source_size];
    
    self.qyParm_musicDownButton.hidden = [model.added isEqualToString:@"Y"];

}

- (void)qyFunc_setMyModelData:(QYCLA_AddMusicModel *)model{
    
    self.qyParm_musicNameLabel.text = model.musicName;
    if (model.isUpload) {
        self.qyParm_musicDownButton.hidden = true;
        self.qyParm_musicAuthorLabel.text = [NSString stringWithFormat:@"本地歌曲   大小：%@",[self backSize:model.size]];
    }else{
        self.qyParm_musicAuthorLabel.text = [NSString stringWithFormat:@"上传者：%@   大小：%@",model.upload_user_name,model.music_source_size];
        if (!model.musicPath.isNotBlank) {
            self.qyParm_musicDownButton.hidden = false;
        }else{
            self.qyParm_musicDownButton.hidden = true;
        }
    }
    if (model.inDownload) {
        self.qyParm_musicDownButton.hidden = true;
        self.qyParm_inDownAni.hidden = false;
    }else{
        self.qyParm_inDownAni.hidden = true;
    }
}

- (NSString *)backSize:(NSInteger)size {
    NSInteger kb = 1024;
    NSInteger mb = 1024 * kb;
    NSInteger gb = 1024 * mb;
    if (size < kb ) {
        return kstrForMat(@(size).stringValue, @"B");

    } else if ( size < mb ) {
        return kstrForMat(@(round(size/kb)).stringValue, @"KB");

    } else if ( size < gb ) {
        return kstrForMat(@(round(size/mb)).stringValue, @"MB");

    } else {
        return kstrForMat(@(round(size/gb)).stringValue, @"GB");

    }

}

@end
