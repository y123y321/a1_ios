
#import "QYCLA_PrivateChatDetailPhotoCell.h"

@interface QYCLA_PrivateChatDetailPhotoCell ()<UIGestureRecognizerDelegate>

@property (nonatomic, weak) UILabel *qyParm_gifLabel;
@property (nonatomic, strong) QYCLA_PrivateChatDetailPhotoLayout *layout;
@end
static NSString * const reuseId = @"QYCLA_PrivateChatDetailPhotoCell";
@implementation QYCLA_PrivateChatDetailPhotoCell

@dynamic delegate;
- (id<YZEPrivateChatDetailPhotoCellDelegate>)delegate
{
    id curDelegate = [super delegate];
    return curDelegate;
}

- (void)setDelegate:(id<YZEPrivateChatDetailPhotoCellDelegate>)delegate
{
    [super setDelegate:delegate];
}


+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView  {
    QYCLA_PrivateChatDetailPhotoCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseId];
    
    if (!cell) {
        cell = [[QYCLA_PrivateChatDetailPhotoCell alloc] initWithStyle:UITableViewCellStyleValue1 reuseIdentifier:reuseId];
    }
    
    return cell;
}

- (void)qyFunc_setUpCell {
    [super qyFunc_setUpCell];
    
    UIImageView *qyParm_photoImageView = [[UIImageView alloc] init];
    qyParm_photoImageView.userInteractionEnabled = YES;
    qyParm_photoImageView.contentMode = UIViewContentModeScaleAspectFill;
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tap)];
    tap.delegate = self;
    [tap setDelaysTouchesBegan:YES];
    [qyParm_photoImageView addGestureRecognizer:tap];
    
    
    
    UITapGestureRecognizer *tap2 = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(tap)];
    tap2.delegate = self;
    tap2.numberOfTapsRequired = 2;
    [tap requireGestureRecognizerToFail: tap2];
    [qyParm_photoImageView addGestureRecognizer:tap2];
    [self.contentView addSubview:qyParm_photoImageView];
    self.qyParm_photoImageView = qyParm_photoImageView;
 

    UILabel *qyParm_gifLabel = [[UILabel alloc] init];
    qyParm_gifLabel.text = kHMD("GIF");

    qyParm_gifLabel.tag = 1000;
    qyParm_gifLabel.textColor = kColor(0xffffff);
    qyParm_gifLabel.backgroundColor = kColor(0x759AC6);
    qyParm_gifLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_gifLabel.font = kGlobelRegularFont(12);
    qyParm_gifLabel.hidden = YES;
    [qyParm_photoImageView addSubview:qyParm_gifLabel];
    self.qyParm_gifLabel = qyParm_gifLabel;
}

- (void)tap {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_cell:didTouchToBrowsePhotoWithLayout:indexPath:)]) {
        [self.delegate qyFunc_cell:self didTouchToBrowsePhotoWithLayout:self.layout indexPath:self.indexPath];
    }
    
}


- (void)qyFunc_setCellDataWithLayout:(QYCLA_PrivateChatDetailBaseLayout *)layout {
    self.layout = (QYCLA_PrivateChatDetailPhotoLayout *)layout;
    [super qyFunc_setCellDataWithLayout:layout];

    
    
    BOOL qyParm_isGif = NO;
    if ([layout.qyParm_chatModel.file.fileUrl hasSuffix:kHMD(".gif")] || [layout.qyParm_chatModel.file.fileUrl hasSuffix:kHMD(".GIF")]) {

        qyParm_isGif = YES;
        
    }

    self.qyParm_gifLabel.hidden = !qyParm_isGif;
    
    [self.qyParm_photoImageView qyFunc_setImageWithUrl:layout.qyParm_chatModel.file.fileUrl];
    

    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_photoImageView.frame = self.layout.qyParm_photoImageViewLayout;
    [self.qyParm_photoImageView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(8)];
    
    self.qyParm_gifLabel.frame = self.layout.qyParm_giftLabelLayout;
}


@end
