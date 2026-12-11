#define ITEM_HEIGHE   kScaleWidth(91)
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
@class QYCLA_GifFaceDetailView;
@protocol YZEGifFaceDetailViewDelegate <NSObject>

- (void)qyFunc_detailViewScrollToMenuIndex:(NSInteger)index;

- (void)qyFunc_detailViewDidSelectItemAtIndexPath:(NSIndexPath *)indexPath;

@end

@interface QYCLA_GifFaceDetailView : UIView
@property (nonatomic, weak) id<YZEGifFaceDetailViewDelegate> delegate;

- (void)qyFunc_setViewDataWithArray:(NSArray *)array;

@end

NS_ASSUME_NONNULL_END

 








