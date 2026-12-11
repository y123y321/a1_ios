
#import "QYCLA_BaseGiftRecieveUserView.h"

@interface QYCLA_BaseGiftRecieveUserView ()
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) QYCLA_BUserImageView *qyParm_avatarImageView;
@property (nonatomic, weak) UILabel *qyParm_nicknameLabel;
@end

@implementation QYCLA_BaseGiftRecieveUserView

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        
        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.text = @"送给";
        titleLabel.font = kGlobelRegularFont(12);
        titleLabel.textColor = kColor(0xffffff);
        [self addSubview:titleLabel];
        self.titleLabel = titleLabel;
        
        QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
        qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
        [self addSubview:qyParm_avatarImageView];
        self.qyParm_avatarImageView = qyParm_avatarImageView;
        
        UILabel *qyParm_nicknameLabel = [[UILabel alloc] init];
        qyParm_nicknameLabel.font = kGlobelRegularFont(12);
        qyParm_nicknameLabel.textColor = kColor(0xffffff);
        [self addSubview:qyParm_nicknameLabel];
        self.qyParm_nicknameLabel = qyParm_nicknameLabel;
        
        
        CALayer *qyParm_lineLayer = [CALayer layer];
        qyParm_lineLayer.backgroundColor = kTitleColor999.CGColor;
        [self.layer addSublayer:qyParm_lineLayer];
        self.qyParm_lineLayer = qyParm_lineLayer;
    }
    
    return self;
}

- (void)qyFunc_recieveUserWithUser_avatar:(NSString *)user_avatar user_nickname:(NSString *)user_nickname {
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:user_avatar];
    
    self.qyParm_nicknameLabel.text = user_nickname;
    
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat titleLabelX = kScaleWidth(15);
    CGFloat titleLabelY = 0;
    CGFloat titleLabelW = [self.titleLabel.text qyFunc_sizeWithFont:self.titleLabel.font].width;
    CGFloat titleLabelH = self.height - titleLabelY * 2;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
 
    
    CGFloat avatarImageViewW = kScaleWidth(40);
    CGFloat avatarImageViewH = kScaleWidth(40);
    CGFloat avatarImageViewX = self.titleLabel.right + kScaleWidth(5);
    CGFloat avatarImageViewY = (self.height - avatarImageViewH) * 0.5;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    CGFloat nicknameLabelX = self.qyParm_avatarImageView.right + kScaleWidth(5);
    CGFloat nicknameLabelY = titleLabelY;
    CGFloat nicknameLabelW = self.width - nicknameLabelX - titleLabelX;
    CGFloat nicknameLabelH = titleLabelH;
    self.qyParm_nicknameLabel.frame = CGRectMake(nicknameLabelX, nicknameLabelY, nicknameLabelW, nicknameLabelH);
   
    CGFloat lineLayerH = 0.25;
    CGFloat lineLayerX = 0;
    CGFloat lineLayerY = self.height - lineLayerH;
    CGFloat lineLayerW = self.width - lineLayerX * 2;
    self.qyParm_lineLayer.frame = CGRectMake(lineLayerX, lineLayerY, lineLayerW, lineLayerH);
}

@end
