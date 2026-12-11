
#import "QYCLA_HNPublishImageCell.h"
@interface QYCLA_HNPublishImageCell ()

@property (nonatomic, weak) UIImageView *imageView;
@property (nonatomic, weak) UIImageView *qyParm_playerImageView;
@property (nonatomic, weak) UIButton *qyParm_deleteButton;
@property (nonatomic, weak) UILabel *qyParm_gifLabel;
@property (nonatomic, strong) NSIndexPath *indexPath;

@property (nonatomic, strong) PHAsset *asset;

@end
@implementation QYCLA_HNPublishImageCell
- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self ttz_createCell];
    }
    
    return self;
}


- (void)ttz_createCell {
    
    self.layer.cornerRadius = kScaleWidth(5);
    self.layer.masksToBounds = YES;
    
    self.backgroundColor = kColor(0xffffff);
    
    UIImageView *imageView = [[UIImageView alloc] init];
    imageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:imageView];
    self.imageView = imageView;
    
    UIImageView *qyParm_playerImageView = [[UIImageView alloc] init];
    qyParm_playerImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_playerImageView.hidden = YES;
    qyParm_playerImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("zone_video_play")];

    [self.contentView addSubview:qyParm_playerImageView];
    self.qyParm_playerImageView = qyParm_playerImageView;
    
    UIButton *qyParm_deleteButton = [[UIButton alloc] init];
    [qyParm_deleteButton setImage:[QYCLA_Image qyFunc_imageNamed:kHMD("publish_photo_delete")] forState:UIControlStateNormal];

    [qyParm_deleteButton addTarget:self action:@selector(buttonClick) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:qyParm_deleteButton];
    self.qyParm_deleteButton = qyParm_deleteButton;
    
    UILabel *qyParm_gifLabel = [[UILabel alloc] init];
    qyParm_gifLabel.text = kHMD("GIF");

    qyParm_gifLabel.textColor = kColor(0xffffff);
    qyParm_gifLabel.backgroundColor = kRGBColor(0x000000, 0.5);
    qyParm_gifLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_gifLabel.font = kGlobelRegularFont(10);
    [self addSubview:qyParm_gifLabel];
    self.qyParm_gifLabel = qyParm_gifLabel;
    
}

- (void)qyFunc_setCellDataWithAsset:(PHAsset *)asset image:(UIImage *)image indexPath:(NSIndexPath *)indexPath {
    self.asset = asset;
    self.indexPath = indexPath;
    self.qyParm_playerImageView.hidden = asset.mediaType != PHAssetMediaTypeVideo;
    self.qyParm_gifLabel.hidden = ![[asset valueForKey:kHMD("filename")] containsString:kHMD("GIF")];


    self.imageView.image = image;
}

- (void)buttonClick {
    
    if (self.qyParm_deleteHandler) {
        self.qyParm_deleteHandler(self, self.asset, self.indexPath);
    }
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.imageView.frame = self.bounds;
    
    
    CGFloat playerImageViewW = kScaleWidth(28);
    CGFloat playerImageViewH = kScaleWidth(37);
    CGFloat playerImageViewX = (self.width - playerImageViewW) * 0.5;
    CGFloat playerImageViewY = (self.height - playerImageViewH) * 0.5;
    self.qyParm_playerImageView.frame = CGRectMake(playerImageViewX, playerImageViewY, playerImageViewW, playerImageViewH);
    
    
    CGFloat deleteButtonW = kScaleWidth(12);
    CGFloat deleteButtonH = kScaleWidth(12);
    CGFloat deleteButtonX = self.width - deleteButtonW - 5;
    CGFloat deleteButtonY = 5;
    self.qyParm_deleteButton.frame = CGRectMake(deleteButtonX, deleteButtonY, deleteButtonW, deleteButtonH);
    
    
    CGFloat gifLabelW = kScaleWidth(30);
    CGFloat gifLabelH = kScaleWidth(15);
    CGFloat gifLabelX = self.width - gifLabelW;
    CGFloat gifLabelY = self.height - gifLabelH;
    self.qyParm_gifLabel.frame = CGRectMake(gifLabelX, gifLabelY, gifLabelW, gifLabelH);
}
@end
