
#import "QYCLA_AnimatedGiftView.h"
#import "QYCLA_CZHFileTool.h"
#import <SVGAParser.h>
#import <SVGAPlayer.h>
#import <SVGAVideoEntity.h>

#import "QYCLA_DownloadGiftTool.h"

#import "UIView+VAP.h"
#import "QGVAPWrapView.h"
#import "QYCLA_DownloadTool.h"
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_VoiceRoomBaseController.h"


@interface QYCLA_AnimatedGiftView ()<SVGAPlayerDelegate,CAAnimationDelegate,HWDMP4PlayDelegate,VAPWrapViewDelegate>

@property (nonatomic, strong) NSMutableArray *animatedArray;
@property (nonatomic, assign) BOOL qyParm_isAnimated;
@property (nonatomic, strong) NSMutableArray *animatedPathArray;
@property (nonatomic, strong) YYAnimatedImageView *animatedImageView;
@property (nonatomic, strong) SVGAParser *qyParm_parser;
@property (nonatomic, strong) SVGAPlayer *player;

@property (nonatomic, strong) NSMutableArray *qyParm_imgLayerArray;
@property (nonatomic, strong) CALayer *qyParm_bgLayer;

@property (nonatomic, strong) QYCLA_BaseGiftDetailModel *qyParm_tempGiftModel;

@property (nonatomic, strong) QGVAPWrapView *vapView;

@end

@implementation QYCLA_AnimatedGiftView

- (void)qyFunc_showAnimatedWithModel:(QYCLA_BaseGiftDetailModel *)model {
    
    [self.animatedArray addObject:model];
    
    [self qyFunc_startAnimation];
}

- (void)qyFunc_startAnimation {
    kLog(@"---需要运动的个数%ld", self.animatedArray.count);
    if (self.qyParm_isAnimated == YES) {
        kLog(@"---进入播放队列")
        return;
    }
    [self qyFunc_showAnimatedView];
}


- (void)qyFunc_showAnimatedView {
    
    if (self.animatedArray.count <= 0) {
        kLog(@"---没有播放礼物")
        return;
    }
    
    QYCLA_BaseGiftDetailModel *qyParm_detailModel = self.animatedArray.firstObject;
    
    if (qyParm_detailModel.gift_mp4_source.isNotBlank) {
        
        if (JPSEInstance.qyParm_suspensionView != nil || ![[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] isKindOfClass:[QYCLA_VoiceRoomBaseController class]]) {
            kLog(@"---暂时无法播放mp4资源")
            return;
        }

        [self qyFunc_playMp4AnimationWithDetailModel:qyParm_detailModel];
    }else if (qyParm_detailModel.isJoinsvga || qyParm_detailModel.isUpgrade) {
        [self qyFunc_playSvgaAnimationWithDetailModel:qyParm_detailModel];
    }else if ([qyParm_detailModel.gift_source hasSuffix:@"svga"]) {
        [self qyFunc_changePlay:qyParm_detailModel];
        [self qyFunc_playSvgaAnimationWithDetailModel:qyParm_detailModel];
    }else if ([qyParm_detailModel.gift_draw_flg isEqualToString:@"Y"]){
        [self qyFunc_playDrawGiftAnimationWithDetailModel:qyParm_detailModel];
    }else {
        [self.animatedArray removeObject:qyParm_detailModel];
        [self qyFunc_showAnimatedView];
        return;
        [self qyFunc_playFrameAnimationWithDetailModel:qyParm_detailModel];
    }
}



#pragma mark - 送礼物 mp4

