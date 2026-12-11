
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface YZEBaseGiftChooseCountModel : NSObject

@property (nonatomic, copy) NSString *count;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, assign) NSInteger index;
@property (nonatomic, assign) BOOL isSelect;

@end


@class QYCLA_BaseGiftChooseCountView;
@protocol YZEBaseGiftChooseCountViewDelegate <NSObject>

- (void)qyFunc_chooseCountViewDidSelectRowAtIndex:(NSInteger)index;

@end

@interface QYCLA_BaseGiftChooseCountView : UIView

@property (nonatomic, weak) id<YZEBaseGiftChooseCountViewDelegate> delegate;
@property (nonatomic, strong) NSMutableArray <YZEBaseGiftChooseCountModel *>*dataSourceArray;

- (void)qyFunc_showViewWithPoint:(CGPoint)point;

@end

NS_ASSUME_NONNULL_END
