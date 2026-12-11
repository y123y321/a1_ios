
#import "QYCLA_MyMusicCell.h"
#import "QYCLA_VoiceRoomTool.h"
@interface QYCLA_MyMusicCell ()
@property (nonatomic, weak) UIImageView *qyParm_musicImageView;
@property (nonatomic, weak) UILabel *qyParm_musicNameLabel;
@property (nonatomic, weak) UIImageView *qyParm_statusImageView;
@property (nonatomic, strong) QYCLA_AddMusicModel *model;
@end

static NSString * const reuseId = @"QYCLA_MyMusicCell";
@implementation QYCLA_MyMusicCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    QYCLA_MyMusicCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_MyMusicCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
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
    
    UIImageView *qyParm_musicImageView = [[UIImageView alloc] init];
    qyParm_musicImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_music_music")];

    [self.contentView addSubview:qyParm_musicImageView];
    self.qyParm_musicImageView = qyParm_musicImageView;
    
    UILabel *qyParm_musicNameLabel = [[UILabel alloc] init];
    qyParm_musicNameLabel.textColor = kTitleColor222;
    qyParm_musicNameLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:qyParm_musicNameLabel];
    self.qyParm_musicNameLabel = qyParm_musicNameLabel;
   
    
    UIImageView *qyParm_statusImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_statusImageView];
    self.qyParm_statusImageView = qyParm_statusImageView;
}

- (void)qyFunc_setCellDataWithModel:(QYCLA_AddMusicModel *)model {
    
   self.qyParm_musicNameLabel.text = model.musicName;
    
    
    if (model.isSelect == YES) {
        
        self.qyParm_statusImageView.hidden = NO;
        
        if ([QYCLA_UserDefaults qyFunc_getMusicModel].status != YZEMyMusicPlaying) {
            self.qyParm_statusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_music_play_purple")];

        } else {
            self.qyParm_statusImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("my_music_pause_purple")];

        }
        
    } else {
        self.qyParm_statusImageView.hidden = YES;
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
 
    CGFloat musicImageViewW = kScaleWidth(16);
    CGFloat musicImageViewH = kScaleWidth(16);
    CGFloat musicImageViewX = kMargin16;
    CGFloat musicImageViewY = (self.height - musicImageViewH) * 0.5;
    self.qyParm_musicImageView.frame = CGRectMake(musicImageViewX, musicImageViewY, musicImageViewW, musicImageViewH);

    
    CGFloat statusImageViewW = kScaleWidth(16);
    CGFloat statusImageViewH = kScaleWidth(16);
    CGFloat statusImageViewX = self.width - statusImageViewW - musicImageViewX;
    CGFloat statusImageViewY = (self.height - statusImageViewH) * 0.5;
    self.qyParm_statusImageView.frame = CGRectMake(statusImageViewX, statusImageViewY, statusImageViewW, statusImageViewH);
    
    
    CGFloat musicNameLabelX = self.qyParm_musicImageView.right + kScaleWidth(11);
    CGFloat musicNameLabelY = 0;
    CGFloat musicNameLabelW = statusImageViewX - musicNameLabelX;
    CGFloat musicNameLabelH = self.height - musicNameLabelY * 0.5;
    self.qyParm_musicNameLabel.frame = CGRectMake(musicNameLabelX, musicNameLabelY, musicNameLabelW, musicNameLabelH);
    
    
    
}

@end
