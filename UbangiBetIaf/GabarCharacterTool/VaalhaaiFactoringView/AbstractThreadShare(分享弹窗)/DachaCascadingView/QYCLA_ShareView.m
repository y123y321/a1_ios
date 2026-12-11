
#import "QYCLA_ShareView.h"
#import <ShareSDK/ShareSDK.h>
#import <ShareSDKExtension/ShareSDK+Extension.h>
#import "QYCLA_ShareBaseModel.h"
#import "QYCLA_ShareQrCodeController.h"
#import "QYCLA_ShareManager.h"
#import "WHC_AutoLayout.h"
#define ITEM_WIDTH kScaleWidth(80)
#define ITEM_HEIGHT kScaleWidth(80)
#define MIN_LINE_SPACE kScaleWidth(15)
#define INSET_HEIGHT_SPACE kScaleWidth(15)
#define INSET_WIDTH_SPACE kScaleWidth(3)

typedef NS_ENUM(NSInteger, YZEShareType) {
    
    YZEShareThird,
    
    YZEShareQrcode,
    
    YZEShareUrl
    
};

@interface YZEShareModel : NSObject

@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *icon;
@property (nonatomic, copy) void (^clickHandler)(void);
@property (nonatomic, assign) SSDKPlatformType qyParm_platform;
@property (nonatomic, assign) YZEShareType type;

@end

@implementation YZEShareModel

+ (instancetype)qyFunc_modelWithTitle:(NSString *)title icon:(NSString *)icon qyParm_platform:(SSDKPlatformType)qyParm_platform type:(YZEShareType)type qyParm_clickHandler:(void (^)(void))qyParm_clickHandler {
    
    YZEShareModel *model = [[YZEShareModel alloc] init];
    model.title = title;
    model.icon = icon;
    model.qyParm_platform = qyParm_platform;
    model.type = type;
    model.clickHandler = qyParm_clickHandler;
    
    return model;
}


@end


@interface YZEShareCell : UICollectionViewCell

@property (nonatomic, weak) UIImageView *iconImageView;
@property (nonatomic, weak) UILabel *titleLabel;

@end

@implementation YZEShareCell

- (instancetype)initWithFrame:(CGRect)frame {
    
    if (self = [super initWithFrame:frame]) {
        [self qyFunc_setUpCell];
    }
    return self;
}

- (void)qyFunc_setUpCell {
    
    UIImageView *iconImageView = [[UIImageView alloc] init];
    [self.contentView addSubview:iconImageView];
    self.iconImageView = iconImageView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.font = kGlobelRegularFont(10);
    titleLabel.textColor = kTitleColor222;
    [self.contentView addSubview:titleLabel];
    self.titleLabel = titleLabel;
}

- (void)qyFunc_setCellDataWithModel:(YZEShareModel *)model {
    
    self.iconImageView.image = [QYCLA_Image qyFunc_imageNamed:model.icon];
    
    self.titleLabel.text = model.title;
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
    
    CGFloat titleLabelH = kScaleWidth(12);
    CGFloat iconImageViewH = kScaleWidth(60);
    CGFloat margin = kScaleWidth(7);
    
    CGFloat iconImageViewW = iconImageViewH;
    CGFloat iconImageViewX = (self.width - iconImageViewW) * 0.5;
    CGFloat iconImageViewY = (self.height - (titleLabelH + iconImageViewH + margin)) * 0.5;
    self.iconImageView.frame = CGRectMake(iconImageViewX, iconImageViewY, iconImageViewW, iconImageViewH);
    
    
    CGFloat titleLabelX = 0;
    CGFloat titleLabelY = self.iconImageView.bottom + margin;
    CGFloat titleLabelW = self.width - titleLabelX * 2;
    self.titleLabel.frame = CGRectMake(titleLabelX, titleLabelY, titleLabelW, titleLabelH);
}

@end

@interface QYCLA_ShareView ()<UICollectionViewDataSource, UICollectionViewDelegate, UIGestureRecognizerDelegate>

@property (nonatomic, weak) UIView *containerView;
@property (nonatomic, weak) UILabel *titleLabel;
@property (nonatomic, weak) UICollectionView *qyParm_colloctionView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, assign) BOOL qyParm_onlyShareThirdPlatform;
@end

