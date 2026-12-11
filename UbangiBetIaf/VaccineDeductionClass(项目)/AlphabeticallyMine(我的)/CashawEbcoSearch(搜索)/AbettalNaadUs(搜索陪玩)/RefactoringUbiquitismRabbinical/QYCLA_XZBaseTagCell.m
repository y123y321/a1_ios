
#import "QYCLA_XZBaseTagCell.h"
#import "QYCLA_TagViewModel.h"

@interface QYCLA_XZBaseTagCell ()

@property (strong, nonatomic) UIImageView *qyParm_userImgView;

@property (strong, nonatomic) UILabel *qyParm_xzTextLabel;

@property (strong, nonatomic) UILabel *qyParm_nikeNameLabel;

@property (strong, nonatomic) UILabel *qyParm_skillLabel;

@property (strong, nonatomic) UILabel *qyParm_unitLabel;

@end

@implementation QYCLA_XZBaseTagCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self initUI];
    }
    return self;
}

- (void)initUI {
    
    self.qyParm_userImgView = [[UIImageView alloc] init];
    self.qyParm_userImgView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:self.qyParm_userImgView];
    
    self.qyParm_xzTextLabel = [[UILabel alloc] init];
    self.qyParm_xzTextLabel.textColor = kColor(0xffffff);
    self.qyParm_xzTextLabel.font = kGlobelRegularFont(36);
    self.qyParm_xzTextLabel.alpha = 0;
    [self.qyParm_userImgView addSubview:self.qyParm_xzTextLabel];
    
    self.qyParm_nikeNameLabel = [[UILabel alloc] init];
    self.qyParm_nikeNameLabel.textColor = kColor(0x2b273a);
    self.qyParm_nikeNameLabel.font = kGlobelRegularFont(14);
    [self.contentView addSubview:self.qyParm_nikeNameLabel];
    
    self.qyParm_skillLabel = [[UILabel alloc] init];
    self.qyParm_skillLabel.textColor = kTitleColor999;
    self.qyParm_skillLabel.font = kGlobelRegularFont(12);
    self.qyParm_skillLabel.textAlignment = NSTextAlignmentRight;
    [self.contentView addSubview:self.qyParm_skillLabel];
    
    self.qyParm_unitLabel = [[UILabel alloc] init];
    self.qyParm_unitLabel.textColor = kTitleColor666;
    self.qyParm_unitLabel.font = kGlobelRegularFont(12);
    [self.contentView addSubview:self.qyParm_unitLabel];
    
    float margin = kScaleWidth(15);
    CGSize imgSize = CGSizeMake(kScaleWidth(70), kScaleWidth(70));
    
    [self.qyParm_userImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.contentView);
        make.left.offset(margin);
        make.size.mas_equalTo(imgSize);
    }];
    
    [self.qyParm_nikeNameLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_userImgView).multipliedBy(0.7);
        make.left.equalTo(self.qyParm_userImgView.mas_right).offset(margin);
    }];
    
    [self.qyParm_skillLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(self.qyParm_nikeNameLabel);
        make.right.offset(-margin);
        make.left.equalTo(self.qyParm_nikeNameLabel.mas_right).offset(5);
    }];
    
    [self.qyParm_unitLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.qyParm_nikeNameLabel);
        make.top.equalTo(self.qyParm_nikeNameLabel.mas_bottom).offset(9);
    }];
    
    [self.qyParm_xzTextLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.qyParm_userImgView);
    }];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.qyParm_userImgView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(6)];
    });
}


- (void)setQyParm_tagModel:(XZTagModel *)qyParm_tagModel {
    _qyParm_tagModel = qyParm_tagModel;
    
    if (qyParm_tagModel.short_posts_tag_img.isNotBlank) {
        [self.qyParm_userImgView qyFunc_setImageWithUrl:qyParm_tagModel.short_posts_tag_img];
        self.qyParm_xzTextLabel.alpha = 0;
    } else {
        NSArray *imgs = [QYCLA_YZEGlobalTool getTagBg];
        self.qyParm_userImgView.image = imgs.firstObject;
        self.qyParm_xzTextLabel.text = [qyParm_tagModel.short_posts_tag_text substringWithRange:NSMakeRange(0, 1)];
        self.qyParm_xzTextLabel.alpha = 1;
    }
    self.qyParm_nikeNameLabel.text = qyParm_tagModel.short_posts_tag_text;
    self.qyParm_unitLabel.text = qyParm_tagModel.short_posts_word;
    self.qyParm_skillLabel.text = kstrForMat(qyParm_tagModel.posts_count, @"条动态内容");
}


- (void)qyFunc_serarchStr:(NSString *)searchStr {
    if (!searchStr.isNotBlank) {
        return;
    }
    self.qyParm_nikeNameLabel.attributedText = [QYCLA_YZEGlobalTool qyFunc_stringWithHighLightSubstring:self.qyParm_nikeNameLabel.text substring:searchStr];
}


@end
