
#import <UIKit/UIKit.h>
#import "HWPanModal.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_NewSeletedView : QYCLA_HWPanModalContentView

@property (strong, nonatomic) NSArray *datas;

@property (copy, nonatomic) void(^seletedIndex)(NSInteger index);

@end

NS_ASSUME_NONNULL_END
