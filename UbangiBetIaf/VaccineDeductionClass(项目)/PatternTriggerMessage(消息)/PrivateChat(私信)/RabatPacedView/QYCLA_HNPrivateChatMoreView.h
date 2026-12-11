
#import <UIKit/UIKit.h>

#define MORE_VIEW_HEIGHT kScaleWidth(82)

NS_ASSUME_NONNULL_BEGIN


@interface HNPrivateChatMoreItem : NSObject

@property (nonatomic, assign) BOOL qyParm_isFlash;
@property (nonatomic, assign) BOOL isSelect;

@property (nonatomic, copy) NSString * imageName;

@property (nonatomic, copy) NSString * title;

@property (nonatomic, copy) void (^qyParm_itemHandler)(HNPrivateChatMoreItem *item);

+ (instancetype)qyFunc_moreItemWithImageName:(NSString *)imageName title:(NSString *)title qyParm_itemHandler:(void (^)(HNPrivateChatMoreItem *item))qyParm_itemHandler;

+ (instancetype)qyFunc_moreItemWithImageName:(NSString *)imageName title:(NSString *)title qyParm_isFlash:(BOOL)qyParm_isFlash qyParm_itemHandler:(void (^)(HNPrivateChatMoreItem *item))qyParm_itemHandler;
@end

@interface QYCLA_HNPrivateChatMoreView : UIView

- (void)qyFunc_loadMoreItems:(NSArray<HNPrivateChatMoreItem *> *)items;

- (void)qyFunc_clickToReturnBack;

@end

NS_ASSUME_NONNULL_END
