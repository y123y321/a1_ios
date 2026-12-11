
#import "QYCLA_GHDropMenuTitleItem.h"
#import "GHDropMenuModel.h"
#import "UILabel+NewTT_GHome.h"
#import "WHC_AutoLayout.h"

@interface QYCLA_GHDropMenuTitleItem()
@property (nonatomic , strong) UILabel *label;
@property (nonatomic , strong) UIImageView *rightImg;
@end
@implementation QYCLA_GHDropMenuTitleItem

- (void)setQyParm_dropMenuModel:(GHDropMenuModel *)qyParm_dropMenuModel {
    _qyParm_dropMenuModel = qyParm_dropMenuModel;
    self.label.text = qyParm_dropMenuModel.title;
    if (qyParm_dropMenuModel.titleSeleted) {
        self.label.textColor = qyParm_dropMenuModel.titleSeletedColor;
        UIImage *image = [UIImage imageNamed:qyParm_dropMenuModel.titleSeletedImageName];

        [self.rightImg setImage:image];

    } else {
        self.label.textColor = qyParm_dropMenuModel.titleNormalColor;
        UIImage *image = [UIImage imageNamed:qyParm_dropMenuModel.titleNormalImageName];

        [self.rightImg setImage:image];
    }
}
- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self setupUI];
        [self configuration];
        self.backgroundColor = [UIColor whiteColor];
    }
    return self;
}

- (instancetype)init {
    if (self == [super init]) {
        [self setupUI];
        [self configuration];
    }
    return self;
}
- (void)configuration {
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(tap:)];    
    [self addGestureRecognizer:tap];
}
- (void)tap:(UITapGestureRecognizer *)gesture {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(dropMenuTitleItem:qyParm_dropMenuModel:)]) {
        [self.delegate dropMenuTitleItem:self qyParm_dropMenuModel:self.qyParm_dropMenuModel];
    }
}
- (void)setupUI {
    [self.contentView addSubview:self.label];
    self.label.whc_Center(-5, 0);
    UIImageView *img = [UIImageView new];
    self.rightImg = img;
    [self.contentView addSubview:img];
    img.whc_LeftSpaceToView(3, self.label).whc_CenterYToView(0, self.label).whc_Size(kScaleWidth(12), kScaleWidth(12));
}
- (UILabel *)label {
    if (_label == nil) {
        _label = [[UILabel alloc]init];
        _label.textColor = kTitleColor222;
        _label.frame = CGRectMake(10, 0, 60, 44);
        _label.textAlignment = NSTextAlignmentCenter;
        _label.font = kGlobelRegularFont(12);
        _label.numberOfLines = 1;
        _label.lineBreakMode = NSLineBreakByTruncatingHead;  
    }
    return _label;
}

@end
