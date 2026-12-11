
#import "QYCLA_AvatarPreviewBaseView.h"

@interface QYCLA_AvatarPreviewBaseView ()


@end

@implementation QYCLA_AvatarPreviewBaseView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    QYCLA_BUserImageView *qyParm_avatarImageView = [[QYCLA_BUserImageView alloc] init];
    qyParm_avatarImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.containerView addSubview:qyParm_avatarImageView];
    self.qyParm_avatarImageView = qyParm_avatarImageView;
       
       
    QYCLA_BUserBoxImageView *qyParm_decorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_decorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.containerView addSubview:qyParm_decorationImageView];
    self.qyParm_decorationImageView = qyParm_decorationImageView;
    
}

- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model {
    [super qyFunc_previewWithModel:model];
    
    [self.qyParm_avatarImageView qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
    
  
    [self.qyParm_decorationImageView qyFunc_setImageWithUrl:model.ornament_source];

}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat height = self.containerView.height - self.qyParm_operationButton.height;
    
    CGFloat avatarImageViewW = kScaleWidth(110);
    CGFloat avatarImageViewH = kScaleWidth(110);
    CGFloat avatarImageViewX = (self.containerView.width - avatarImageViewH) * 0.5;;
    CGFloat avatarImageViewY = (height - avatarImageViewH) * 0.5;;
    self.qyParm_avatarImageView.frame = CGRectMake(avatarImageViewX, avatarImageViewY, avatarImageViewW, avatarImageViewH);
    [self.qyParm_avatarImageView qyFunc_cornerAllCornersWithCornerRadius:avatarImageViewH * 0.5];
    
    CGFloat scale = [QYCLA_UserDefaults qyFunc_getConfigModel].decorationAndAvatarScale;
    
    
    CGFloat playerW = avatarImageViewW * scale;
    CGFloat playerH = avatarImageViewH * scale;
    CGFloat playerX = (self.containerView.width - playerW) * 0.5;
    CGFloat playerY = (height - playerH) * 0.5;
    self.qyParm_decorationImageView.frame = CGRectMake(playerX, playerY, playerW, playerH);
   
}

@end
