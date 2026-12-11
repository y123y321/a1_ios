
#import "QYCLA_XZHeaderTopCell.h"
#import "QYCLA_TagViewModel.h"

@interface QYCLA_XZHeaderTopCell()

@property (strong, nonatomic) UIImageView *qyParm_iconImgView;


@property (strong, nonatomic) UILabel *titleLabel;
@property (strong, nonatomic) UILabel *qyParm_descLab;

@end

@implementation QYCLA_XZHeaderTopCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self == [super initWithFrame:frame]) {
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.contentView.backgroundColor = [UIColor clearColor];
    
    UIView *contentBgView = [[UIView alloc] init];
    contentBgView.backgroundColor = kColor(0xF4F5FA);
    [self.contentView addSubview:contentBgView];
    
    self.qyParm_iconImgView = [[UIImageView alloc] init];
    self.qyParm_iconImgView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:self.qyParm_iconImgView];
    
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.textColor = kTitleColor222;
    self.titleLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:self.titleLabel];
    
    self.qyParm_descLab = [[UILabel alloc] init];
    self.qyParm_descLab.textColor = kTitleColor999;
    self.qyParm_descLab.font = kGlobelRegularFont(10);
    [self.contentView addSubview:self.qyParm_descLab];
    
    [contentBgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView);
    }];
    
    
    [self.qyParm_iconImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(contentBgView);
        make.left.offset(kScaleWidth(8));
        make.width.height.offset(kScaleWidth(42));
    }];
    
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_iconImgView).offset(4);
        make.left.equalTo(self.qyParm_iconImgView.mas_right).offset(8);
        make.right.offset(-5);
    }];
    
    [self.qyParm_descLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(3);
        make.left.equalTo(self.titleLabel);
        make.right.offset(-5);
    }];
    
    
    [contentBgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    [self.qyParm_iconImgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
    
    
}

- (void)setModel:(XZTagModel *)model {
    _model = model;
    [self.qyParm_iconImgView qyFunc_setImageWithUrl:model.short_posts_tag_image];
    self.titleLabel.text = kstrForMat(@"#", model.short_posts_tag_text);

    self.qyParm_descLab.text = [NSString stringWithFormat:@"%@条动态",model.short_posts_num];
    
}



@end
