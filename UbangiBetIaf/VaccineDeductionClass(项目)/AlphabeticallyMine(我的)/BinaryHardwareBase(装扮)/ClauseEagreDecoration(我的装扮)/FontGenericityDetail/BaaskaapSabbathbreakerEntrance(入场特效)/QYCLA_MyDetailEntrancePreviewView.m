
#import "QYCLA_MyDetailEntrancePreviewView.h"
#import <SVGA.h>



@interface QYCLA_MyDetailEntrancePreviewView ()

@property (nonatomic, strong) SVGAPlayer *player;
@property (nonatomic, strong) SVGAParser *qyParm_parser;

@end

@implementation QYCLA_MyDetailEntrancePreviewView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
    [self.qyParm_operationButton setTitle:@"立即设置" forState:UIControlStateNormal];
    
    
}
- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model{
    [super qyFunc_previewWithModel:model];
    
    
    self.qyParm_decorationImageView.hidden = true;
    self.qyParm_avatarImageView.hidden = true;
    
    if (model.ornament_source.isNotBlank) {
        kWeakObj(self);
        
        if ([model.ornament_source hasSuffix:kHMD("jpg")]) {

            kWeakObj(self);
            [self.qyParm_parser parseWithURL:[NSURL URLWithString:qyParm_MCOSVGA10] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                
                kStrongObj(self);
                if (videoItem != nil) {
                    self.player.videoItem = videoItem;
                    [self.player startAnimation];
                    
                    NSMutableAttributedString *qyParm_nikeName = [[NSMutableAttributedString alloc] init];
                    [qyParm_nikeName yy_appendString:[QYCLA_UserDefaults qyFunc_getUserModel].user_nickname];
                    qyParm_nikeName.yy_font = kGlobelMediumFont(24);
                    qyParm_nikeName.yy_color = kColor(0xffffff);
                    
                    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                        [self.player setAttributedText:qyParm_nikeName forKey:kHMD("psd_45")];

                    });
                    
                }
                
            } failureBlock:^(NSError * _Nonnull error) {
                
            }];
            return;
        }
        
        [self.qyParm_parser parseWithURL:[NSURL URLWithString:model.ornament_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            kStrongObj(self);
            if (videoItem != nil) {
                self.player.videoItem = videoItem;
                [self.player startAnimation];
                
                
                NSMutableAttributedString *qyParm_nikeName = [[NSMutableAttributedString alloc] init];
                [qyParm_nikeName yy_appendString:[QYCLA_UserDefaults qyFunc_getUserModel].user_nickname];
                qyParm_nikeName.yy_font = kGlobelMediumFont(24);
                qyParm_nikeName.yy_color = kColor(0xffffff);
                
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    [self.player setAttributedText:qyParm_nikeName forKey:kHMD("psd_45")];

                });
                
            }
        } failureBlock:^(NSError * _Nullable error) {
        }];
        
        
    }
}

- (void)qyFunc_operation {
    
    NSMutableDictionary *parametes = [NSMutableDictionary dictionary];
    parametes[kHMD("user_entrance_effects")] = self.model.ornament_id;

    
    [QYCLA_CommonRequestManager qyFunc_userEditInfoWithParameters:parametes qySucHandler:^{
        
        [self qyFunc_hideView];
        
        if (self.qyParm_oprationHandler) {
            self.qyParm_oprationHandler();
        }
        
    }];
    
    
    
}

- (void)layoutSubviews{
    [super layoutSubviews];
    
    self.player.frame = CGRectMake(0, (self.containerView.height - 80) * 0.5, self.containerView.width, 80);
}


- (SVGAPlayer *)player {
    
    if (!_player) {
        _player = [[SVGAPlayer alloc]initWithFrame:self.qyParm_decorationImageView.bounds];
        [self.containerView addSubview:_player];
    }
    return _player;
}

- (SVGAParser *)qyParm_parser {
    if (!_qyParm_parser) {
        _qyParm_parser = [[SVGAParser alloc] init];
    }
    return _qyParm_parser;
}


@end
