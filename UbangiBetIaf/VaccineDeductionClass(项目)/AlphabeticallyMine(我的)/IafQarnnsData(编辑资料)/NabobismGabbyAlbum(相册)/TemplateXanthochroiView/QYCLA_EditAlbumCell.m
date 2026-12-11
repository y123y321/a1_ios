
#import "QYCLA_EditAlbumCell.h"
#import "QYCLA_EditAlbumModel.h"
@interface QYCLA_EditAlbumCell ()

@property (nonatomic, weak) CALayer *qyParm_maskView;
@property (nonatomic, weak) UILabel *qyParm_statusLabel;
@property (nonatomic, weak) UIImageView *qyParm_selectImageView;

@end

@implementation QYCLA_EditAlbumCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UIImageView *qyParm_photoImageView = [[UIImageView alloc] init];
    qyParm_photoImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:qyParm_photoImageView];
    self.qyParm_photoImageView = qyParm_photoImageView;
    
    CALayer *qyParm_maskView = [[CALayer alloc] init];
    [self.contentView.layer addSublayer:qyParm_maskView];
    self.qyParm_maskView = qyParm_maskView;
    
    UILabel *qyParm_statusLabel = [[UILabel alloc] init];
    qyParm_statusLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_statusLabel.font = kGlobelRegularFont(12);
    qyParm_statusLabel.textColor = kColor(0xffffff);
    [self.contentView addSubview:qyParm_statusLabel];
    self.qyParm_statusLabel = qyParm_statusLabel;
    
    UIImageView *qyParm_selectImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:qyParm_selectImageView];
    self.qyParm_selectImageView = qyParm_selectImageView;

}

- (void)qyFunc_setCellDataWithModel:(QYCLA_EditAlbumModel *)model {
    
    if (model.isAdd) {
        self.qyParm_selectImageView.hidden = YES;
        [self.qyParm_photoImageView setImage:kIMAGEMake(kHMD("img_add_new"))];

        return;
    }
    
    if (model.isEdit) {
        
        self.qyParm_maskView.hidden = YES;
        self.qyParm_statusLabel.hidden = YES;
        self.qyParm_selectImageView.hidden = NO;
        
        if (model.isSelect == YES) {
            self.qyParm_selectImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("set_room_select_yes")];

        } else {
            self.qyParm_selectImageView.image = [QYCLA_Image qyFunc_imageNamed:kHMD("blank_select_no")];

        }
    } else {
        
        
        
        self.qyParm_selectImageView.hidden = YES;
        
        if (model.status == YZEAlbumPhotoReview) {
            self.qyParm_maskView.hidden = NO;
            self.qyParm_statusLabel.hidden = NO;
            self.qyParm_maskView.backgroundColor = kRGBColor(0x3EDEFE, 0.5).CGColor;
            self.qyParm_statusLabel.backgroundColor = kRGBColor(0x3EDEFE, 1.0);
            self.qyParm_statusLabel.text = @"审核中";
        } else if (model.status == YZEAlbumPhotoFail) {
            self.qyParm_maskView.hidden = NO;
            self.qyParm_statusLabel.hidden = NO;
            self.qyParm_maskView.backgroundColor = kRGBColor(0xFF7878, 0.5).CGColor;
            self.qyParm_statusLabel.backgroundColor = kRGBColor(0xFF7878, 1.0);
            self.qyParm_statusLabel.text = @"审核不通过";
        } else if (model.status == YZEAlbumPhotoSuccess) {
            self.qyParm_maskView.hidden = YES;
            self.qyParm_statusLabel.hidden = YES;
        }
        
    }
    
    [self.qyParm_photoImageView qyFunc_setImageWithUrl:model.user_image_url];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_photoImageView.frame = self.bounds;
    [self.qyParm_photoImageView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(8)];
    
    self.qyParm_maskView.frame = self.bounds;
    
    CGFloat statusLabelH = kScaleWidth(22);
    CGFloat statusLabelX = 0;
    CGFloat statusLabelY = self.height - statusLabelH;
    CGFloat statusLabelW = self.width - statusLabelX * 2;
    self.qyParm_statusLabel.frame = CGRectMake(statusLabelX, statusLabelY, statusLabelW, statusLabelH);
    
    
    CGFloat selectImageViewW = kScaleWidth(15);
    CGFloat selectImageViewH = kScaleWidth(15);
    CGFloat selectImageViewX = self.width - selectImageViewW - kScaleWidth(8);
    CGFloat selectImageViewY = kScaleWidth(8);
    self.qyParm_selectImageView.frame = CGRectMake(selectImageViewX, selectImageViewY, selectImageViewW, selectImageViewH);
    
}

@end
