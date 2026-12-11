
#import "QYCLA_PrivateChatDetailVideoCell.h"
#import "QYCLA_CZHFileTool.h"
@interface QYCLA_PrivateChatDetailVideoCell ()
@property (nonatomic, weak) UIImageView *qyParm_coverImageView;
@property (nonatomic, weak) UIButton *qyParm_playButton;
@property (nonatomic, strong) QYCLA_PrivateChatDetailVideoLayout *layout;
@end

static NSString * const reuseId = @"QYCLA_PrivateChatDetailVideoCell";
@implementation QYCLA_PrivateChatDetailVideoCell


@dynamic delegate;
- (id<YZEPrivateChatDetailVideoCellDelegate>)delegate
{
    id curDelegate = [super delegate];
    return curDelegate;
}

- (void)setDelegate:(id<YZEPrivateChatDetailVideoCellDelegate>)delegate
{
    [super setDelegate:delegate];
}

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView  {
    QYCLA_PrivateChatDetailVideoCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailVideoCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    UIImageView *qyParm_coverImageView = [[UIImageView alloc] init];
    qyParm_coverImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_coverImageView];
    self.qyParm_coverImageView = qyParm_coverImageView;
    
    
    UIButton *qyParm_playButton = [[UIButton alloc] init];
    [qyParm_playButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("chat_message_play")] forState:UIControlStateNormal];

    [qyParm_playButton addTarget:self action:@selector(buttonClick) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:qyParm_playButton];
    self.qyParm_playButton = qyParm_playButton;
    

}

- (void)buttonClick {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_cell:didTouchToBrowseVideoWithLayout:indexPath:)]) {
        [self.delegate qyFunc_cell:self didTouchToBrowseVideoWithLayout:self.layout indexPath:self.indexPath];
    }
    
}

- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    self.layout = (QYCLA_PrivateChatDetailVideoLayout *)layout;
    [super qyFunc_setCellDataWithLayout:layout];
    
    self.qyParm_playButton.hidden = NO;
    
    if (layout.qyParm_chatModel.file.videoCoverUrl.isNotBlank && layout.qyParm_chatModel.file.fileUrl.isNotBlank) {
        
        [self.qyParm_coverImageView qyFunc_setImageWithUrl:layout.qyParm_chatModel.file.videoCoverUrl];
        
    } else {
        
        
        NSString *giftIconDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypePhoto];
 
        NSString *imageFilePath = [giftIconDirectory stringByAppendingPathComponent:layout.qyParm_chatModel.file.videoCoverPath.lastPathComponent];
        
        self.qyParm_coverImageView.image = [UIImage imageWithContentsOfFile:imageFilePath];
        
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_coverImageView.frame = self.layout.qyParm_coverImageViewLayout;
    [self.qyParm_coverImageView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(8)];
    
    self.qyParm_playButton.frame = self.layout.qyParm_playButtonLayout;
}


@end
