
#import <UIKit/UIKit.h>

static const CGFloat SideRefreshWidth = 60;




typedef NS_ENUM(NSUInteger, SideRefreshStatus) {
    SideRefreshStatusNormal,
    SideRefreshStatusPulling,
    SideRefreshStatusLoading,
};




typedef void(^loadAction)(void);

@interface QYCLA_SideRefresh : UIView




@property (nonatomic, weak) UICollectionView *collectionView;




@property (nonatomic, assign) SideRefreshStatus qyParm_refreshStatus;




@property (nonatomic, assign) SideRefreshStatus qyParm_oldRefreshStatus;




@property (nonatomic, copy) NSString *qyParm_normalMessage;




@property (nonatomic, copy) NSString *qyParm_pullingMessage;




@property (nonatomic, copy) NSString *qyParm_loadingMessage;




@property (nonatomic, strong) NSArray<UIImage *> *qyParm_loadingImages;




@property (nonatomic, strong) UILabel *messageLabel;




@property (nonatomic, strong) UIImageView *qyParm_loadingImageView;




@property (nonatomic, strong) UIActivityIndicatorView *qyParm_defaultIndicator;




@property (nonatomic, assign) UIEdgeInsets qyParm_originalContentInset;




@property (nonatomic, assign) BOOL collectionViewPageEnabel;




@property (nonatomic, assign) BOOL qyParm_hideMessage;




@property (nonatomic, assign) BOOL qyParm_hideIndicator;




@property (nonatomic, copy) loadAction qyParm_loadActionBlock;




+ (instancetype)refreshWithLoadAction:(loadAction)qyParm_loadActionBlock;




- (void)beginLoading;




- (void)endLoading;




- (void)startLoadingAction;




- (void)updateContentOffsetToNormal;




- (void)updateContentOffsetToLoading;




- (BOOL)pullToReadyRefresh;




- (void)resetRefreshFrame;




- (void)keepRefreshingOffset;

@end