- (void)qyFunc_playMp4AnimationWithDetailModel:(QYCLA_BaseGiftDetailModel *)qyParm_detailModel {
    
    self.qyParm_isAnimated = YES;
    self.qyParm_tempGiftModel = qyParm_detailModel;

    
    NSString *giftDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGift];
    NSString *giftName = [NSString stringWithFormat:@"/%@%@.%@",qyParm_detailModel.gift_id,qyParm_detailModel.gift_name,qyParm_detailModel.gift_mp4_source.pathExtension];

    NSString *filepath = kstrForMat(giftDirectory, giftName);

    BOOL qyParm_isExist = [[NSFileManager defaultManager]fileExistsAtPath:filepath];
    if (qyParm_isExist) {
    //    NSString *resPath = [NSString stringWithFormat:@"%@/vap.mp4", [[NSBundle mainBundle] resourcePath]];
        //单纯播放的接口
        //        [wrapView playHWDMp4:resPath];
        //指定素材混合模式，重复播放次数，delegate的接口

        //注意若素材不含vapc box，则必须用调用如下接口设置enable才可播放
        //[mp4View enableOldVersion:YES];
        //        [mp4View playHWDMP4:resPath repeatCount:-1 delegate:self];
        

        dispatch_async(dispatch_get_main_queue(), ^{
            switch (qyParm_detailModel.single_duration) {
                case 1:
                case 2:
                case 3:
                case 4:{
                    [self.vapView playHWDMP4:filepath blendMode:qyParm_detailModel.single_duration-1 repeatCount:0 delegate:self];
                }
                    break;
                default:{
                    [self.vapView playHWDMP4:filepath repeatCount:0 delegate:self];
                }
                    break;
            }

//            [self.vapView playHWDMP4:filepath blendMode:QGHWDTextureBlendMode_AlphaBottom repeatCount:0 delegate:self];
//            [self.vapView playHWDMP4:filepath repeatCount:0 delegate:self];
        });
    }else{
        MJWeakSelf
        [QYCLA_DownloadTool qyFunc_downloadWithDownloadString:qyParm_detailModel.gift_mp4_source downloadPath:filepath compleHandler:^(NSURLResponse *response, NSURL *filePath, NSError *error) {
            if (error == nil) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    [weakSelf.vapView playHWDMP4:filepath repeatCount:0 delegate:weakSelf];
                });
            }else{
                [Toast showTipsViewWithString:@"加载失败"];
                [weakSelf.animatedArray removeObject:qyParm_detailModel];
                weakSelf.qyParm_isAnimated = NO;
                [weakSelf qyFunc_showAnimatedView];
            }
        }];

    }
    
    

    
    
//    NSURL *url = [QYCLA_DownloadGiftTool qyFunc_getGiftSVGADataWithGift_id:qyParm_detailModel.gift_id qyParm_gift_name:qyParm_detailModel.gift_name gift_source:qyParm_detailModel.gift_source];

}




#pragma mark - 送礼物 svga
- (void)qyFunc_playSvgaAnimationWithDetailModel:(QYCLA_BaseGiftDetailModel *)qyParm_detailModel {
    self.qyParm_tempGiftModel = qyParm_detailModel;
    self.qyParm_isAnimated = YES;
    kWeakObj(self);

    if (qyParm_detailModel.isJoinsvga || qyParm_detailModel.isUpgrade) {
        [self qyFunc_joinFasnAnim:qyParm_detailModel];
        return;
    }
    
    NSURL *url = [QYCLA_DownloadGiftTool qyFunc_getGiftSVGADataWithGift_id:qyParm_detailModel.gift_id qyParm_gift_name:qyParm_detailModel.gift_name gift_source:qyParm_detailModel.gift_source];
    [self.qyParm_parser parseWithURL:url completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        kStrongObj(self);
        if (videoItem != nil) {
            self.player.videoItem = videoItem;
            [self.player startAnimation];
            [self.animatedArray removeObject:qyParm_detailModel];
        }
    } failureBlock:^(NSError * _Nullable error) {
        self.qyParm_isAnimated = NO;
        [self.animatedArray removeObject:qyParm_detailModel];
        [self qyFunc_showAnimatedView];
    }];
}

- (void)svgaPlayerDidFinishedAnimation:(SVGAPlayer *)player {
    
    if (self.qyParm_tempGiftModel.gift_magical_source.isNotBlank) {
        [[NSNotificationCenter defaultCenter] postNotificationName:kHMD("PlayMagic") object:@{@"data":self.qyParm_tempGiftModel.data}];
    }
    self.qyParm_isAnimated = NO;
    [player stopAnimation];
    [self qyFunc_showAnimatedView];

}


