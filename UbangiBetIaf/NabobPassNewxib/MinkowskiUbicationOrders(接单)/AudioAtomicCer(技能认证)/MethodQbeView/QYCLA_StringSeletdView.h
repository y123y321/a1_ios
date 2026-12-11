
#import <UIKit/UIKit.h>
#import "HWPanModal.h"
#import "QYCLA_SeletModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_StringSeletdView : QYCLA_HWPanModalContentView

@property (strong,nonatomic) NSArray *arr;

@property (copy,nonatomic) void(^cilkAction)(NSString *text);

@property (copy,nonatomic) void(^cilkActions)(id result);


@property (nonatomic, strong) UILabel *titleLab;
@property (nonatomic, assign) BOOL isChoices;

@end


NS_ASSUME_NONNULL_END
