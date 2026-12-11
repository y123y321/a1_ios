
#import <UIKit/UIKit.h>
#import "HWPanModal.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_TimbrePopView : QYCLA_HWPanModalContentView

@property (copy, nonatomic) void(^cilkAction)(void);

@property(nonatomic, strong) NSArray *selectData;

- (instancetype)init:(BOOL)isSound ;
@end


NS_ASSUME_NONNULL_END