#pragma mark - 填充名字
- (void)qyFunc_changePlay:(QYCLA_BaseGiftDetailModel *)qyParm_detailModel {
    BOOL needChange = false;
    if ([qyParm_detailModel.gift_id isEqualToString:kHMD("711")]) {
        [self.player setImageWithURL:[NSURL URLWithString:qyParm_detailModel.from_user_avatar] forKey:kHMD("anchor_icon")];
        [self.player setAttributedText:[QYCLA_YZEGlobalTool qyFunc_markString:qyParm_detailModel.from_user_name color:kColor(0xFF5C00) font:kGlobelMediumFont(16)] forKey:kHMD("anchor_nickname")];
        [self.player setImageWithURL:[NSURL URLWithString:qyParm_detailModel.to_user_avatar] forKey:kHMD("user_icon")];
        [self.player setAttributedText:[QYCLA_YZEGlobalTool qyFunc_markString:qyParm_detailModel.to_user_name color:kColor(0xFF5C00) font:kGlobelMediumFont(16)] forKey:@"user_nickname"];
    }else if ([qyParm_detailModel.gift_id isEqualToString:kHMD("780")]) {
        [self.player setImageWithURL:[NSURL URLWithString:qyParm_detailModel.from_user_avatar] forKey:kHMD("lift_image")];
        [self.player setImageWithURL:[NSURL URLWithString:qyParm_detailModel.to_user_avatar] forKey:kHMD("right_image")];
    }else{
    #if defined(DEBUG) || defined(_DEBUG)
        if ([qyParm_detailModel.gift_id isEqualToString:kHMD("479")]||[qyParm_detailModel.gift_id isEqualToString:kHMD("482")]||[qyParm_detailModel.gift_id isEqualToString:kHMD("483")]||[qyParm_detailModel.gift_id isEqualToString:kHMD("484")] ) {
            needChange = true;
        }
    #else
        if ([qyParm_detailModel.gift_id isEqualToString:kHMD("474")]||[qyParm_detailModel.gift_id isEqualToString:kHMD("475")]||[qyParm_detailModel.gift_id isEqualToString:kHMD("476")]||[qyParm_detailModel.gift_id isEqualToString:kHMD("477")] ) {
            needChange = true;
        }
    #endif
        if (needChange) {
            [self.player setImageWithURL:[NSURL URLWithString:qyParm_detailModel.from_user_avatar] forKey:kHMD("hong-tou-xiang")];
            [self.player setImageWithURL:[NSURL URLWithString:qyParm_detailModel.to_user_avatar] forKey:kHMD("lan-tou-xiang")];
        }
    }
}


#pragma mark - 粉丝团升级

- (void)qyFunc_joinFasnAnim:(QYCLA_BaseGiftDetailModel *)qyParm_detailModel {
    kWeakObj(self);
    NSString *str = kHMD("fansteam_join");
    if (qyParm_detailModel.isJoinsvga) {
        [self.player setImageWithURL:[NSURL URLWithString:qyParm_detailModel.user_avatar] forKey:kHMD("psd_61")];
        if ([qyParm_detailModel.user_id isEqualToString:[QYCLA_UserDefaults qyFunc_getUserModel].user_id]) {
            [self.player setAttributedText:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"恭喜你成为第%@位成员",qyParm_detailModel.fans_num] color:kColor(0xF7E8BF) font:kGlobelMediumFont(28)] forKey:@"psd_57"];
        }
    }else{
        str = kstrForMat(kHMD("fansteam_up"), qyParm_detailModel.nameplate_level);
        [self.player setImageWithURL:[NSURL URLWithString:qyParm_detailModel.user_avatar] forKey:kHMD("psd_27")];
        [self.player setAttributedText:[QYCLA_YZEGlobalTool qyFunc_markString:qyParm_detailModel.user_nickname color:kWhiteColor font:kGlobelMediumFont(36)] forKey:kHMD("psd_33")];
        [self.player setAttributedText:[QYCLA_YZEGlobalTool qyFunc_markString:[NSString stringWithFormat:@"粉丝团等级已升至%@级",qyParm_detailModel.current_level] color:kWhiteColor font:kGlobelMediumFont(26)] forKey:@"psd_25"];
    }
    
    [self.qyParm_parser parseWithURL:[NSURL URLWithString:[NSString stringWithFormat:@"%@%@.svga",qyParm_MCOSVGABS,str]] completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
        kStrongObj(self);
        if (videoItem != nil) {
            self.player.videoItem = videoItem;
            [self.player startAnimation];
            [self.animatedArray removeObject:qyParm_detailModel];
        }
    } failureBlock:^(NSError * _Nullable error) {
        self.qyParm_isAnimated = NO;
        [self.animatedArray removeObject:qyParm_detailModel];
        [self qyFunc_showAnimatedView];
    }];
}


