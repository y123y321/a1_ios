
#import <UIKit/UIKit.h>



@interface YYPhotoGroupItem : NSObject
@property (nonatomic, assign) BOOL qyParm_isNeedWatermark; 
@property (nonatomic, strong) UIView *qyParm_thumbView; 
@property (nonatomic, assign) CGSize qyParm_largeImageSize;
@property (nonatomic, strong) NSURL *qyParm_largeImageURL;

@property (nonatomic, assign) BOOL qyParm_isSave;
@end


@interface QYCLA_YYPhotoGroupView : UIView
@property (nonatomic, readonly) NSArray *qyParm_groupItems; 
@property (nonatomic, readonly) NSInteger currentPage;
@property (nonatomic, assign) BOOL qyParm_blurEffectBackground; 

@property (nonatomic, copy) void (^scrollHandler)(NSInteger index);
@property (nonatomic, copy) void (^qyParm_dissmissHandler)(void);

- (instancetype)init UNAVAILABLE_ATTRIBUTE;
- (instancetype)initWithFrame:(CGRect)frame UNAVAILABLE_ATTRIBUTE;
+ (instancetype)new UNAVAILABLE_ATTRIBUTE;
- (instancetype)initWithGroupItems:(NSArray *)qyParm_groupItems;

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion;

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion
             qyFunc_dismissAnimated:(BOOL)qyFunc_dismissAnimated;

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion
                     qyParm_isFlash:(BOOL)qyParm_isFlash;

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion
         imageLoadCompletion:(void (^)(void))imageLoadCompletion;

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion
         imageLoadCompletion:(void (^)(void))imageLoadCompletion
                  needToSave:(BOOL)needToSave;

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion
         imageLoadCompletion:(void (^)(void))imageLoadCompletion
                  needToSave:(BOOL)needToSave
                     qyParm_isFlash:(BOOL)qyParm_isFlash;

- (void)qyFunc_presentFromImageView:(UIView *)qyParm_fromView
                 toContainer:(UIView *)toContainer
                    animated:(BOOL)animated
                  completion:(void (^)(void))completion
         imageLoadCompletion:(void (^)(void))imageLoadCompletion
                  needToSave:(BOOL)needToSave
                     qyParm_isFlash:(BOOL)qyParm_isFlash
              qyFunc_dismissAnimated:(BOOL)qyFunc_dismissAnimated;

- (void)qyFunc_dismissAnimated:(BOOL)animated completion:(void (^)(void))completion;
- (void)dismiss;
@end


