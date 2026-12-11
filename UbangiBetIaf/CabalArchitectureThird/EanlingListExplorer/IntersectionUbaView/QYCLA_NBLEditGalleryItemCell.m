
#import "QYCLA_NBLEditGalleryItemCell.h"

@interface QYCLA_NBLEditGalleryItemCell()

@property (nonatomic, strong) UIImageView *qyParm_editImageView;
@property (nonatomic, strong) UILabel     *qyParm_editNameLabel;

@end

@implementation QYCLA_NBLEditGalleryItemCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self initUI];
    }
    
    return self;
}


- (void)initUI
{
    self.contentView.backgroundColor = [UIColor colorWithRed:0.93 green:0.93 blue:0.93 alpha:1];
    [self.contentView addSubview:self.qyParm_editImageView];
    [self.contentView addSubview:self.qyParm_editNameLabel];
}


- (UIImageView *)qyParm_editImageView
{
    if (!_qyParm_editImageView) {
        UIImageView *qyParm_editImageView = [[UIImageView alloc] initWithFrame:CGRectMake(self.contentView.frame.size.width / 2 - 15, 8, 30, 30)];
        qyParm_editImageView.contentMode = UIViewContentModeScaleAspectFit;
        _qyParm_editImageView = qyParm_editImageView;
    }
    
    return _qyParm_editImageView;
}


- (UILabel *)qyParm_editNameLabel
{
    if (!_qyParm_editNameLabel) {
        UILabel *qyParm_editNameLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, self.contentView.frame.size.height - 20, self.contentView.frame.size.width, 20)];
        qyParm_editNameLabel.textColor = [UIColor blackColor];
        qyParm_editNameLabel.font = [UIFont systemFontOfSize:15.0f];
        qyParm_editNameLabel.textAlignment = NSTextAlignmentCenter;
        _qyParm_editNameLabel = qyParm_editNameLabel;
    }
    
    return _qyParm_editNameLabel;
}


- (void)updateCellWithFileInfo:(QYCLA_NBLEditInfo *)editInfo
{
    self.qyParm_editImageView.image = editInfo.qyParm_editIcon;
    self.qyParm_editNameLabel.text = editInfo.qyParm_editName;
}

@end
