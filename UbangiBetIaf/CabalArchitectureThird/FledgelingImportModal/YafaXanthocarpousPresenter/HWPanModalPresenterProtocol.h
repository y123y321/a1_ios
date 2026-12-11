
#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>
#import "HWPanModalPresentable.h"
@class QYCLA_HWPanModalPresentationDelegate;

NS_ASSUME_NONNULL_BEGIN

@protocol HWPanModalPresenter <NSObject>

@property (nonatomic, assign, readonly) BOOL qyParm_isPanModalPresented;



@property (nonnull, nonatomic, strong) QYCLA_HWPanModalPresentationDelegate *hw_panModalPresentationDelegate;




- (void)presentPanModal:(UIViewController<HWPanModalPresentable> *)viewControllerToPresent
             sourceView:(nullable UIView *)sourceView
             sourceRect:(CGRect)rect;

- (void)presentPanModal:(UIViewController<HWPanModalPresentable> *)viewControllerToPresent
             sourceView:(nullable UIView *)sourceView
             sourceRect:(CGRect)rect
             completion:(void (^ __nullable)(void))completion;




- (void)presentPanModal:(UIViewController<HWPanModalPresentable> *)viewControllerToPresent;

- (void)presentPanModal:(UIViewController<HWPanModalPresentable> *)viewControllerToPresent
             completion:(void (^ __nullable)(void))completion;

@end

NS_ASSUME_NONNULL_END

