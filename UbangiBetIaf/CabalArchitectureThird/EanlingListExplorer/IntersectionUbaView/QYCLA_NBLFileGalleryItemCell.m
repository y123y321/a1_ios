
#import "QYCLA_NBLFileGalleryItemCell.h"

@interface QYCLA_NBLFileGalleryItemCell()

@property (nonatomic, strong) UIImageView *fileImageView;
@property (nonatomic, strong) UILabel     *fileNameLabel;
@property (nonatomic, strong) UIButton    *qyParm_selectButton;

@end

@implementation QYCLA_NBLFileGalleryItemCell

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
    [self.contentView addSubview:self.fileImageView];
    [self.contentView addSubview:self.fileNameLabel];
    [self.contentView addSubview:self.qyParm_selectButton];
}


- (UIImageView *)fileImageView
{
    if (!_fileImageView) {
        UIImageView *fileImageView = [[UIImageView alloc] initWithFrame:CGRectMake(self.contentView.frame.size.width / 2 - 25, 15, 50, 50)];
        fileImageView.backgroundColor = [UIColor whiteColor];
        fileImageView.contentMode = UIViewContentModeScaleAspectFit;
        _fileImageView = fileImageView;
    }
    
    return _fileImageView;
}


- (UILabel *)fileNameLabel
{
    if (!_fileNameLabel) {
        UILabel *fileNameLabel = [[UILabel alloc] initWithFrame:CGRectMake(0, self.contentView.frame.size.width - 20, self.contentView.frame.size.width, 20)];
        fileNameLabel.textColor = [UIColor blackColor];
        fileNameLabel.font = [UIFont systemFontOfSize:15.0f];
        fileNameLabel.textAlignment = NSTextAlignmentCenter;
        _fileNameLabel = fileNameLabel;
    }
    
    return _fileNameLabel;
}


- (UIButton *)qyParm_selectButton
{
    if (!_qyParm_selectButton) {
        UIButton *qyParm_selectButton = [UIButton buttonWithType:UIButtonTypeCustom];
        qyParm_selectButton.contentMode = UIViewContentModeTopRight;
        qyParm_selectButton.adjustsImageWhenHighlighted = NO;
        [qyParm_selectButton setImage:[UIImage imageNamed:kHMD("icon.bundle/ImageSelectedOff")] forState:UIControlStateNormal];

        [qyParm_selectButton setImage:[UIImage imageNamed:kHMD("icon.bundle/ImageSelectedOn")] forState:UIControlStateSelected];

        [qyParm_selectButton addTarget:self action:@selector(selectButtonPressed) forControlEvents:UIControlEventTouchDown];
        qyParm_selectButton.hidden = NO;
        qyParm_selectButton.frame = CGRectMake(0, 0, 24, 24);
        _qyParm_selectButton = qyParm_selectButton;
    }
    
    return _qyParm_selectButton;
}


- (void)setQyParm_buttonHidden:(BOOL)qyParm_buttonHidden
{
    _qyParm_buttonHidden = qyParm_buttonHidden;
    _qyParm_selectButton.hidden = qyParm_buttonHidden;
}


- (void)setQyParm_buttonSelected:(BOOL)qyParm_buttonSelected
{
    _qyParm_buttonSelected = qyParm_buttonSelected;
    _qyParm_selectButton.selected = qyParm_buttonSelected;
}


- (void)selectButtonPressed
{
    self.qyParm_selectButton.selected = !self.qyParm_selectButton.selected;
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(didSelectCellAtIndexPath:)]) {
        [self.delegate didSelectCellAtIndexPath:self.indexPath];
    }
}


- (void)updateCellWithFileInfo:(QYCLA_NBLFileInfo *)fileInfo
{
    UIImage *fileImage = nil;
    if (fileInfo.qyParm_isFolder) {
        fileImage = [UIImage imageNamed:kHMD("icon.bundle/folder")];

    } else {
        fileImage = [QYCLA_NBLFileTypeManager searchFileLogoWithFileType:fileInfo.fileType];
    }
    self.fileImageView.image = fileImage;
    self.fileNameLabel.text = fileInfo.fileName;
}

@end
