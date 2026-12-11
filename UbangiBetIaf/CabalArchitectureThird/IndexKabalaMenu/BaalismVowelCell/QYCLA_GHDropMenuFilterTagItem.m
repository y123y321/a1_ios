
#import "QYCLA_GHDropMenuFilterTagItem.h"
#import "GHDropMenuModel.h"

@interface QYCLA_GHDropMenuFilterTagItem()
@property (nonatomic , strong) UILabel *title;
@end
@implementation QYCLA_GHDropMenuFilterTagItem

- (void)setQyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel {
    _qyParm_dropMenuModel = qyParm_dropMenuModel;
    self.title.text = qyParm_dropMenuModel.tagName;
    self.title.backgroundColor = qyParm_dropMenuModel.tagSeleted ? kThemeAlphaColor(0.1):kBackgroundColor;
    self.title.textColor = qyParm_dropMenuModel.tagSeleted ?kThemeColor:kTitleColor222;
}
- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self setupUI];
    }
    return self;
}

- (void)layoutSubviews {
    [super layoutSubviews];

}
- (void)setupUI {
    [self addSubview:self.title];
    CGFloat width = self.frame.size.width - kScaleWidth(104);
    CGFloat height = self.frame.size.height - 32;
    
    self.title.frame = CGRectMake(width /2, height/2, kScaleWidth(104) , 32);
    [self.title qyFunc_cornerAllCornersWithCornerRadius:16];
}
- (void)tap:(UITapGestureRecognizer *)gesture {
    if (self.delegate && [self.delegate respondsToSelector:@selector(dropMenuFilterTagItem:qyParm_dropMenuModel:)]) {
        [self.delegate dropMenuFilterTagItem:self qyParm_dropMenuModel:self.qyParm_dropMenuModel];
    }
}

- (UILabel *)title {
    if (_title == nil) {
        _title = [[UILabel alloc]init];
        _title.textAlignment = NSTextAlignmentCenter;
        _title.userInteractionEnabled = YES;
        _title.text = @"1";

        _title.font = kGlobelRegularFont(14);
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(tap:)];
        tap.numberOfTouchesRequired = 1;
        tap.numberOfTapsRequired = 1;
        [_title addGestureRecognizer:tap];
        
    }
    return _title;
}
@end
