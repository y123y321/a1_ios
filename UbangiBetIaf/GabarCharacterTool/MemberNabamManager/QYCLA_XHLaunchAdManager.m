
#import "QYCLA_XHLaunchAdManager.h"
#import "QYCLA_XHLaunchAd.h"
#import "UIViewController+Extension.h"
#import "AppDelegate+Root.h"

@interface YZELaunchAdModel : NSObject
@property (nonatomic, copy) NSString *start_ad_id;
@property (nonatomic, copy) NSString *start_ad_name;
@property (nonatomic, copy) NSString *start_ad_source;
@property (nonatomic, copy) NSString *start_ad_source_category;
@property (nonatomic, assign) NSInteger duration;

@property (nonatomic, copy) NSString *start_ad_target_category;

@property (nonatomic, copy) NSString *start_ad_target_info;

@property (nonatomic, copy) NSString *share_flg;

@end

@implementation YZELaunchAdModel

@end


@interface QYCLA_XHLaunchAdManager()<XHLaunchAdDelegate>

@end

@implementation QYCLA_XHLaunchAdManager

+(void)load{
    [self shareManager];
}

+(QYCLA_XHLaunchAdManager *)shareManager{
    static QYCLA_XHLaunchAdManager *instance = nil;
    static dispatch_once_t oneToken;
    dispatch_once(&oneToken,^{
        instance = [[QYCLA_XHLaunchAdManager alloc] init];
    });
    return instance;
}

- (instancetype)init{
    self = [super init];
    if (self) {
        [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidFinishLaunchingNotification object:nil queue:nil usingBlock:^(NSNotification * _Nonnull note) {
            [self setupXHLaunchAd];
        }];
    }
    return self;
}

-(void)setupXHLaunchAd{
    
    [self example03];
    
}




-(void)example03{
    
    [QYCLA_XHLaunchAd setLaunchSourceType:SourceTypeLaunchScreen];
    
    [QYCLA_XHLaunchAd setQyParm_waitDataDuration:2];
    
    


    BOOL isNew = [QYCLA_YZEGlobalTool qyFunc_isNewDevice];
//    if (isNew) {
//        [(AppDelegate *)[UIApplication sharedApplication].delegate qyFunc_initRootControllerNew];
//    }else{
        [(AppDelegate *)[UIApplication sharedApplication].delegate qyFunc_initRootController];
//    }
    
    BOOL first = [[NSUserDefaults standardUserDefaults] boolForKey:kHMD("first_yinsizhengce")];
    if (!first) {
        return;
    }
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("app/basic/startAd") pamameters:@{} qySucHandler:^(id  _Nonnull responseObject) {

        
        NSDictionary *d = [responseObject valueForKey:@"d"];



        
        NSString *device_flg = [d valueForKey:kHMD("new_device_flg")];

//        if ([device_flg isEqualToString:@"Y"] && !isNew) {
//            [(AppDelegate *)[UIApplication sharedApplication].delegate qyFunc_initRootControllerNew];
//        }else
        if (![device_flg isEqualToString:@"Y"] && isNew) {
            [(AppDelegate *)[UIApplication sharedApplication].delegate qyFunc_initRootController];
        }
        
        YZELaunchAdModel *model = [YZELaunchAdModel qyFunc_modelWithJson:d];
        
        if (model.start_ad_id.isNotBlank && ![model.start_ad_id isEqualToString:@"0"]) {



            
            
            if ([model.start_ad_source_category isEqualToString:@"video"]) {

                
                XHLaunchVideoAdConfiguration *videoAdconfiguration = [XHLaunchVideoAdConfiguration new];
                videoAdconfiguration.duration = model.duration;
                videoAdconfiguration.frame = CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width, [UIScreen mainScreen].bounds.size.height);
                
                videoAdconfiguration.qyParm_videoNameOrURLString = model.start_ad_source;
                videoAdconfiguration.muted = NO;
                videoAdconfiguration.videoGravity = AVLayerVideoGravityResizeAspectFill;
                videoAdconfiguration.qyParm_videoCycleOnce = NO;
                videoAdconfiguration.qyParm_openModel = model;
                videoAdconfiguration.showFinishAnimate =ShowFinishAnimateFadein;
                videoAdconfiguration.showFinishAnimateTime = 0.8;
                videoAdconfiguration.showEnterForeground = NO;
                videoAdconfiguration.qyParm_skipButtonType = SkipTypeRoundProgressTime;
                if([QYCLA_XHLaunchAd checkVideoInCacheWithURL:[NSURL URLWithString:model.start_ad_source]]){
                    videoAdconfiguration.qyParm_subViews = [self launchAdSubViews_alreadyView];
                    
                }
                
                [QYCLA_XHLaunchAd videoAdWithVideoAdConfiguration:videoAdconfiguration delegate:self];
                
            } else {
                
                XHLaunchImageAdConfiguration *imageAdconfiguration = [XHLaunchImageAdConfiguration new];
                imageAdconfiguration.duration = model.duration;
                imageAdconfiguration.frame = CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width, [UIScreen mainScreen].bounds.size.height);
                imageAdconfiguration.imageNameOrURLString = model.start_ad_source;
                imageAdconfiguration.qyParm_GIFImageCycleOnce = NO;
                imageAdconfiguration.imageOption = XHLaunchAdImageDefault;
                imageAdconfiguration.contentMode = UIViewContentModeScaleAspectFill;
                imageAdconfiguration.qyParm_openModel = model;
                imageAdconfiguration.showFinishAnimate =ShowFinishAnimateLite;
                imageAdconfiguration.showFinishAnimateTime = 0.8;
                imageAdconfiguration.qyParm_skipButtonType = SkipTypeRoundProgressTime;
                imageAdconfiguration.showEnterForeground = NO;
                
                if([QYCLA_XHLaunchAd checkImageInCacheWithURL:[NSURL URLWithString:model.start_ad_source]]){
                    imageAdconfiguration.qyParm_subViews = [self launchAdSubViews_alreadyView];
                    
                }
                [QYCLA_XHLaunchAd imageAdWithImageAdConfiguration:imageAdconfiguration delegate:self];
                
                
            }
        }
 
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
   
}

