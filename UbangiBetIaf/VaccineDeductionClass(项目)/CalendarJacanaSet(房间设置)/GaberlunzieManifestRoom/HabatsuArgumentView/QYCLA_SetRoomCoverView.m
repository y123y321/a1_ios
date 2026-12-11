
#import "QYCLA_SetRoomCoverView.h"
#import "QYCLA_SetRoomController.h"

@interface QYCLA_SetRoomCoverView ()

@property (nonatomic, weak) UIImageView *qyParm_coverImageView;
@property (nonatomic, weak) UIView *qyParm_maskView;
@property (nonatomic, weak) UILabel *qyParm_statusLabel;

@end

@implementation QYCLA_SetRoomCoverView



- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    self.titleLabel.text = @"房间封面";
  
    
    UIImageView *qyParm_coverImageView = [[UIImageView alloc] init];
    qyParm_coverImageView.userInteractionEnabled = YES;
    [qyParm_coverImageView addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_changeCover)]];
    qyParm_coverImageView.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:qyParm_coverImageView];
    self.qyParm_coverImageView = qyParm_coverImageView;
    
    UIView *qyParm_maskView = [[UIView alloc] init];
    [qyParm_coverImageView addSubview:qyParm_maskView];
    self.qyParm_maskView = qyParm_maskView;
    
    UILabel *qyParm_statusLabel = [[UILabel alloc] init];
    qyParm_statusLabel.textAlignment = NSTextAlignmentCenter;
    qyParm_statusLabel.font = kGlobelRegularFont(10);
    qyParm_statusLabel.textColor = kColor(0xffffff);
    [qyParm_coverImageView addSubview:qyParm_statusLabel];
    self.qyParm_statusLabel = qyParm_statusLabel;
    
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_RoomSettingModel *)model {
    
    
    
    if ([model.room_cover_check_status isEqualToString:@"Y"]) {
        [self.qyParm_coverImageView qyFunc_setImageWithUrl:model.room_cover];
        self.qyParm_statusLabel.hidden = self.qyParm_maskView.hidden = YES;
    } else {
        [self.qyParm_coverImageView qyFunc_setImageWithUrl:model.room_cover_check_image];
        
        self.qyParm_statusLabel.hidden = self.qyParm_maskView.hidden = NO;
        
        if ([model.room_cover_check_status isEqualToString:@"C"]) {




            self.qyParm_maskView.backgroundColor = kRGBColor(0x3EDEFE, 0.5);
            self.qyParm_statusLabel.backgroundColor = kColor(0x3EDEFE);
            self.qyParm_statusLabel.text = @"审核中";
        } else {
            self.qyParm_maskView.backgroundColor = kRGBColor(0xFF7878, 0.5);
            self.qyParm_statusLabel.backgroundColor = kColor(0xFF7878);
            self.qyParm_statusLabel.text = @"审核失败";
        }
    }
    
}

- (void)qyFunc_changeCover {
    
    
    UIViewController *vc = [self getCurrentViewController];
    
    if ([vc isKindOfClass:[QYCLA_SetRoomController class]]) {
        QYCLA_SetRoomController *setRoom = (QYCLA_SetRoomController *)vc;
        
        kWeakObj(self);
        
        CGFloat cropW = kWidth;
        CGFloat cropY = (kHeight - cropW) * 0.5;
        setRoom.cropRect = CGRectMake(0, cropY, cropW, cropW);

        [setRoom qyFunc_showImagePickerControllerWithSuccessHandler:^(NSString * _Nonnull url, CGFloat imageWidth, CGFloat imageHeight) {
            
            kStrongObj(self);
            
            [self.qyParm_coverImageView qyFunc_setImageWithUrl:url];
            
            self.qyParm_statusLabel.hidden = self.qyParm_maskView.hidden = YES;
          
            if (self.delegate && [self.delegate respondsToSelector:@selector(qyFunc_roomCoverWithCover:)]) {
                [self.delegate qyFunc_roomCoverWithCover:url];
            }
        }];
    }

}

- (void)layoutSubviews {
    [super layoutSubviews];
 
    CGFloat coverImageViewW = kScaleWidth(80);
    CGFloat coverImageViewH = kScaleWidth(80);
    CGFloat coverImageViewX = self.titleLabel.right;
    CGFloat coverImageViewY = (self.height - coverImageViewH) * 0.5;
    self.qyParm_coverImageView.frame = CGRectMake(coverImageViewX, coverImageViewY, coverImageViewW, coverImageViewH);
    [self.qyParm_coverImageView qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(5)];
 
    self.qyParm_maskView.frame = self.qyParm_coverImageView.bounds;
    
    CGFloat statusLabelH = kScaleWidth(20);
    CGFloat statusLabelX = 0;
    CGFloat statusLabelY = coverImageViewH - statusLabelH;
    CGFloat statusLabelW = coverImageViewW;
    self.qyParm_statusLabel.frame = CGRectMake(statusLabelX, statusLabelY, statusLabelW, statusLabelH);
    
    
}

@end
