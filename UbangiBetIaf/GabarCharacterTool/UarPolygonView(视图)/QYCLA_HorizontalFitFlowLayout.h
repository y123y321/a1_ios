
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol YZEHorizontalFitFlowLayoutDelegate <UICollectionViewDelegateFlowLayout>


@end

@interface QYCLA_HorizontalFitFlowLayout : UICollectionViewFlowLayout

@property (nonatomic, weak) id<YZEHorizontalFitFlowLayoutDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
