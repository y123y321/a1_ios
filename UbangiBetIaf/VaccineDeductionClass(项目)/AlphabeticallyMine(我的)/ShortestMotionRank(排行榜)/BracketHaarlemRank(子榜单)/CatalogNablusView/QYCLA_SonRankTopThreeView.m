
#import "QYCLA_SonRankTopThreeView.h"

@interface QYCLA_SonRankTopThreeView ()



@end
@implementation QYCLA_SonRankTopThreeView

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
    }
    return self;
}

- (void)qyFunc_setUpView {
    
    UIImageView *qyParm_rankImageView = [[UIImageView alloc] init];
    [self addSubview:qyParm_rankImageView];
    self.qyParm_rankImageView = qyParm_rankImageView;
    
    UIImageView *qyParm_avatarImageView = [[UIImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    qyParm_avatarImageView.userInteractionEnabled = YES;
    [qyParm_avatarImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_tapAvatar)]];
    [self addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
    
    
    UIImageView *topAvatarImg = [[UIImageView alloc] init];
    [self addSubview:topAvatarImg];
    self.qyParm_topAvatarImageView = topAvatarImg;
    
    UIImageView *numImg = [[UIImageView alloc] init];
    [self addSubview:numImg];
    self.qyParm_numImageView = numImg;
    
    
    UILabel *qyParm_nickNameLabel = [[UILabel alloc] init];
    qyParm_nickNameLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_nickNameLabel.font = kGlobelSemiboldFont(14);
    qyParm_nickNameLabel.textColor = kColor(0xffffff);
    [self addSubview:qyParm_nickNameLabel];
    self.qyParm_nickNameLabel = qyParm_nickNameLabel;
    
    UIImageView *qyParm_typeImageView = [[UIImageView alloc] init];
    [self addSubview:qyParm_typeImageView];
    self.qyParm_typeImageView = qyParm_typeImageView;
    
    UILabel *qyParm_rankLabel = [[UILabel alloc] init];
    qyParm_rankLabel.textColor = kColor(0xffffff);
    qyParm_rankLabel.font = kGlobelMediumFont(11);
    [self addSubview:qyParm_rankLabel];
    self.qyParm_rankLabel = qyParm_rankLabel;
    
    
}



- (void)qyFunc_setViewDataWithLayout:(QYCLA_SonRankTopThreeLayout *)layout {
    self.layout = layout;
    
    QYCLA_SonRankModel *qyParm_rankModel = layout.model;
    
    [self.qyParm_avatarImageView qyFunc_setImageUserWithUrl:qyParm_rankModel.user_avatar];
    
    self.qyParm_topAvatarImageView.image = [QYCLA_Image qyFunc_imageNamed:layout.qyParm_topImageName];

    if (qyParm_rankModel.room_id.isNotBlank) {
        self.qyParm_typeImageView.hidden = false;
    }else{
        self.qyParm_typeImageView.hidden = true;
    }
    
    self.qyParm_numImageView.image = [QYCLA_Image qyFunc_imageNamed:layout.qyParm_numImageName];

    self.qyParm_rankImageView.image = [QYCLA_Image qyFunc_imageNamed:layout.qyParm_rankImageName];
    
    self.qyParm_nickNameLabel.text = qyParm_rankModel.user_nickname;
    
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)qyFunc_tapAvatar {
    if ([((QYCLA_SonRankModel *)self.layout.model).user_rank_show_flg isEqualToString:@"N"]) {
        return;
    }
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:((QYCLA_SonRankModel *)self.layout.model).user_id];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.qyParm_avatarImageView.frame = self.layout.qyParm_avatarLayout;
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:self.qyParm_avatarImageView.height * 0.5];
    
    self.qyParm_topAvatarImageView.frame = self.layout.qyParm_topAvatarImageLayout;
    self.qyParm_numImageView.frame = self.layout.qyParm_numImageLayout;

    self.qyParm_rankImageView.frame = self.layout.qyParm_rankImageLayout;
    self.qyParm_nickNameLabel.frame = self.layout.qyParm_nicknameLayout;
    self.qyParm_typeImageView.frame = self.layout.qyParm_typeLayout;
    self.qyParm_rankLabel.frame = self.layout.qyParm_rankLabelLayout;
    if (self.qyParm_typeImageView.hidden) {
        self.qyParm_typeImageView.width = 0;
        self.qyParm_rankLabel.left -= self.layout.qyParm_typeLayout.size.width;
        self.qyParm_rankLabel.width += self.layout.qyParm_typeLayout.size.width;
        self.qyParm_rankLabel.textAlignment = NSTextAlignmentCenter;
    }
}


@end
