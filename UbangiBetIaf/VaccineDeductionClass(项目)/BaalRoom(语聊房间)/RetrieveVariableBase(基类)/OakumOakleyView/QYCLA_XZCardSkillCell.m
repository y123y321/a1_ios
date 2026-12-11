
#import "QYCLA_XZCardSkillCell.h"

@interface QYCLA_XZCardSkillCell ()

@property (strong, nonatomic) UIImageView *qyParm_skillbgImgView;

@property (strong, nonatomic) UILabel *qyParm_skillInfoLabel;

@property (strong, nonatomic) UIButton *qyParm_tipBtn;

@end

@implementation QYCLA_XZCardSkillCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        
        [self initUI];
        
    }
    return self;
}

- (void)setCellViewData:(NSString *)imgurl showStr:(NSString *)title current:(BOOL)show{
    self.qyParm_skillInfoLabel.text = title;
    self.qyParm_tipBtn.hidden = !show;
    [self.qyParm_skillbgImgView qyFunc_setImageWithUrl:imgurl];
}

- (void)initUI {
    
    self.qyParm_skillbgImgView = [[UIImageView alloc] init];
    [self.contentView addSubview:self.qyParm_skillbgImgView];
    self.qyParm_skillbgImgView.contentMode = UIViewContentModeScaleToFill;
    [self.qyParm_skillbgImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    self.qyParm_skillInfoLabel = [[UILabel alloc] init];
    self.qyParm_skillInfoLabel.font = kGlobelRegularFont(10);
    self.qyParm_skillInfoLabel.numberOfLines = 2;
    self.qyParm_skillInfoLabel.textColor = [UIColor whiteColor];
    [self.contentView addSubview:self.qyParm_skillInfoLabel];
    
    [self.qyParm_skillInfoLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(5);
        make.bottom.right.offset(-5);
    }];
    
    
    self.qyParm_tipBtn = [[UIButton alloc] init];
    self.qyParm_tipBtn.hidden = YES;
    [self.qyParm_tipBtn setBackgroundImage:[QYCLA_Image qyFunc_imageNamed:kHMD("icon_angle")] forState:(UIControlStateNormal)];

    [self.qyParm_tipBtn setTitle:@"当前派单" forState:(UIControlStateNormal)];
    [self.qyParm_tipBtn setTitleColor:[UIColor whiteColor] forState:(UIControlStateNormal)];
    self.qyParm_tipBtn.titleLabel.font = kGlobelRegularFont(10);
    [self.contentView addSubview:self.qyParm_tipBtn];
    
    [self.qyParm_tipBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.equalTo(self.qyParm_skillbgImgView);
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(52), kScaleWidth(14)));
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_skillbgImgView qyFunc_cornerAllCornersWithCornerRadius:6];
    });
    
    
}

@end