static NSString *const reuseId = @"YZEShareCell";
static NSInteger MAX_COLUMN_COUNT = 4;



@implementation QYCLA_ShareView

- (instancetype)initWithOnlyShareThirdPlatform:(BOOL)qyParm_onlyShareThirdPlatform {
    
    if (self = [super init]) {
        
        self.qyParm_onlyShareThirdPlatform = qyParm_onlyShareThirdPlatform;
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
    }
    return self;
}

- (instancetype)init {
    
    if (self = [super init]) {
        
        [self qyFunc_setUpView];
        
        [self qyFunc_addGesture];
    }
    return self;
}

- (void)qyFunc_addGesture {
    
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(qyFunc_hideView)];
    tap.delegate = self;
    [self addGestureRecognizer:tap];
}

- (void)qyFunc_setUpView {
    


    UIView *containerView = [[UIView alloc] init];
    containerView.backgroundColor = kColor(0xffffff);
    [self addSubview:containerView];
    self.containerView = containerView;
    
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = @"分享";
    titleLabel.font = kGlobelMediumFont(17);
    titleLabel.textColor = kTitleColor222;
    titleLabel.numberOfLines = 0;
    [containerView addSubview:titleLabel];
    self.titleLabel = titleLabel;
    
    titleLabel.whc_CenterX(0).whc_TopSpace(13);

    
    
    

    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.itemSize = CGSizeMake(ITEM_WIDTH, ITEM_HEIGHT);
    layout.minimumLineSpacing = MIN_LINE_SPACE;
    layout.minimumInteritemSpacing = 0;
    layout.sectionInset = UIEdgeInsetsMake(INSET_HEIGHT_SPACE, INSET_WIDTH_SPACE, INSET_HEIGHT_SPACE, INSET_WIDTH_SPACE);
    
    
    UICollectionView *collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    collectionView.dataSource = self;
    collectionView.delegate = self;
    [collectionView registerClass:[YZEShareCell class] forCellWithReuseIdentifier:reuseId];
    collectionView.backgroundColor = [UIColor clearColor];
    [collectionView qyFunc_contentInsetAdjustmentBehavior];
    [containerView addSubview:collectionView];
    self.qyParm_colloctionView = collectionView;
    
    
    NSInteger line = (MAX_COLUMN_COUNT - 1 + self.dataSourceArray.count) / MAX_COLUMN_COUNT;
    
    CGFloat containerViewX = 0;
    CGFloat containerViewY = 0;
    CGFloat containerViewW = self.width - containerViewX * 0.5;
    CGFloat containerViewH = kScaleWidth(55) + line * (ITEM_HEIGHT + MIN_LINE_SPACE) - MIN_LINE_SPACE + layout.sectionInset.top + layout.sectionInset.bottom + MIN(kSafeAreaBottomHeight, 10);
    self.containerView.frame = CGRectMake(containerViewX, containerViewY, containerViewW, containerViewH);
    
    self.qyParm_colloctionView.whc_TopSpaceToView(7, titleLabel).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);

}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    YZEShareCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:reuseId forIndexPath:indexPath];
    
    [cell qyFunc_setCellDataWithModel:self.dataSourceArray[indexPath.item]];
    
    return cell;

}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    [self qyFunc_hideView];
    
    YZEShareModel *model = self.dataSourceArray[indexPath.item];
    
    if (model.qyParm_platform == SSDKPlatformTypeAny) {
        if (model.clickHandler) {
            model.clickHandler();
        }
    } else {
  
        [self qyFunc_shareThirdWithPlatform:model.qyParm_platform];
        
    }
    
    
    
}


- (void)qyFunc_showView {
    
    self.hidden = NO;
    self.backgroundColor = [UIColor clearColor];
    
    self.containerView.width = self.width;
    self.containerView.top = self.height;
    
    [self.containerView qyFunc_cornerByRoundingCorners:UIRectCornerTopLeft | UIRectCornerTopRight cornerRadius:kScaleWidth(8)];
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.bottom = self.height;
        self.backgroundColor = kRGBColor(0x000000, 0.3);
        
    }];
    
}


