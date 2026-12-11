
#import "QYCLA_GHDropMenuFilterSectionHeader.h"
#import "GHDropMenuModel.h"
#import "NSString+NewTT_Size.h"

@interface QYCLA_GHDropMenuFilterSectionHeader()

@property (nonatomic , strong) UILabel *title;
@property (nonatomic , strong) UILabel *qyParm_details;
@property (nonatomic , strong) UIImageView *imageView;

@end

@implementation QYCLA_GHDropMenuFilterSectionHeader

- (void)setQyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel {
    _qyParm_dropMenuModel = qyParm_dropMenuModel;
    self.title.text = qyParm_dropMenuModel.sectionHeaderTitle;
    self.qyParm_details.text = qyParm_dropMenuModel.sectionHeaderDetails.length?qyParm_dropMenuModel.sectionHeaderDetails:@"全部";
    self.imageView.highlighted = qyParm_dropMenuModel.sectionSeleted ? YES:NO;
    self.qyParm_details.hidden = (qyParm_dropMenuModel.filterCellType == GHDropMenuFilterCellTypeInput  ||
                           qyParm_dropMenuModel.filterCellType == GHDropMenuFilterCellTypeSingleInput ||
                             qyParm_dropMenuModel.filterCellType == GHDropMenuFilterCellTypeTimeChose )? YES:NO;
    self.qyParm_details.hidden = true;
    self.imageView.hidden = self.qyParm_details.hidden ;
    CGSize qyParm_titleSize = [self.title.text sizeWithFont:self.title.font maxSize:CGSizeMake(MAXFLOAT, self.frame.size.height)];
    self.title.frame = CGRectMake(10, 0, qyParm_titleSize.width, self.frame.size.height);
}

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self setupUI];
        [self configuration];
    }
    return self;
}
- (void)configuration {
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(tap:)];
    tap.numberOfTouchesRequired = 1;
    tap.numberOfTapsRequired = 1;
    [self addGestureRecognizer:tap];
}
- (void)tap:(UITapGestureRecognizer *)gesture {
    if (self.delegate && [self.delegate respondsToSelector:@selector(dropMenuFilterSectionHeader:qyParm_dropMenuModel:)]) {
        [self.delegate dropMenuFilterSectionHeader:self qyParm_dropMenuModel:self.qyParm_dropMenuModel];
    }
}
- (void)setupUI {
    [self addSubview:self.title];
    [self addSubview:self.qyParm_details];
    [self addSubview:self.imageView];
    
}
- (void)layoutSubviews {
    [super layoutSubviews];
    CGSize qyParm_titleSize = [self.title.text sizeWithFont:self.title.font maxSize:CGSizeMake(MAXFLOAT, self.frame.size.height)];
    CGSize detailsSize = [self.qyParm_details.text sizeWithFont:[UIFont boldSystemFontOfSize:11] maxSize:CGSizeMake(MAXFLOAT, self.frame.size.height)];
    
    self.title.frame = CGRectMake(10, 0, qyParm_titleSize.width, self.frame.size.height);
    self.imageView.frame = CGRectMake(self.frame.size.width - 10 - 10, (self.frame.size.height - 5 ) * 0.5, 10, 5);
    
    self.qyParm_details.frame = CGRectMake(self.frame.size.width - 10 - 15 - (self.frame.size.width - 10 - 15 - detailsSize.width), 0,self.frame.size.width - 10 - 15 - detailsSize.width, self.frame.size.height);
}
- (UIImageView *)imageView {
    if (_imageView == nil) {
        _imageView = [[UIImageView alloc]init];
        _imageView.image = [UIImage imageNamed:kHMD("expand_down")];

        _imageView.highlightedImage = [UIImage imageNamed:kHMD("expand_up")];

    }
    return _imageView;
}
- (UILabel *)qyParm_details {
    if (_qyParm_details == nil) {
        _qyParm_details = [[UILabel alloc]init];
        _qyParm_details.textAlignment = NSTextAlignmentRight;
        _qyParm_details.userInteractionEnabled = YES;
        _qyParm_details.font = [UIFont boldSystemFontOfSize:11];
        _qyParm_details.textColor = [UIColor orangeColor];
        _qyParm_details.text = @"全部";
    }
    return _qyParm_details;
}
- (UILabel *)title {
    if (_title == nil) {
        _title = [[UILabel alloc]init];
        _title.textAlignment = NSTextAlignmentLeft;
        _title.userInteractionEnabled = YES;
        _title.font = kGlobelMediumFont(14);
        _title.textColor = kTitleColor222;
    }
    return _title;
}
@end