- (void)qyFunc_playFrameAnimationWithDetailModel:(QYCLA_BaseGiftDetailModel *)qyParm_detailModel {
    return;
    NSString *qyParm_directory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGift];
        NSString *giftPath = [qyParm_directory stringByAppendingPathComponent:[NSString stringWithFormat:@"%@",qyParm_detailModel.gift_id]];
        
        NSArray *array = [[NSFileManager defaultManager] subpathsAtPath:giftPath];

        NSStringCompareOptions comparisonOptions = NSCaseInsensitiveSearch|NSNumericSearch|
        NSWidthInsensitiveSearch|NSForcedOrderingSearch;
        NSComparator sort = ^(NSString *obj1,NSString *obj2){
            NSRange range = NSMakeRange(0,obj1.length);
            return [obj1 compare:obj2 options:comparisonOptions range:range];
        };
        
        NSArray *qyParm_resultArray = [array sortedArrayUsingComparator:sort];
        
        [self.animatedPathArray removeAllObjects];
        
        for (NSString *string in qyParm_resultArray) {
            
            NSString *giftImagePath = [giftPath stringByAppendingPathComponent:string];
            [self.animatedPathArray addObject:giftImagePath];
        }
        
        
        
       UIImage *image = [[YYFrameImage alloc] initWithImagePaths:self.animatedPathArray oneFrameDuration:(qyParm_detailModel.single_duration * 1.0 / 1000) loopCount:1];
        
        UIImage *firstFrame = [UIImage imageWithContentsOfFile:self.animatedPathArray.firstObject];
        
        
        if (!image) {
            
            
            
            [self.animatedArray removeObject:qyParm_detailModel];
            
            [self qyFunc_showAnimatedView];
            
        } else {
            
            kLog(@"---开始播放---image.size=%@----firstFrame.size=%@", NSStringFromCGSize(image.size), NSStringFromCGSize(firstFrame.size));
            
            self.qyParm_isAnimated = YES;
            
            
            CGFloat imageViewW = kWidth;
            CGFloat imageViewH = kWidth * image.size.height / image.size.width;
            CGFloat imageViewX = (kWidth - imageViewW) * 0.5;
            CGFloat imageViewY = (kHeight - imageViewH) * 0.5;
            CGRect imageViewF = CGRectMake(imageViewX, imageViewY, imageViewW, imageViewH);
            
            YYAnimatedImageView *imageView = [[YYAnimatedImageView alloc] initWithImage:image];
            imageView.userInteractionEnabled = false;
            imageView.contentMode = UIViewContentModeScaleAspectFit;
            imageView.frame = imageViewF;
            imageView.autoPlayAnimatedImage = YES;
            [self addSubview:imageView];
            self.animatedImageView = imageView;
            
            kWeakObj(self);
            [self addObserverBlockForKeyPath:kHMD("animatedImageView.currentAnimatedImageIndex") block:^(id  _Nonnull obj, id  _Nullable oldVal, id  _Nullable newVal) {


                kStrongObj(self);
                if ((self.animatedPathArray.count - 1) == [newVal integerValue]) {
                    kLog(@"---播放完成")
                    self.qyParm_isAnimated = NO;

                    [self.animatedArray removeObject:qyParm_detailModel];

                    [self.animatedImageView removeFromSuperview];
                    self.animatedImageView = nil;
                    
                    [self qyFunc_showAnimatedView];

                }
                
            }];
        }
}

