
#import "QYCLA_MyMountsDecorationHeaderView.h"
#import <SVGAParser.h>
#import <SVGAPlayer.h>
@interface QYCLA_MyMountsDecorationHeaderView ()
@property (nonatomic, weak) SVGAPlayer *player;
@property (nonatomic, strong) SVGAParser *qyParm_parser;
@property (nonatomic, weak) QYCLA_BUserBoxImageView *qyParm_decorationImageView;
@end

@implementation QYCLA_MyMountsDecorationHeaderView

- (void)qyFunc_setUpView {
    [super qyFunc_setUpView];
    
    [self qyFunc_setTitle:@"我的座驾"];
    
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
}

- (void)qyFunc_setViewDataWithModel:(QYCLA_MyDecorationBaseModel *)model {
    [super qyFunc_setViewDataWithModel:model];
   
      if (model.ornament_id.isNotBlank && ![model.ornament_id isEqualToString:@"0"]) {




          
          if ([model.ornament_source hasSuffix:@"svga"]) {

              self.qyParm_decorationImageView.hidden = YES;
              self.player.hidden = NO;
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
              self.qyParm_decorationImageView.hidden = NO;
              [self.qyParm_decorationImageView qyFunc_setImageWithUrl:model.ornament_source];
          }
          
      } else {
          self.player.hidden = YES;
          self.qyParm_decorationImageView.hidden = YES;
      }
}


- (void)layoutSubviews {
    [super layoutSubviews];
    
    self.player.frame = self.containerView.bounds;
  
    self.qyParm_decorationImageView.frame = self.containerView.bounds;
   
}

@end