- (void)qyFunc_hideView {
    
    
    [UIView animateWithDuration:0.3 animations:^{
        self.containerView.top = self.height;
        self.backgroundColor = [UIColor clearColor];
        
    } completion:^(BOOL finished) {
        self.hidden = YES;
    }];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer shouldReceiveTouch:(UITouch *)touch {
    
    if ([touch.view isDescendantOfView:self.containerView]) {
        return NO;
    }
    return YES;
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
        kWeakObj(self);
//        if ([ShareSDK isClientInstalled:SSDKPlatformTypeWechat]) {
//            
//            YZEShareModel *wechatModel = [YZEShareModel qyFunc_modelWithTitle:@"微信好友" icon:@"share_platform_wechat" qyParm_platform:SSDKPlatformTypeWechat type:YZEShareThird qyParm_clickHandler:^{
//                
//            }];
//            
//            [_dataSourceArray addObject:wechatModel];
//            
//            
//            YZEShareModel *timelineModel = [YZEShareModel qyFunc_modelWithTitle:@"朋友圈" icon:@"share_platform_timeline" qyParm_platform:SSDKPlatformSubTypeWechatTimeline type:YZEShareThird qyParm_clickHandler:^{
//                
//            }];
//            
//            [_dataSourceArray addObject:timelineModel];
//            
//        }
//        if ([ShareSDK isClientInstalled:SSDKPlatformTypeQQ]) {
//            
//            YZEShareModel *qqModel = [YZEShareModel qyFunc_modelWithTitle:@"QQ好友" icon:@"share_platform_qq" qyParm_platform:SSDKPlatformTypeQQ type:YZEShareThird qyParm_clickHandler:^{
//                
//            }];
//            
//            if (_dataSourceArray.count > 0) {
//                [_dataSourceArray insertObject:qqModel atIndex:1];
//            } else {
//                [_dataSourceArray addObject:qqModel];
//            }
//        }
        
        
        if (!self.qyParm_onlyShareThirdPlatform) {
            YZEShareModel *qrModel = [YZEShareModel qyFunc_modelWithTitle:@"推广二维码" icon:@"share_platform_qrcode" qyParm_platform:SSDKPlatformTypeAny type:YZEShareQrcode qyParm_clickHandler:^{
                kStrongObj(self);
                QYCLA_ShareQrCodeController *qr = [[QYCLA_ShareQrCodeController alloc] init];
                qr.qyParm_share_url = self.qyParm_baseModel.url;
                [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:qr animated:YES];
                
            }];
            [_dataSourceArray addObject:qrModel];
            
            YZEShareModel *urlModel = [YZEShareModel qyFunc_modelWithTitle:@"复制链接" icon:@"share_platform_url" qyParm_platform:SSDKPlatformTypeAny type:YZEShareUrl qyParm_clickHandler:^{
                 kStrongObj(self);
                UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
                pasteboard.string = self.qyParm_baseModel.url;
                
                [Toast showTipsViewWithString:@"链接复制成功"];
                
            }];
            [_dataSourceArray addObject:urlModel];
        }
    }
    return _dataSourceArray;
}


- (void)qyFunc_shareThirdWithPlatform:(SSDKPlatformType)qyParm_platform {
    kWeakObj(self);
    [QYCLA_ShareManager qyFunc_shareToThirdWithModel:self.qyParm_baseModel qyParm_platform:qyParm_platform qySucHandler:^(SSDKPlatformType qyParm_platform) {
        kStrongObj(self);
        NSString *type;
        
        if (qyParm_platform == SSDKPlatformTypeWechat) {
            type = kHMD("Wechat");

        } else if (qyParm_platform == SSDKPlatformSubTypeWechatTimeline) {
            type = kHMD("Wechat_p");

        } else if (qyParm_platform == SSDKPlatformTypeQQ) {
            type = @"QQ";




        } else if (qyParm_platform == SSDKPlatformTypeSinaWeibo) {
            type = kHMD("sina");

        }
        
        if (type.isNotBlank && type != nil) {
            if (self.qyParm_shareSuccessHandler) {
                self.qyParm_shareSuccessHandler(type);
            }
        }
    }];
    
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    
}

@end