#pragma mark - 绘画礼物
- (void)qyFunc_playDrawGiftAnimationWithDetailModel:(QYCLA_BaseGiftDetailModel *)qyParm_detailModel {
    [self.layer addSublayer:self.qyParm_bgLayer];

    NSMutableArray *arr2 = [qyParm_detailModel.pointArr mutableCopy];
    
    GiftCoordinateModel *firstModel = arr2[0];
    
    NSMutableArray *arr = [NSMutableArray array];
    for (GiftCoordinateModel *model in arr2) {

        CGPoint point = CGPointMake(model.x/firstModel.w * kWidth, model.y/firstModel.h * kHeight);
        
        GiftCoordinateModel *mode2 = [GiftCoordinateModel new];
        mode2.point = point;
        
        if (arr.count == 0) {
            GiftCoordinateModel *mode1 = [GiftCoordinateModel new];
            mode1.giftDetailModel = model.model;
            [mode1.pointArr addObject:mode2];
            [arr addObject:mode1];
            continue;
        }
        GiftCoordinateModel *mode1 = [arr lastObject];
        if (mode1.giftDetailModel.gift_id == model.model.gift_id) {
            [mode1.pointArr addObject:mode2];
        }else{
            GiftCoordinateModel *mode1 = [GiftCoordinateModel new];
            mode1.giftDetailModel = model.model;
            [mode1.pointArr addObject:mode2];
            [arr addObject:mode1];
        }
    }
    dispatch_group_t group = dispatch_group_create();

    NSString *giftIconDirectory = [QYCLA_CZHFileTool qyFunc_getDirectoryWithFileType:CZHFileToolTypeGiftIcon];
    NSMutableArray <UIImage *> *qyParm_imgArr = [NSMutableArray array];
    for (GiftCoordinateModel *model in arr) {
        dispatch_group_enter(group);
        dispatch_group_async(group, dispatch_get_global_queue(0, 0), ^{
            [UIImage imageGetByGiftUrl:model.giftDetailModel.gift_id qyParm_gift_name:model.giftDetailModel.gift_name qyParm_gift_logo:model.giftDetailModel.gift_logo returnImgBlock:^(UIImage * _Nonnull img) {
                [qyParm_imgArr addObject:img];
                dispatch_group_leave(group);
            }];
        });

    }
    dispatch_group_notify(group, dispatch_get_main_queue(), ^{
        NSMutableArray <CALayer*> *layerArr = [NSMutableArray array];
        
        [arr enumerateObjectsUsingBlock:^(GiftCoordinateModel*  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            for (GiftCoordinateModel *model in obj.pointArr) {
                CALayer *Mylayer = [CALayer layer];
                Mylayer.opacity = 0;
                Mylayer.bounds = CGRectMake(0, 0, kDRAWGIFTWIDTH, kDRAWGIFTWIDTH);
                Mylayer.contents = (id)qyParm_imgArr[idx].CGImage;
                Mylayer.contentMode = UIViewContentModeScaleAspectFill;
                Mylayer.position = model.point;
                [self.layer addSublayer:Mylayer];
                [layerArr addObject:Mylayer];
            }
        }];

            
        float showTime = 2.0;
        float qyParm_maring = showTime/layerArr.count;
        CABasicAnimation *anim0 = [CABasicAnimation animationWithKeyPath:kHMD("opacity")];


        anim0.fromValue = @(0);
        anim0.toValue = @(1);
        anim0.removedOnCompletion = NO;
        anim0.fillMode = kCAFillModeForwards;

        CABasicAnimation *anim1 = [CABasicAnimation animation];
        anim1.keyPath = kHMD("transform.scale");

        anim1.fromValue = @(1.0);
        anim1.toValue = @(1.5);
        anim1.duration = 0.3;
        anim1.autoreverses = NO;
        anim1.repeatCount = 0;
        anim1.removedOnCompletion = NO;
        anim1.fillMode = kCAFillModeForwards;

        CABasicAnimation *anim2 = [CABasicAnimation animationWithKeyPath:kHMD("opacity")];


        anim2.fromValue = @(1);
        anim2.toValue = @(0);
        anim2.removedOnCompletion = NO;
        anim2.fillMode = kCAFillModeForwards;
        
        [self.qyParm_bgLayer addAnimation:anim0 forKey:@""];




        [layerArr enumerateObjectsUsingBlock:^(CALayer * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            CGFloat time = CACurrentMediaTime() + qyParm_maring * idx;
            anim0.beginTime = time;
            anim1.beginTime = CACurrentMediaTime() + showTime + 1.5;
            anim2.beginTime = CACurrentMediaTime() + showTime + 1.5 + 0.3;

            [obj addAnimation:anim0 forKey:nil];
            [obj addAnimation:anim1 forKey:nil];
            if (idx == layerArr.count-1) {
                [self.qyParm_bgLayer addAnimation:anim2 forKey:@""];




                anim2.delegate = self;
                [obj addAnimation:anim2 forKey:kHMD("end")];

            }else{
                [obj addAnimation:anim2 forKey:nil];
            }
        }];
        self.qyParm_imgLayerArray = layerArr;
        self.qyParm_isAnimated = YES;

    });
}

