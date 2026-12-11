
#import "QYCLA_NBLFileOperationItemCell.h"

@interface QYCLA_NBLFileOperationItemCell()

@property (nonatomic, strong) UIImageView *qyParm_operationImageView;
@property (nonatomic, strong) UILabel     *qyParm_operationNameLabel;

@end

@implementation QYCLA_NBLFileOperationItemCell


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
    [self.contentView addSubview:self.qyParm_operationImageView];
    [self.contentView addSubview:self.qyParm_operationNameLabel];
    self.separatorInset = UIEdgeInsetsMake(0, 0, 0, 0);
}


- (UIImageView *)qyParm_operationImageView
{
    if (!_qyParm_operationImageView) {
        UIImageView *qyParm_operationImageView = [[UIImageView alloc] initWithFrame:CGRectMake(10, 8, 15, 15)];
        qyParm_operationImageView.backgroundColor = [UIColor whiteColor];
        qyParm_operationImageView.contentMode = UIViewContentModeScaleAspectFit;
        _qyParm_operationImageView = qyParm_operationImageView;
    }
    
    return _qyParm_operationImageView;
}


- (UILabel *)qyParm_operationNameLabel
{
    if (!_qyParm_operationNameLabel) {
        UILabel *qyParm_operationNameLabel = [[UILabel alloc] initWithFrame:CGRectMake(35, 0, self.contentView.frame.size.width - 35 - 10, 30)];
        qyParm_operationNameLabel.textColor = [UIColor blackColor];
        qyParm_operationNameLabel.font = [UIFont systemFontOfSize:15.0f];
        _qyParm_operationNameLabel = qyParm_operationNameLabel;
    }
    
    return _qyParm_operationNameLabel;
}


- (void)updateCellWithOperationInfo:(QYCLA_NBLFileOperationInfo *)operationInfo
{
    self.qyParm_operationImageView.image = operationInfo.qyParm_operationIcon;
    self.qyParm_operationNameLabel.text = operationInfo.qyParm_operationName;
}

@end
