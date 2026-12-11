
#import "QYCLA_MountsPreviewBaseView.h"
#import <SVGAParser.h>
#import <SVGAPlayer.h>
@interface QYCLA_MountsPreviewBaseView ()
@property (nonatomic, weak) SVGAPlayer *player;
@property (nonatomic, strong) SVGAParser *qyParm_parser;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_decorationImageView;
@end

@implementation QYCLA_MountsPreviewBaseView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    
    QYCLA_BUserBoxImageView *qyParm_decorationImageView = [[QYCLA_BUserBoxImageView alloc] init];
    qyParm_decorationImageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.containerView addSubview:qyParm_decorationImageView];
    self.qyParm_decorationImageView = qyParm_decorationImageView;
    
     SVGAParser *qyParm_parser = [[SVGAParser alloc] init];
    self.qyParm_parser = qyParm_parser;
         
     SVGAPlayer *player = [[SVGAPlayer alloc] init];
     player.userInteractionEnabled = NO;
       player.contentMode = UIViewContentModeScaleAspectFit;
     player.loops = MAXFLOAT;
     player.clearsAfterStop = YES;
     [self.containerView addSubview:player];
     self.player = player;
    [self bringSubviewToFront:self.qyParm_previewLabel];
}

- (void)qyFunc_previewWithModel:(QYCLA_DecorationBaseModel *)model {
    [super qyFunc_previewWithModel:model];
   
    
    
    if ([model.ornament_source hasSuffix:@"svga"]) {

        self.qyParm_decorationImageView.hidden = YES;
        kWeakObj(self);
        [self.qyParm_parser parseWithURL:[NSURL URLWithString:model.ornament_source] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
            
            kStrongObj(self);
            if (videoItem != nil) {
        
                self.player.videoItem = videoItem;
                [self.player startAnimation];
                
                NSString *imgKey = @"";




                            NSString *index = @"0";




                            if ([model.ornament_name containsString:@"骑士"]) {
                                imgKey = kHMD("psd_1248");

                                index = @"1";




                            } else if ([model.ornament_name containsString:@"男爵"]) {
                                imgKey = kHMD("psd_17");

                                index = @"2";




                            } else if ([model.ornament_name containsString:@"子爵"]) {
                                imgKey = kHMD("psd_1319");

                                index = @"3";




                            } else if ([model.ornament_name containsString:@"伯爵"]) {
                                imgKey = kHMD("psd_1602");

                                index = @"4";




                            } else if ([model.ornament_name containsString:@"侯爵"]) {
                                imgKey = kHMD("psd_1857");

                                index = @"5";




                            } else if ([model.ornament_name containsString:@"公爵"]) {
                                imgKey = kHMD("psd_2003");

                                index = @"6";




                            } else if ([model.ornament_name containsString:@"君王"]) {
                                imgKey = kHMD("psd_2277");

                                index = @"7";




                            }
                            
                            
                            
                            if (imgKey.isNotBlank) {
                                [self.player setImage:[UIImage new] forKey:imgKey];
                            }
            }
            
        } failureBlock:^(NSError * _Nullable error) {
            
        }];
    } else {
        self.player.hidden = YES;
        [self.qyParm_decorationImageView qyFunc_setImageWithUrl:model.ornament_source];
    }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    CGFloat height = self.containerView.height - self.qyParm_operationButton.height;
    

    CGFloat playerW = self.containerView.width;
    CGFloat playerH = height;
    CGFloat playerX = (self.containerView.width - playerW) * 0.5;
    CGFloat playerY = (height - playerH) * 0.5;
    self.player.frame = CGRectMake(playerX, playerY, playerW, playerH);
    
    self.qyParm_decorationImageView.frame = self.player.frame;
   
}


@end