- (void)animationDidStop:(CAAnimation *)qyParm_anim finished:(BOOL)flag{
    for (CALayer *layer in self.qyParm_imgLayerArray) {
        [layer removeFromSuperlayer];
    }
    [self.qyParm_imgLayerArray removeAllObjects];
    [self.animatedArray removeFirstObject];
    [self.qyParm_bgLayer removeFromSuperlayer];

    kLog(@"---------------layer动画结束")
    self.qyParm_isAnimated = NO;

    [self qyFunc_showAnimatedView];
}





- (void)qyFunc_hideView {
    
    self.qyParm_isAnimated = NO;
    [self.animatedArray removeAllObjects];
    [self.animatedPathArray removeAllObjects];
    [self.animatedImageView removeFromSuperview];
    self.animatedImageView = nil;
    
    
    [self.player removeFromSuperview];
    self.player = nil;
    self.qyParm_parser = nil;
    
    [self.vapView stopHWDMP4];
    self.vapView = nil;
}




- (void)dealloc {
    kLog(@"-----YZEAnimatedGiftView%@销毁了", self);
    [self removeObserverBlocks];
}


- (SVGAParser *)qyParm_parser {
    if (!_qyParm_parser) {
        _qyParm_parser = [[SVGAParser alloc] init];
    }
    return _qyParm_parser;
}

- (SVGAPlayer *)player {
    if (!_player) {
        _player = [[SVGAPlayer alloc]initWithFrame:CGRectMake(0,0, kWidth, kHeight)];
        _player.delegate = self;
        _player.contentMode = UIViewContentModeScaleAspectFill;
        _player.loops = 1;
        _player.clearsAfterStop = YES;
        _player.userInteractionEnabled = false;
        [self addSubview:_player];
    }
    return _player;
}

- (NSMutableArray *)animatedArray {
    
    if (!_animatedArray) {
        _animatedArray = [NSMutableArray array];
    }
    return _animatedArray;
}

- (NSMutableArray *)animatedPathArray {
    
    if (!_animatedPathArray) {
        _animatedPathArray = [NSMutableArray array];
    }
    return _animatedPathArray;
}

- (NSMutableArray *)qyParm_imgLayerArray {
    
    if (!_qyParm_imgLayerArray) {
        _qyParm_imgLayerArray = [NSMutableArray array];
    }
    return _qyParm_imgLayerArray;
}

- (CALayer *)qyParm_bgLayer{
    if (!_qyParm_bgLayer) {
        CALayer *Mylayer = [CALayer layer];
        Mylayer.opacity = 0;
        Mylayer.bounds = CGRectMake(0, 0, kWidth, kHeight);
        Mylayer.backgroundColor = kRGBColor(0x000000, 0.2).CGColor;
        Mylayer.position = CGPointMake(kWidth/2, kHeight/2);
        _qyParm_bgLayer = Mylayer;
    }
    return _qyParm_bgLayer;
}


- (QGVAPWrapView *)vapView{
    if (!_vapView) {
        QGVAPWrapView *wrapView = [[QGVAPWrapView alloc]initWithFrame:CGRectMake(0,0, kWidth, kHeight)];;
        wrapView.contentMode = QGVAPWrapViewContentModeAspectFill;
        wrapView.autoDestoryAfterFinish = false;
        [wrapView enableOldVersion:YES];
        wrapView.userInteractionEnabled = false;
        [self addSubview:wrapView];
        _vapView = wrapView;
    }
    return _vapView;
}



- (BOOL)shouldStartPlayMP4:(VAPView *)container config:(QGVAPConfigModel *)config{
    return YES;
}

- (void)viewDidStartPlayMP4:(VAPView *)container{
    dispatch_async(dispatch_get_main_queue(), ^{
        self.vapView.hidden = false;
    });
    [self.animatedArray removeObject:self.qyParm_tempGiftModel];
}

- (void)viewDidPlayMP4AtFrame:(QGMP4AnimatedImageFrame*)frame view:(VAPView *)container{
    
}
- (void)viewDidStopPlayMP4:(NSInteger)lastFrameIndex view:(VAPView *)container{
    dispatch_async(dispatch_get_main_queue(), ^{
        if (self.qyParm_isAnimated && self.vapView.hidden == false) {
            [self stopMp42];
        }
    });
}
- (void)viewDidFinishPlayMP4:(NSInteger)totalFrameCount view:(VAPView *)container{
    [self stopMp42];
}
- (void)viewDidFailPlayMP4:(NSError *)error{
    [self.animatedArray removeObject:self.qyParm_tempGiftModel];

    self.qyParm_isAnimated = NO;
    [self qyFunc_showAnimatedView];
}

