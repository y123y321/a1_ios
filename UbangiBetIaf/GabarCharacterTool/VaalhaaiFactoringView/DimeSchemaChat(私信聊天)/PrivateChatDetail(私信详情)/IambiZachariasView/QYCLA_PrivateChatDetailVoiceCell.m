
#import "QYCLA_PrivateChatDetailVoiceCell.h"

@interface QYCLA_PrivateChatDetailVoiceCell ()

@property (nonatomic, weak) UILabel *qyParm_audioLabel;
@property (nonatomic, weak) YYAnimatedImageView *qyParm_audioImageView;
@property (nonatomic, strong) QYCLA_PrivateChatDetailVoiceLayout *layout;
@end

static NSString *const reuseId = @"QYCLA_PrivateChatDetailVoiceCell";
@implementation QYCLA_PrivateChatDetailVoiceCell

- (id<YZEPrivateChatDetailVoiceCellDelegate>)delegate
{
    id curDelegate = [super delegate];
    return curDelegate;
}

- (void)setDelegate:(id<YZEPrivateChatDetailVoiceCellDelegate>)delegate
{
    [super setDelegate:delegate];
}


+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView {
    
    
    QYCLA_PrivateChatDetailVoiceCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailVoiceCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
 
    self.qyParm_bubbleImageView.userInteractionEnabled = YES;
    [self.qyParm_bubbleImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tap)]];

    UILabel *qyParm_audioLabel = [[UILabel alloc] init];
    qyParm_audioLabel.textColor = kColor(0xffffff);
    qyParm_audioLabel.font = kGlobelRegularFont(13);
    [self.qyParm_bubbleImageView addSubview:qyParm_audioLabel];
    self.qyParm_audioLabel = qyParm_audioLabel;
    
    YYAnimatedImageView *qyParm_audioImageView = [[YYAnimatedImageView alloc] init];
    qyParm_audioImageView.autoPlayAnimatedImage = NO;
    [self.qyParm_bubbleImageView addSubview:qyParm_audioImageView];
    self.qyParm_audioImageView = qyParm_audioImageView;
    
}

- (void)tap {
    
    if (![QYCLA_YZEGlobalTool qyFunc_touchVoiceOrRecordVoiceToast]) {
        return;
    }
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_cell:didTouchToListenVoiceWithLayout:indexPath:)]) {
        [self.delegate qyFunc_cell:self didTouchToListenVoiceWithLayout:self.layout indexPath:self.indexPath];
    }
    
}

- (void)qyFunc_changePlayingStatus:(BOOL)isPlaying {
    
    if (isPlaying == YES) {
        [self.qyParm_audioImageView startAnimating];
    } else {
        [self.qyParm_audioImageView stopAnimating];
    }
    
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    [super qyFunc_setCellDataWithLayout:layout];
    
    self.layout = (QYCLA_PrivateChatDetailVoiceLayout *)layout;

    [self.qyParm_audioLabel setTextColor:layout.qyParm_isSendBySelf?kColor(0xffffff):kColor(0x2b273a)];

    if (!layout.qyParm_isSendBySelf && (layout.qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source.isNotBlank && ![layout.qyParm_chatModel.fromUser.user_bubble_info.user_bubble_source isEqualToString:@"0"])) {

        [self.qyParm_audioLabel setTextColor:kColor(0xffffff)];
    }

    
    
    kLog(@"播放---%d", layout.qyParm_chatModel.isPlaying);
    
    self.qyParm_audioImageView.image = self.layout.qyParm_audioImage;
    
    NSMutableArray *arr = [NSMutableArray array];
    for (NSString *str232 in self.layout.qyParm_audioImagesArray) {
        [arr addObject: kIMAGEMake(str232).sd_imageData];
    }

    UIImage *image = [[YYFrameImage alloc]initWithImageDataArray:arr oneFrameDuration:0.33 loopCount:MAXFLOAT];
    
    self.qyParm_audioImageView.image = image;
    self.qyParm_audioLabel.text = self.layout.qyParm_audioDuration;
    
    if (layout.qyParm_chatModel.isPlaying == YES) {
        [self.qyParm_audioImageView startAnimating];
    } else {
        [self.qyParm_audioImageView stopAnimating];
    }
    

}


- (void)layoutSubviews {
    [super layoutSubviews];
    
 
    self.qyParm_audioImageView.frame = self.layout.qyParm_audioImageViewLayout;
    
    self.qyParm_audioLabel.frame = self.layout.qyParm_audioLabelLayout;

}

@end