-(NSArray<UIView *> *)launchAdSubViews_alreadyView{
    
    CGFloat y = XH_FULLSCREEN ? 46:22;
    UILabel *label = [[UILabel alloc] initWithFrame:CGRectMake([UIScreen mainScreen].bounds.size.width-140, y, 60, 30)];
    label.text  = @"已预载";
    label.font = [UIFont systemFontOfSize:12];
    label.textColor = [UIColor whiteColor];
    label.textAlignment = NSTextAlignmentCenter;
    label.layer.cornerRadius = 5.0;
    label.layer.masksToBounds = YES;
    label.backgroundColor = [UIColor colorWithRed:0 green:0 blue:0 alpha:0.5];
    return [NSArray arrayWithObject:label];
    
}




-(void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd qyParm_customSkipView:(UIView *)qyParm_customSkipView duration:(NSInteger)duration{
    UIButton *button = (UIButton *)qyParm_customSkipView;
    [button setTitle:[NSString stringWithFormat:@"自定义%lds",duration] forState:UIControlStateNormal];
}




-(void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd clickAndOpenModel:(id)qyParm_openModel clickPoint:(CGPoint)qyParm_clickPoint{
    kLog(@"广告点击事件");
    YZELaunchAdModel *model = qyParm_openModel;

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        if (![model.start_ad_target_info  isEqualToString: @""]) {



            if ([model.start_ad_target_category isEqualToString:kHMD("externally")]) {

                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] qyFunc_gotoTargetWithTargetType:YZEAppTargetStartAd targetUrl:model.start_ad_target_info targetID:model.start_ad_id shareFlg:model.share_flg webCategory:YZEWebStartAd];
            }else if ([model.start_ad_target_category isEqualToString:kHMD("room")]){


                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] qyFunc_gotoTargetWithTargetType:YZEAppTargetRoom targetUrl:model.start_ad_target_info targetID:model.start_ad_id shareFlg:@"" webCategory:nil];



            }
        }
    });
    
    
    


     if(qyParm_openModel==nil) return;


}




-(void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd imageDownLoadFinish:(UIImage *)image imageData:(NSData *)imageData{
    
    kLog(@"图片下载完成/或本地图片读取完成回调");
}




-(void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd videoDownLoadFinish:(NSURL *)pathURL{
    
    kLog(@"video下载/加载完成 path = %@",pathURL.absoluteString);
}




-(void)xhLaunchAd:(QYCLA_XHLaunchAd *)launchAd videoDownLoadProgress:(float)progress total:(unsigned long long)total current:(unsigned long long)current{
    
    kLog(@"总小=%lld,已大小=%lld,进度=%f",total,current,progress);
}




-(void)xhLaunchAdShowFinish:(QYCLA_XHLaunchAd *)launchAd{
    
    kLog(@"广告显示完成");
}





@end
