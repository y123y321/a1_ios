
#import <UIKit/UIKit.h>


@protocol XZOrderDetailBottomViewDelegate;



NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_XZOrderDetailBottomView : UIView

lgf_XibViewForH;

- (void)setArr:(NSArray *)arr;

@property (nonatomic, weak) id<XZOrderDetailBottomViewDelegate> delegate;

@end


@protocol XZOrderDetailBottomViewDelegate <NSObject>

@optional

- (void)bottomViewcilkActionWithTypeTitle:(NSString *)title;

@end

NS_ASSUME_NONNULL_END