- (void)stopMp42 {
    dispatch_async(dispatch_get_main_queue(), ^{
        self.vapView.hidden = true;
        [self.vapView removeFromSuperview];
        self.vapView = nil;
        
        //note:在子线程被调用
        self.qyParm_isAnimated = NO;
        [self qyFunc_showAnimatedView];
    });
}

    
#pragma mark -- 播放流程

- (BOOL)vapWrap_viewshouldStartPlayMP4:(VAPView *)container config:(QGVAPConfigModel *)config{
    return YES;
}

- (void)vapWrap_viewDidStartPlayMP4:(VAPView *)container{
    dispatch_async(dispatch_get_main_queue(), ^{
        self.vapView.hidden = false;
    });
    [self.animatedArray removeObject:self.qyParm_tempGiftModel];
}

// 播放中
- (void)vapWrap_viewDidPlayMP4AtFrame:(QGMP4AnimatedImageFrame *)frame view:(VAPView *)container{
    //note:在子线程被调用
}

/// 播放完成

- (void)vapWrap_viewDidFinishPlayMP4:(NSInteger)totalFrameCount view:(VAPView *)container{
    [self stopMp4];
}

- (void)vapWrap_viewDidStopPlayMP4:(NSInteger)lastFrameIndex view:(VAPView *)container{
    dispatch_async(dispatch_get_main_queue(), ^{
        if (self.qyParm_isAnimated && self.vapView.hidden == false) {
            [self stopMp4];
        }
    });
}

- (void)stopMp4 {
    dispatch_async(dispatch_get_main_queue(), ^{
        self.vapView.hidden = true;
    });
    //note:在子线程被调用
    self.qyParm_isAnimated = NO;
    [self qyFunc_showAnimatedView];
}

- (void)vapWrap_viewDidFailPlayMP4:(NSError *)error{
    [self.animatedArray removeObject:self.qyParm_tempGiftModel];

    self.qyParm_isAnimated = NO;
    [self qyFunc_showAnimatedView];
}

#pragma mark -- 融合特效的接口 vapx

//provide the content for tags, maybe text or url string ...
//- (NSString *)contentForVapTag:(NSString *)tag resource:(QGVAPSourceInfo *)info {
//
//    NSDictionary *extraInfo = @{@"[sImg1]" : @"http://shp.qlogo.cn/pghead/Q3auHgzwzM6GuU0Y6q6sKHzq3MjY1aGibIzR4xrJc1VY/60",
//                                @"[textAnchor]" : @"我是主播名",
//                                @"[textUser]" : @"我是用户名😂😂",};
//    return extraInfo[tag];
//}

//provide image for url from tag content
//- (void)loadVapImageWithURL:(NSString *)urlStr context:(NSDictionary *)context completion:(VAPImageCompletionBlock)completionBlock {
    
//    //call completionBlock as you get the image, both sync or asyn are ok.
//    //usually we'd like to make a net request
//    dispatch_async(dispatch_get_main_queue(), ^{
//        UIImage *image = [UIImage imageNamed:[NSString stringWithFormat:@"%@/Resource/qq.png", [[NSBundle mainBundle] resourcePath]]];
//        //let's say we've got result here
//        completionBlock(image, nil, urlStr);
//    });
//}

#pragma mark - gesture
//
//- (void)onImageviewTap:(UIGestureRecognizer *)ges {
//
//    [ges.view removeFromSuperview];
//}
//
//- (void)doNothingonImageviewTap:(UIGestureRecognizer *)ges {
//
//}

#pragma mark - WrapViewDelegate

////provide the content for tags, maybe text or url string ...
//- (NSString *)vapWrapview_contentForVapTag:(NSString *)tag resource:(QGVAPSourceInfo *)info {
//    NSDictionary *extraInfo = @{@"[sImg1]" : @"http://shp.qlogo.cn/pghead/Q3auHgzwzM6GuU0Y6q6sKHzq3MjY1aGibIzR4xrJc1VY/60",
//                                @"[textAnchor]" : @"我是主播名",
//                                @"[textUser]" : @"我是用户名😂😂",};
//    return extraInfo[tag];
//}

