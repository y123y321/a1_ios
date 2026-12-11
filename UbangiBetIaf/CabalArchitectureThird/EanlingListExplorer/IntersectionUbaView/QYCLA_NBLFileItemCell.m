
#import "QYCLA_NBLFileItemCell.h"

@interface QYCLA_NBLFileItemCell()

@property (nonatomic, strong) UIImageView *fileImageView;
@property (nonatomic, strong) UILabel     *fileNameLabel;

@end

@implementation QYCLA_NBLFileItemCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self initUI];
    }
    
    return self;
}


- (void)setFrame:(CGRect)frame
{
    frame.size.width = [UIScreen mainScreen].bounds.size.width;
    [super setFrame:frame];
}


- (void)initUI
{
    [self.contentView addSubview:self.fileImageView];
    [self.contentView addSubview:self.fileNameLabel];
}


- (UIImageView *)fileImageView
{
    if (!_fileImageView) {
        UIImageView *fileImageView = [[UIImageView alloc] initWithFrame:CGRectMake(12, 0, 40, 40)];
        fileImageView.backgroundColor = [UIColor whiteColor];
        fileImageView.contentMode = UIViewContentModeScaleAspectFit;
        _fileImageView = fileImageView;
    }

    return _fileImageView;
}


- (UILabel *)fileNameLabel
{
    if (!_fileNameLabel) {
        UILabel *fileNameLabel = [[UILabel alloc] initWithFrame:CGRectMake(60, 0, self.contentView.frame.size.width - 60 - 20, 40)];
        fileNameLabel.textColor = [UIColor blackColor];
        fileNameLabel.font = [UIFont systemFontOfSize:15.0f];
        _fileNameLabel = fileNameLabel;
    }
    
    return _fileNameLabel;
}


- (void)updateCellWithFileInfo:(QYCLA_NBLFileInfo *)fileInfo
{
    UIImage *fileImage = nil;
    if (fileInfo.qyParm_isFolder) {
        fileImage = [UIImage imageNamed:kHMD("icon.bundle/folder")];

        self.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    } else {
        fileImage = [QYCLA_NBLFileTypeManager searchFileLogoWithFileType:fileInfo.fileType];
        self.accessoryType = UITableViewCellAccessoryNone;
    }
    self.fileImageView.image = fileImage;
    self.fileNameLabel.text = fileInfo.fileName;
}

@end
