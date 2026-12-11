
#import "QYCLA_TopicCell.h"
#import "QYCLA_TagViewModel.h"

@interface QYCLA_TopicCell ()

@property (strong, nonatomic) UIImageView *qyParm_iconImgView;


@property (strong, nonatomic) UILabel *titleLabel;
@property (strong, nonatomic) UILabel *qyParm_descLab;

@end


@implementation QYCLA_TopicCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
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
    [contentBgView addSubview:self.qyParm_iconImgView];
    
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.textColor = kTitleColor222;
    self.titleLabel.font = kGlobelRegularFont(14);
    [contentBgView addSubview:self.titleLabel];
    
    self.qyParm_descLab = [[UILabel alloc] init];
    self.qyParm_descLab.textColor = kTitleColor999;
    self.qyParm_descLab.font = kGlobelRegularFont(12);
    [contentBgView addSubview:self.qyParm_descLab];
    
    [contentBgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.offset(kScaleWidth(76));
        make.top.offset(kScaleWidth(8));
        make.left.offset(kMargin16);
        make.right.offset(-kMargin16);
    }];
    
    [self.qyParm_iconImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(contentBgView);
        make.left.offset(kScaleWidth(8));
        make.width.height.offset(kScaleWidth(60));
    }];
    
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_iconImgView).offset(kScaleWidth(8));
        make.left.equalTo(self.qyParm_iconImgView.mas_right).offset(8);
        make.right.offset(-5);
    }];
    
    [self.qyParm_descLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.qyParm_iconImgView).offset(-kScaleWidth(8));
        make.left.equalTo(self.titleLabel);
        make.right.offset(-5);
    }];
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [contentBgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
        [self.qyParm_iconImgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
    });
    
    
}

- (void)setModel:(XZTagModel *)model {
    _model = model;
    [self.qyParm_iconImgView qyFunc_setImageWithUrl:model.short_posts_tag_image];
    self.titleLabel.text = kstrForMat(@"#", model.short_posts_tag_text);



    self.qyParm_descLab.text = [NSString stringWithFormat:@"%@条动态",model.short_posts_num];
    
}



@end

@interface QYCLA_TopicCell2 ()

@property (strong, nonatomic) UIImageView *qyParm_iconImgView;


@property (strong, nonatomic) UILabel *titleLabel;
@property (strong, nonatomic) UILabel *qyParm_descLab;

@end


@implementation QYCLA_TopicCell2

- (instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {

        [self setupView2];
    }
    return self;
}

- (void)setupView2 {
    
    self.contentView.backgroundColor = [UIColor clearColor];
    
    UIView *contentBgView = [[UIView alloc] init];
//    contentBgView.backgroundColor = kColor(0xF4F5FA);
    [self.contentView addSubview:contentBgView];
    
    self.qyParm_iconImgView = [[UIImageView alloc] init];
    self.qyParm_iconImgView.contentMode = UIViewContentModeScaleAspectFill;
    [contentBgView addSubview:self.qyParm_iconImgView];
    
    
    self.titleLabel = [[UILabel alloc] init];
    self.titleLabel.textColor = kTitleColor222;
    self.titleLabel.font = kGlobelRegularFont(14);
    [contentBgView addSubview:self.titleLabel];
    
    self.qyParm_descLab = [[UILabel alloc] init];
    self.qyParm_descLab.textColor = kTitleColor999;
    self.qyParm_descLab.font = kGlobelRegularFont(12);
    [contentBgView addSubview:self.qyParm_descLab];
    
    [contentBgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.mas_equalTo(UIEdgeInsetsZero);
    }];
    
    [self.qyParm_iconImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.equalTo(contentBgView);
        make.width.offset(kScaleWidth(167));
        make.height.offset(kScaleWidth(94));
        make.top.offset(0);
    }];
    
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.qyParm_iconImgView.mas_bottom).offset(kScaleWidth(6));
        make.left.equalTo(self.qyParm_iconImgView);
        make.right.offset(-10);
    }];
    
    [self.qyParm_descLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(kScaleWidth(2));
        make.left.equalTo(self.titleLabel);
        make.right.offset(-10);
    }];
    
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.05 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
//        [contentBgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
        [self.qyParm_iconImgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
    });
    
    
}

- (void)setModel:(XZTagModel *)model {
    _model = model;
    [self.qyParm_iconImgView qyFunc_setImageWithUrl:model.short_posts_tag_image];
    self.titleLabel.text = kstrForMat(@"#", model.short_posts_tag_text);
    self.qyParm_descLab.text = [NSString stringWithFormat:@"%@条动态",model.short_posts_num];
}

@end
