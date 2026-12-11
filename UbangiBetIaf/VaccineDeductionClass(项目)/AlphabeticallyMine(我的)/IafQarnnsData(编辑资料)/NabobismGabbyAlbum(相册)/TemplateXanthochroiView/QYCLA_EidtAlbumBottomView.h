
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class QYCLA_EidtAlbumBottomView;
@protocol YZEEidtAlbumBottomViewDelegate <NSObject>

- (void)qyFunc_didTouchToAddPhotoWithBottomView:(QYCLA_EidtAlbumBottomView *)bottomView;

- (void)qyFunc_didTouchToDeletePhotoWithBottomView:(QYCLA_EidtAlbumBottomView *)bottomView;

@end


@interface QYCLA_EidtAlbumBottomView : UIView


@property (nonatomic, weak) id<YZEEidtAlbumBottomViewDelegate> delegate;

- (void)qyFunc_updateBottomWithStatus:(BOOL)is_edit;

- (void)qyFunc_updateBottomDeleteStatus:(BOOL)canDelete;

- (void)qyFunc_updateBottomAddStatus:(BOOL)qyParm_canAdd;
@end

NS_ASSUME_NONNULL_END