//provide image for url from tag content
//- (void)vapWrapView_loadVapImageWithURL:(NSString *)urlStr context:(NSDictionary *)context completion:(VAPImageCompletionBlock)completionBlock {
//    dispatch_async(dispatch_get_main_queue(), ^{
//        UIImage *image = [UIImage imageNamed:[NSString stringWithFormat:@"%@/Resource/qq.png", [[NSBundle mainBundle] resourcePath]]];
//        completionBlock(image, nil, urlStr);
//    });
//}





//
//- (void)setupView {
//    QYCLA_ZFAVPlayerManager *playerManager = [[QYCLA_ZFAVPlayerManager alloc] init];
//    self.player = [[QYCLA_ZFPlayerController alloc] initWithPlayerManager:playerManager containerView:self.containerView];
////    self.player.newtt_shouldAutoPlay = false;
//    self.player.controlView = self.controlView;
//    self.player.qyParm_WWANAutoPlay = YES;
//    self.player.qyParm_orientationObserver.qyParm_fullScreenMode = ZFFullScreenModePortrait;
//    self.player.qyParm_orientationObserver.qyParm_supportInterfaceOrientation = ZFInterfaceOrientationMaskPortrait;
//    self.player.qyParm_pauseWhenAppResignActive = NO;
//    [self.player enterFullScreen:YES animated:NO];
//
//
//    self.player.qyParm_orientationWillChange = ^(QYCLA_ZFPlayerController * _Nonnull player, BOOL qyParm_isFullScreen) {
//    };
//    MJWeakSelf
//    self.player.qyParm_playerDidToEnd = ^(id<ZFPlayerMediaPlayback>  _Nonnull asset) {
//        [weakSelf dissView];
//        [weakSelf removeFromSuperview];
//        NSLog(@"结束播放");
////        [weakSelf.player.qyParm_currentPlayerManager replay];
//    };
//
//}
//
//
//- (void)dissView {
//    [self.player enterFullScreen:NO animated:NO];
//    [self.player stop];
//    [self.controlView removeFromSuperview];
//    self.controlView = nil;
////    [self dismissViewControllerAnimated:NO completion:nil];
//}
//
//- (void)setVideoUrl:(NSString *)videoUrl{
//    _videoUrl = videoUrl;
//
//    self.player.qyParm_currentPlayerManager.qyParm_assetURL = [NSURL URLWithString:videoUrl];
//}
//
//- (void)viewWillAppear:(BOOL)animated {
//    [super viewWillAppear:animated];
//    self.player.viewControllerDisappear = NO;
//}
//
//- (void)viewWillDisappear:(BOOL)animated {
//    [super viewWillDisappear:animated];
//    self.player.viewControllerDisappear = YES;
//}



//- (BOOL)qyParm_shouldAutorotate {
//    return false;
//}
//
//- (UIInterfaceOrientationMask)supportedInterfaceOrientations {
//    return UIInterfaceOrientationMaskPortrait;
//}
//
//- (UIInterfaceOrientation)preferredInterfaceOrientationForPresentation {
//    return UIInterfaceOrientationPortrait;
//}
//
//- (QYCLA_PlayerControlView *)controlView {
//    if (!_controlView) {
//        _controlView = [QYCLA_PlayerControlView new];
//        _controlView.qyParm_fastViewAnimated = YES;
//        _controlView.qyParm_effectViewShow = false;
//        _controlView.qyParm_prepareShowLoading = YES;
//        _controlView.bottomPgrogress.minimumTrackTintColor = [UIColor redColor];
//        _controlView.qyParm_autoHiddenTimeInterval = MAXFLOAT;
//
//        _controlView.userInteractionEnabled = false;
//
//
////        _controlView.qyParm_customDisablePanMovingDirection = true;
////        _controlView.qyParm_controlViewAppeared = false;
////        [_controlView setValue:@"1" forKey:kHMD("qyParm_controlViewAppeared")];
//    }
//    return _controlView;
//}
//
//- (UIImageView *)containerView {
//    if (!_containerView) {
//        _containerView = [UIView new];
//        [_containerView setBackgroundColor: [UIColor clearColor]];
//
//    }
//    return _containerView;
//}




@end
