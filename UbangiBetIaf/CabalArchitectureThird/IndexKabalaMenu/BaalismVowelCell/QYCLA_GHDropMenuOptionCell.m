
#import "QYCLA_GHDropMenuOptionCell.h"
#import "GHDropMenuModel.h"

@interface QYCLA_GHDropMenuOptionCell()

@property (nonatomic , strong) UILabel *title;
@property (nonatomic , strong) UIView *line;
@property (nonatomic , strong) UIImageView *qyParm_imgView;

@end
@implementation QYCLA_GHDropMenuOptionCell

- (void)setQyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel {
    _qyParm_dropMenuModel = qyParm_dropMenuModel;
    self.title.text = qyParm_dropMenuModel.title;
    self.title.textColor = qyParm_dropMenuModel.cellSeleted ? qyParm_dropMenuModel.optionSeletedColor:qyParm_dropMenuModel.optionNormalColor;
    self.qyParm_imgView.hidden = !qyParm_dropMenuModel.cellSeleted;
}
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        [self setupUI];
    }
    return self;
}
- (void)setupUI {
    [self.contentView addSubview:self.title];
    [self.contentView addSubview:self.qyParm_imgView];
    
}
- (void)layoutSubviews {
    [super layoutSubviews];
    self.qyParm_imgView.frame = CGRectMake(self.frame.size.width - 20 - 15, (self.frame.size.height - 15 ) * 0.5, 15, 15);
    self.title.frame = CGRectMake(20, 0, 300, self.frame.size.height);

}
- (UIImageView *)qyParm_imgView {
    if (_qyParm_imgView == nil) {
        _qyParm_imgView = [[UIImageView alloc]init];
        _qyParm_imgView.hidden = YES;
    }
    return _qyParm_imgView;
}
- (UIView *)line {
    if (_line == nil) {
        _line = [[UIView alloc]init];
        _line.backgroundColor = [UIColor darkGrayColor];
        _line.alpha = .1;
    }
    return _line;
}
- (UILabel *)title {
    if (_title == nil) {
        _title = [[UILabel alloc]init];
        _title.textAlignment = NSTextAlignmentLeft;
        _title.font = kGlobelRegularFont(12);
    }
    return _title;
}


@end
