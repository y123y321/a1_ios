
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol YZEFitFlowLayoutDelegate <UICollectionViewDelegateFlowLayout>


@end

@interface QYCLA_FitFlowLayout : UICollectionViewFlowLayout
@property (nonatomic, weak) id<YZEFitFlowLayoutDelegate> delegate;
@end

NS_ASSUME_NONNULL_END
